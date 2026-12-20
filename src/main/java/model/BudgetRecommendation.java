package model;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.sql.Date;

/** Satu usulan anggaran. Tidak menyimpan data ke database. */
public final class BudgetRecommendation {
    private final int recommendationID;
    private final int categoryId;
    private final String categoryName;
    private final double percentage;
    private double amount;
    private final double threshold;
    private final String reason;

    public BudgetRecommendation(int recommendationID, int categoryId, String categoryName,
                                double percentage, double threshold, String reason) {
        if (recommendationID <= 0 || categoryId <= 0 || categoryName == null
                || categoryName.trim().isEmpty()) {
            throw new IllegalArgumentException("ID dan nama kategori wajib valid.");
        }
        if (!(percentage > 0 && percentage <= 100 && threshold > 0 && threshold <= 100)) {
            throw new IllegalArgumentException("Alokasi dan ambang harus di atas 0 hingga 100 persen.");
        }
        this.recommendationID = recommendationID;
        this.categoryId = categoryId;
        this.categoryName = categoryName;
        this.percentage = percentage;
        this.threshold = threshold;
        this.reason = reason == null ? "" : reason;
    }

    public void calculateAmount(double monthlyIncome) {
        if (!Double.isFinite(monthlyIncome) || monthlyIncome <= 0) {
            throw new IllegalArgumentException("Pendapatan harus positif.");
        }
        BigDecimal value = BigDecimal.valueOf(monthlyIncome)
                .multiply(BigDecimal.valueOf(percentage)).movePointLeft(2)
                .setScale(2, RoundingMode.HALF_UP);
        if (value.signum() <= 0 || value.precision() > 18) {
            throw new IllegalArgumentException("Nominal di luar batas kolom category_budget.");
        }
        amount = value.doubleValue();
    }

    public Budget toBudget(int userId, Date startDate, Date endDate) {
        if (amount <= 0) throw new IllegalStateException("Hitung nominal terlebih dahulu.");
        if (userId <= 0 || startDate == null || endDate == null || endDate.before(startDate)) {
            throw new IllegalArgumentException("Pengguna atau periode tidak valid.");
        }
        Budget budget = new Budget();
        budget.setUserId(userId);
        budget.setCategoryId(categoryId);
        budget.setCategoryBudget(amount);
        budget.setTotalBudget(amount);
        budget.setThreshold(threshold);
        budget.setStartDate(startDate);
        budget.setEndDate(endDate);
        return budget;
    }

    public int getRecommendationID() { return recommendationID; }
    public int getCategoryId() { return categoryId; }
    public String getCategoryName() { return categoryName; }
    public double getPercentage() { return percentage; }
    public double getAmount() { return amount; }
    public double getThreshold() { return threshold; }
    public String getReason() { return reason; }
}
