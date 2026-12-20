package service;

import com.google.gson.*;
import model.ShopPayment;
import javax.net.ssl.HttpsURLConnection;
import java.io.*;
import java.math.BigDecimal;
import java.net.URI;
import java.nio.charset.StandardCharsets;
import java.time.*;
import java.time.format.DateTimeFormatter;
import java.util.Base64;
import java.util.Locale;

// Hanya dua host Sandbox. Seluruh panggilan berasal dari server Java.
public final class MidtransSandbox {
    private static final String SNAP = "https://app.sandbox.midtrans.com/snap/v1/transactions";
    private static final String CORE = "https://api.sandbox.midtrans.com/v2/";
    private static final int MINUTES = 15;
    private static final Gson JSON = new Gson();

    public enum Result { NOT_STARTED, WAITING, PAID, CLOSED }

    public static final class Page {
        public final String token, url;
        private Page(String token, String url) {
            this.token = token;
            this.url = url;
        }
    }

    private String authorization() {
        String key = System.getenv("MIDTRANS_SANDBOX_SERVER_KEY");
        if (key == null || key.trim().isEmpty()) {
            throw new IllegalArgumentException(
                    "Atur MIDTRANS_SANDBOX_SERVER_KEY, lalu buka ulang NetBeans dan Tomcat.");
        }
        byte[] bytes = (key.trim() + ":").getBytes(StandardCharsets.UTF_8);
        return "Basic " + Base64.getEncoder().encodeToString(bytes);
    }

    public Page create(ShopPayment p) {
        JsonObject details = new JsonObject();
        details.addProperty("order_id", p.getOrderId());
        details.addProperty("gross_amount", p.getAmount().longValueExact());
        JsonObject body = new JsonObject();
        body.add("transaction_details", details);
        body.add("enabled_payments", JSON.toJsonTree(new String[]{"bca_va", "bni_va", "gopay"}));
        JsonObject time = new JsonObject();
        time.addProperty("duration", MINUTES);
        time.addProperty("unit", "minutes");
        body.add("page_expiry", time.deepCopy());
        time.addProperty("start_time", Instant.ofEpochMilli(p.getStartedMs())
                .atZone(ZoneId.of("Asia/Jakarta"))
                .format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss Z", Locale.ROOT)));
        body.add("expiry", time);

        JsonObject reply = request(SNAP, body, false);
        String token = field(reply, "token");
        String url = field(reply, "redirect_url");
        if (!token.matches("[A-Za-z0-9_-]{8,150}") || !validUrl(url)) {
            throw new IllegalArgumentException("Tautan pembayaran Sandbox tidak valid.");
        }
        return new Page(token, url);
    }

    public static boolean validUrl(String url) {
        return url != null && url.length() <= 1024
                && url.matches("https://app\\.sandbox\\.midtrans\\.com/snap/[A-Za-z0-9_./?=&%~-]+");
    }

    // Tidak menerima status atau jumlah pembayaran dari browser.
    public Result status(ShopPayment p) {
        JsonObject reply = request(CORE + p.getOrderId() + "/status", null, true);
        String code = field(reply, "status_code");
        if ("404".equals(code)) {
            // Sebelum memilih metode, transaksi Snap bisa belum ditemukan di Core API.
            // Tunggu masa halaman 15 menit serta toleransi 2 menit sebelum melepasnya.
            long age = System.currentTimeMillis() - p.getStartedMs();
            return age > (MINUTES + 2L) * 60000L ? Result.CLOSED : Result.NOT_STARTED;
        }
        if ("401".equals(code) || "403".equals(code)) throw accessError();
        String currency = field(reply, "currency");
        BigDecimal amount;
        try {
            amount = new BigDecimal(field(reply, "gross_amount"));
        } catch (NumberFormatException ex) {
            throw new IllegalArgumentException("Nominal dari Midtrans belum bisa diverifikasi.");
        }
        if (!p.getOrderId().equals(field(reply, "order_id")) ||
                amount.compareTo(p.getAmount()) != 0 ||
                (reply.has("currency") && !"IDR".equals(currency))) {
            throw new IllegalArgumentException("Data Midtrans tidak cocok dengan pesanan. Jangan bayar lagi.");
        }
        String state = field(reply, "transaction_status");
        if ("expire".equals(state) || "cancel".equals(state)
                || "deny".equals(state) || "failure".equals(state)) return Result.CLOSED;
        if ("pending".equals(state)) return Result.WAITING;

        String fraud = field(reply, "fraud_status");
        boolean safe = !reply.has("fraud_status") || "accept".equalsIgnoreCase(fraud);
        boolean captured = "capture".equals(state) && "credit_card".equals(field(reply, "payment_type"))
                && "accept".equalsIgnoreCase(fraud);
        if ("200".equals(code) && safe && ("settlement".equals(state) || captured)) {
            return Result.PAID;
        }
        throw new IllegalArgumentException("Status belum dapat dipastikan. Cek Dashboard Sandbox dan jangan bayar lagi.");
    }

    // Batalkan hanya bila belum dibayar. Jika batal dan bayar bersamaan, baca ulang status.
    public Result cancel(ShopPayment p) {
        Result current = status(p);
        if (current == Result.NOT_STARTED) {
            String token = p.getSnapToken();
            if (token == null || !token.matches("[A-Za-z0-9_-]{8,150}")) {
                throw new IllegalArgumentException("Sesi Snap tidak tersedia. Gunakan Check payment.");
            }
            JsonObject r = request(SNAP + "/" + token + "/cancel", new JsonObject(), false);
            if (!field(r, "canceled_at").isEmpty()) return Result.CLOSED;
        } else if (current == Result.WAITING) {
            request(CORE + p.getOrderId() + "/cancel", new JsonObject(), false);
        } else {
            return current;
        }
        return status(p);
    }

    private static String field(JsonObject obj, String name) {
        JsonElement value = obj.get(name);
        return value != null && value.isJsonPrimitive() ? value.getAsString() : "";
    }

    private IllegalArgumentException accessError() {
        return new IllegalArgumentException("Akses Midtrans ditolak. Periksa Server Key Sandbox dan izin aksesnya.");
    }

    // body null berarti GET. Jangan teruskan Authorization saat terjadi redirect.
    private JsonObject request(String endpoint, JsonObject body, boolean statusRequest) {
        String auth = authorization();
        HttpsURLConnection connection = null;
        try {
            connection = (HttpsURLConnection) URI.create(endpoint).toURL().openConnection();
            connection.setInstanceFollowRedirects(false);
            connection.setConnectTimeout(6000);
            connection.setReadTimeout(12000);
            connection.setUseCaches(false);
            connection.setRequestMethod(body == null ? "GET" : "POST");
            connection.setRequestProperty("Authorization", auth);
            connection.setRequestProperty("Accept", "application/json");
            if (body != null) {
                byte[] data = JSON.toJson(body).getBytes(StandardCharsets.UTF_8);
                connection.setDoOutput(true);
                connection.setRequestProperty("Content-Type", "application/json");
                connection.setFixedLengthStreamingMode(data.length);
                try (OutputStream out = connection.getOutputStream()) { out.write(data); }
            }
            int http = connection.getResponseCode();
            if (http == 401 || http == 403) throw accessError();
            boolean absent = statusRequest && http == 404;
            if (!absent && (http < 200 || http >= 300)) {
                throw new IllegalArgumentException("Midtrans Sandbox merespons HTTP " + http
                        + ". Periksa izin, metode pembayaran, dan status di Dashboard.");
            }
            InputStream stream = absent ? connection.getErrorStream() : connection.getInputStream();
            if (stream == null) throw new IOException();
            try (Reader in = new InputStreamReader(stream, StandardCharsets.UTF_8)) {
                JsonObject data = JSON.fromJson(in, JsonObject.class);
                if (data == null || (absent && !"404".equals(field(data, "status_code")))) {
                    throw new IOException();
                }
                return data;
            }
        } catch (IOException | JsonParseException e) {
            // Jangan tulis API key, URL pembayaran, atau respons mentah ke log/browser.
            throw new IllegalArgumentException(
                    "Belum mendapat respons valid dari Midtrans. Periksa internet lalu coba lagi.");
        } finally {
            if (connection != null) connection.disconnect();
        }
    }
}
