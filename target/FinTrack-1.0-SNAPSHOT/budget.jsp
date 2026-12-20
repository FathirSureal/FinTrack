<%@ page import="java.util.List" %>
    <%@ page import="model.Category" %>
        <% String successMessage=(String) session.getAttribute("successMessage"); String errorMessage=(String)
            session.getAttribute("errorMessage"); session.removeAttribute("successMessage");
            session.removeAttribute("errorMessage"); %>
            <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
                <%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

                    <!DOCTYPE html>
                    <html lang="id">

                    <head>
                        <meta charset="UTF-8">
                        <meta name="viewport" content="width=device-width, initial-scale=1.0">
                        <title>Budget - FinTrack</title>

                        <link rel="icon" type="image/png" href="${pageContext.request.contextPath}/images/favicon.png">
                        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
                            rel="stylesheet">
                        <link rel="stylesheet"
                            href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
                        <link
                            href="https://fonts.googleapis.com/css2?family=Instrument+Sans:wght@400;600;700&display=swap"
                            rel="stylesheet">
                        <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">

                    </head>

                    <body>
                        <jsp:include page="navbar.jsp" />
                        <div id="budgetAI" class="modal fade" tabindex="-1" aria-labelledby="aiTitle" aria-hidden="true"
                            data-endpoint="${pageContext.request.contextPath}/budget/recommendation"
                            data-token="${sessionScope.budgetCsrf}">
                            <div class="modal-dialog modal-dialog-centered modal-dialog-scrollable">
                                <div class="modal-content rounded-4 border-0 shadow">
                                    <div class="modal-header border-0 px-4 pt-4 pb-2">
                                        <div>
                                            <div class="small fw-bold text-success mb-1"><i class="bi bi-stars"></i>
                                                GEMINI &middot; BULAN INI</div>
                                            <h2 class="fs-4 fw-bold mb-0" id="aiTitle">Rekomendasi Budget</h2>
                                        </div>
                                        <button type="button" class="btn-close" data-bs-dismiss="modal"
                                            aria-label="Tutup"></button>
                                    </div>
                                    <div class="modal-body px-4 pb-4">
                                        <c:choose>
                                            <c:when
                                                test="${empty sessionScope.budgetCsrf or requestScope.aiCategories == null}">
                                                <div class="alert alert-warning" role="alert">Buka menu Budget melalui
                                                    /budget. Jika pesan ini tetap muncul, periksa aiCategories dan
                                                    budgetCsrf di BudgetServlet.java.</div>
                                            </c:when>
                                            <c:when test="${empty aiCategories}">
                                                <p>Belum ada kategori pengeluaran yang tersedia. Tambahkan kategori atau
                                                    edit budget yang sudah ada.</p>
                                            </c:when>
                                            <c:otherwise>
                                                <form id="aiForm">
                                                    <label for="aiCategory" class="form-label fw-semibold">Kategori
                                                        pengeluaran</label>
                                                    <select class="form-select mb-3" id="aiCategory" required>
                                                        <option value="" selected disabled>Pilih kategori</option>
                                                        <c:forEach var="cat" items="${aiCategories}">
                                                            <option value="${cat.categoryID}">
                                                                <c:out value="${cat.name}" />
                                                            </option>
                                                        </c:forEach>
                                                    </select>
                                                    <p class="small text-secondary" id="aiPrivacy">Saat kamu meminta
                                                        saran, FinTrack mengirim ID dan nama kategori, total pemasukan,
                                                        sisa alokasi, serta total pengeluaran kategori bulan ini dan
                                                        bulan lalu ke Gemini. Rincian transaksi dan identitas akun tidak
                                                        disertakan.</p>
                                                    <div id="aiResult" hidden>
                                                        <div class="alert alert-success small py-2" id="aiConnected"
                                                            role="status">
                                                            <i class="bi bi-check-circle-fill me-1"></i>
                                                            Rekomendasi Gemini berhasil diterima.
                                                        </div>
                                                        <div class="p-3 rounded-4 mb-3"
                                                            style="background:#edf7f3;color:#083f36">
                                                            <div class="small" id="aiAmountLabel">Usulan anggaran</div>
                                                            <strong id="aiAmount" class="fs-3 d-block text-break"
                                                                aria-live="polite"></strong>
                                                            <div class="small" id="aiWarning"></div>
                                                        </div>
                                                        <div class="small mb-3">
                                                            <div class="d-flex justify-content-between">Pemasukan bulan
                                                                ini <strong id="aiIncome"></strong></div>
                                                            <div class="d-flex justify-content-between">Sisa alokasi
                                                                <strong id="aiRemaining"></strong>
                                                            </div>
                                                            <div class="d-flex justify-content-between">Pengeluaran
                                                                bulan lalu <strong id="aiPrevious"></strong></div>
                                                            <div class="d-flex justify-content-between">Pengeluaran
                                                                bulan ini <strong id="aiSpent"></strong></div>
                                                        </div>
                                                        <p class="small mb-1 fw-bold">Alasan Gemini untuk usulan awal
                                                        </p>
                                                        <p id="aiReason" class="small text-break"></p>
                                                        <div class="row g-2">
                                                            <div class="col-6">
                                                                <label for="aiPercent"
                                                                    class="small fw-semibold mb-1">Alokasi (%)</label>
                                                                <input id="aiPercent" class="form-control" type="number"
                                                                    min="0.01" max="100" step="0.01" required disabled>
                                                                <small class="text-muted">dari pemasukan</small>
                                                            </div>
                                                            <div class="col-6">
                                                                <label for="aiThreshold"
                                                                    class="small fw-semibold mb-1">Peringatan
                                                                    (%)</label>
                                                                <input id="aiThreshold" class="form-control"
                                                                    type="number" min="0.01" max="100" step="0.01"
                                                                    required disabled>
                                                                <small class="text-muted">dari budget kategori</small>
                                                            </div>
                                                        </div>
                                                        <p class="small text-secondary mt-3">Cek nominalnya. Budget baru
                                                            disimpan saat kamu menekan Terapkan Budget.</p>
                                                    </div>
                                                    <div class="alert alert-warning small" role="alert" id="aiError"
                                                        hidden></div>
                                                    <div class="d-flex gap-2 mt-2">
                                                        <button type="button" id="aiBack"
                                                            class="btn btn-light rounded-pill px-3"
                                                            hidden>Kembali</button>
                                                        <button type="submit" id="aiSubmit"
                                                            class="btn rounded-pill text-white flex-grow-1 py-2 fw-semibold"
                                                            style="background:#083f36" aria-live="polite">Minta
                                                            Rekomendasi</button>
                                                    </div>
                                                </form>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <!-- DELETE MODAL -->
                        <div class="modal fade" id="deleteModal" data-bs-backdrop="static" data-bs-keyboard="false"
                            tabindex="-1" aria-labelledby="deleteModalLabel" aria-hidden="true">
                            <div class="modal-dialog modal-dialog-centered">
                                <div class="modal-content trx-modal-content">
                                    <form action="<%= request.getContextPath() %>/budget" method="POST">
                                        <div class="modal-header trx-modal-header border-0 pb-0">
                                            <h1 class="modal-title fs-5 fw-bold" id="deleteModalLabel">Delete Budget
                                            </h1>
                                            <button type="button" class="btn-close" data-bs-dismiss="modal"
                                                aria-label="Close"></button>
                                        </div>
                                        <div class="modal-body trx-modal-body pb-4">
                                            <p class="text-dark mb-1">
                                                Are you sure you want to delete the budget for
                                                <strong id="deleteCategoryNameDisplay" class="text-danger"></strong>?
                                            </p>
                                            <p class="text-danger small mb-4 fw-medium">
                                                <i class="bi bi-exclamation-triangle-fill me-1"></i> Deleted data cannot
                                                be recovered.
                                            </p>
                                            <input type="hidden" name="action" value="delete">
                                            <input type="hidden" name="budgetId" id="deleteBudgetIdInput" value="">
                                            <div class="d-flex justify-content-center gap-3 mt-4">
                                                <button type="button" class="btn btn-light rounded-pill px-4 py-2"
                                                    data-bs-dismiss="modal">Cancel</button>
                                                <button type="submit" class="btn btn-danger rounded-pill px-4 py-2">Yes,
                                                    Delete</button>
                                            </div>
                                        </div>
                                    </form>
                                </div>
                            </div>
                        </div>

                        <!-- EDIT MODAL -->
                        <div class="modal fade" id="editModal" data-bs-backdrop="static" data-bs-keyboard="false"
                            tabindex="-1" aria-labelledby="editModalLabel" aria-hidden="true">
                            <div class="modal-dialog modal-dialog-centered">
                                <div class="modal-content trx-modal-content">
                                    <form action="<%= request.getContextPath() %>/budget" method="POST"
                                        id="editBudgetForm">
                                        <input type="hidden" name="action" value="edit">
                                        <input type="hidden" name="budgetId" id="editBudgetIdInput">
                                        <input type="hidden" name="threshold" id="editThresholdHidden">
                                        <div class="modal-header trx-modal-header">
                                            <h1 class="modal-title fs-5 fw-bold" id="editModalLabel">Edit Budget</h1>
                                            <button type="button" class="btn-close" data-bs-dismiss="modal"
                                                aria-label="Close"></button>
                                        </div>
                                        <div class="modal-body trx-modal-body">
                                            <div class="form-group mb-3">
                                                <label class="form-label">Budget Category</label>
                                                <input type="text" class="form-control bg-light"
                                                    id="editCategoryNameDisplay" readonly>
                                            </div>
                                            <div class="form-group mb-3">
                                                <label for="editAmountInput" class="form-label">Budget Amount</label>
                                                <div class="input-group">
                                                    <span class="input-group-text">Rp</span>
                                                    <input type="text" class="form-control" id="editAmountInput"
                                                        name="amount" inputmode="numeric" pattern="[0-9]+" required>
                                                </div>
                                                <p class="helper-text">Enter the maximum budget for this category.</p>
                                            </div>
                                            <div class="form-group mb-3">
                                                <div
                                                    class="threshold-heading d-flex justify-content-between align-items-center mb-2">
                                                    <label for="editThresholdSlider" class="form-label mb-0">Warning
                                                        Threshold</label>
                                                    <span class="threshold-value fw-bold" style="color:#083F36;"
                                                        id="editThresholdValue">Rp0</span>
                                                </div>
                                                <input type="range" class="threshold-slider w-100"
                                                    id="editThresholdSlider" min="0" max="0" step="1000" value="0">
                                                <div class="threshold-limits d-flex justify-content-between mt-1">
                                                    <span class="small text-muted">Rp0</span>
                                                    <span class="small text-muted" id="editThresholdMaximum">Rp0</span>
                                                </div>
                                                <p class="helper-text mt-2">The maximum warning threshold follows the
                                                    budget amount.</p>
                                            </div>
                                        </div>
                                        <div class="modal-footer trx-modal-footer">
                                            <button type="button" class="btn btn-trx-cancel rounded-pill px-4"
                                                data-bs-dismiss="modal">Cancel</button>
                                            <button type="submit" class="btn btn-trx-submit rounded-pill px-4">
                                                <i class="bi bi-check-circle me-2"></i> Save Changes
                                            </button>
                                        </div>
                                    </form>
                                </div>
                            </div>
                        </div>

                        <!-- HEADER -->
                        <div class="budget-header mb-3">
                            <div class="container">
                                <p class="mb-1 text-light-teal">Manage your budget,</p>
                                <h2 class="fw-bold mb-0">Budget</h2>
                            </div>
                        </div>

                        <main class="container budget-card-container mb-5">

                            <!-- SUMMARY KOTAK PANJANG -->
                            <div class="budget-summary-box">
                                <div class="bs-top">
                                    <span class="bs-label">Total Budget for this month</span>
                                    <span class="bs-amount">
                                        Rp.
                                        <fmt:formatNumber value="${totalBudget}" type="number" minFractionDigits="2" />
                                    </span>
                                </div>
                                <div class="bs-prog-wrap">
                                    <div class="bs-prog">
                                        <div class="bs-prog-fill" style="width:${percentage > 100 ? 100 : percentage}%;
                               background:${percentage > 100 ? '#ef4444' : '#9EDE04'};">
                                        </div>
                                    </div>
                                    <span class="bs-pct" style="color:${percentage > 100 ? '#dc2626' : '#111827'};">
                                        ${percentage}%
                                    </span>
                                </div>
                                <div class="bs-stats">
                                    <span>
                                        Rp.
                                        <fmt:formatNumber value="${spentAmount}" type="number" minFractionDigits="2" />
                                        Spent
                                    </span>
                                    <span style="color:${remainingAmount < 0 ? '#dc2626' : '#9ca3af'};">
                                        Rp.
                                        <fmt:formatNumber value="${remainingAmount}" type="number"
                                            minFractionDigits="2" /> Remaining
                                    </span>
                                </div>
                            </div>

                            <!-- BUDGET PER CATEGORY -->
                            <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-3">
                                <p class="section-hd mb-0">Budget per Category</p>

                                <button type="button" class="btn btn-success rounded-pill" data-bs-toggle="modal"
                                    data-bs-target="#budgetAI">
                                    <i class="bi bi-stars"></i>
                                    Rekomendasi AI
                                </button>
                            </div>
                            <div class="row g-4">

                                <c:forEach var="item" items="${budgetCards}">
                                    <div class="col-12 col-md-6 col-lg-4">
                                        <div class="bic">
                                            <div class="bic-accent"
                                                style="background:${item.percentage >= item.threshold ? '#ef4444' : '#9EDE04'};">
                                            </div>
                                            <div class="bic-main">
                                                <div class="bic-head">
                                                    <span class="cat-name">${item.categoryName}</span>
                                                    <div class="d-flex gap-1">
                                                        <button type="button" class="act-btn" data-bs-toggle="modal"
                                                            data-bs-target="#editModal" data-id="${item.budgetId}"
                                                            data-name="${item.categoryName}"
                                                            data-amount="${item.categoryBudget}"
                                                            data-threshold="${item.threshold}">
                                                            <i class="bi bi-pencil-fill"></i>
                                                        </button>
                                                        <button type="button" class="act-btn" data-bs-toggle="modal"
                                                            data-bs-target="#deleteModal" data-id="${item.budgetId}"
                                                            data-name="${item.categoryName}">
                                                            <i class="bi bi-trash-fill"></i>
                                                        </button>
                                                    </div>
                                                </div>
                                                <div class="bic-body">
                                                    <div>
                                                        <p class="micro-lbl">Budget</p>
                                                        <div class="b-amt">
                                                            Rp
                                                            <fmt:formatNumber value="${item.categoryBudget}"
                                                                type="number" minFractionDigits="0" />
                                                        </div>
                                                    </div>
                                                    <p class="rem-lbl">
                                                        Rp
                                                        <fmt:formatNumber value="${item.remainingAmount}" type="number"
                                                            minFractionDigits="0" /> remaining
                                                    </p>
                                                    <div>
                                                        <div class="b-prog">
                                                            <div class="b-prog-fill ${item.percentage >= item.threshold ? 'fill-warn' : 'fill-safe'}"
                                                                style="width:${item.percentage > 100 ? 100 : item.percentage}%;">
                                                            </div>
                                                        </div>
                                                        <div
                                                            class="d-flex justify-content-between align-items-center mt-2">
                                                            <c:choose>
                                                                <c:when test="${item.percentage >= item.threshold}">
                                                                    <span class="st-badge st-warn">
                                                                        <i class="bi bi-exclamation-triangle-fill"></i>
                                                                        WARNING
                                                                    </span>
                                                                </c:when>
                                                                <c:otherwise>
                                                                    <span class="st-badge st-safe">
                                                                        <i class="bi bi-check-circle-fill"></i> SAFE
                                                                    </span>
                                                                </c:otherwise>
                                                            </c:choose>
                                                            <span class="pct-txt">${item.percentage}%</span>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </c:forEach>

                                <!-- ADD NEW BUDGET -->
                                <div class="col-12 col-md-6 col-lg-4">
                                    <button type="button" class="add-bud-btn"
                                        onclick="window.location.href='<%= request.getContextPath() %>/addbudget'">
                                        <span class="add-bud-ico"><i class="bi bi-plus"></i></span>
                                        <span>Add New Budget</span>
                                    </button>
                                </div>

                            </div>
                        </main>

                        <!-- TOAST -->
                        <div class="toast-container position-fixed bottom-0 end-0 p-4" style="z-index:1055;">
                            <% if (successMessage !=null) { %>
                                <div id="liveToastSuccess"
                                    class="toast align-items-center text-bg-success border-0 shadow-lg" role="alert">
                                    <div class="d-flex">
                                        <div class="toast-body fw-medium">
                                            <i class="bi bi-check-circle-fill me-2"></i>
                                            <%= successMessage %>
                                        </div>
                                        <button type="button" class="btn-close btn-close-white me-2 m-auto"
                                            data-bs-dismiss="toast"></button>
                                    </div>
                                </div>
                                <% } %>
                                    <% if (errorMessage !=null) { %>
                                        <div id="liveToastError"
                                            class="toast align-items-center text-bg-danger border-0 shadow-lg"
                                            role="alert">
                                            <div class="d-flex">
                                                <div class="toast-body fw-medium">
                                                    <i class="bi bi-exclamation-triangle-fill me-2"></i>
                                                    <%= errorMessage %>
                                                </div>
                                                <button type="button" class="btn-close btn-close-white me-2 m-auto"
                                                    data-bs-dismiss="toast"></button>
                                            </div>
                                        </div>
                                        <% } %>
                        </div>

                        <script src="https://code.iconify.design/iconify-icon/1.0.7/iconify-icon.min.js"></script>
                        <script
                            src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

                        <script>

                            document.addEventListener('DOMContentLoaded', function () {

                                var toastElSuccess = document.getElementById('liveToastSuccess');
                                if (toastElSuccess) new bootstrap.Toast(toastElSuccess, { delay: 3000 }).show();

                                var toastElError = document.getElementById('liveToastError');
                                if (toastElError) new bootstrap.Toast(toastElError, { delay: 4000 }).show();

                                function formatRupiahModal(value) {
                                    return new Intl.NumberFormat("id-ID", {
                                        style: "currency", currency: "IDR", maximumFractionDigits: 0
                                    }).format(value);
                                }

                                const editModal = document.getElementById('editModal');
                                const editAmountInput = document.getElementById('editAmountInput');
                                const editThresholdSlider = document.getElementById('editThresholdSlider');
                                const editThresholdValue = document.getElementById('editThresholdValue');
                                const editThresholdMaximum = document.getElementById('editThresholdMaximum');
                                const editThresholdHidden = document.getElementById('editThresholdHidden');

                                if (editModal) {
                                    function updateEditHiddenPercentage() {
                                        const amount = Number(editAmountInput.value.replace(/\D/g, "")) || 0;
                                        const sliderVal = Number(editThresholdSlider.value) || 0;
                                        editThresholdHidden.value = amount > 0 ? Math.round((sliderVal / amount) * 100) : 0;
                                    }

                                    editModal.addEventListener('show.bs.modal', function (event) {
                                        var button = event.relatedTarget;
                                        var id = button.getAttribute('data-id');
                                        var name = button.getAttribute('data-name');
                                        var amount = Math.round(parseFloat(button.getAttribute('data-amount')));
                                        var thresholdPercent = parseFloat(button.getAttribute('data-threshold'));
                                        var thresholdRupiah = Math.round(amount * (thresholdPercent / 100));

                                        document.getElementById('editBudgetIdInput').value = id;
                                        document.getElementById('editCategoryNameDisplay').value = name;
                                        editAmountInput.value = amount;
                                        editThresholdSlider.max = amount;
                                        editThresholdSlider.step = Math.max(1000, Math.round(amount / 100));
                                        editThresholdSlider.value = thresholdRupiah;
                                        editThresholdSlider.disabled = false;
                                        editThresholdValue.textContent = formatRupiahModal(thresholdRupiah);
                                        editThresholdMaximum.textContent = formatRupiahModal(amount);
                                        updateEditHiddenPercentage();
                                    });

                                    editAmountInput.addEventListener("input", function () {
                                        this.value = this.value.replace(/\D/g, "");
                                        const currentAmount = Number(this.value) || 0;
                                        if (currentAmount > 0) {
                                            editThresholdSlider.disabled = false;
                                            editThresholdSlider.max = currentAmount;
                                            editThresholdSlider.step = Math.max(1000, Math.round(currentAmount / 100));
                                            if (Number(editThresholdSlider.value) > currentAmount)
                                                editThresholdSlider.value = Math.round(currentAmount * 0.8);
                                            editThresholdMaximum.textContent = formatRupiahModal(currentAmount);
                                            editThresholdValue.textContent = formatRupiahModal(Number(editThresholdSlider.value));
                                        } else {
                                            editThresholdSlider.disabled = true;
                                            editThresholdSlider.max = 0;
                                            editThresholdSlider.value = 0;
                                            editThresholdMaximum.textContent = formatRupiahModal(0);
                                            editThresholdValue.textContent = formatRupiahModal(0);
                                        }
                                        updateEditHiddenPercentage();
                                    });

                                    editThresholdSlider.addEventListener("input", function () {
                                        editThresholdValue.textContent = formatRupiahModal(Number(this.value));
                                        updateEditHiddenPercentage();
                                    });
                                }

                                const deleteModal = document.getElementById('deleteModal');
                                if (deleteModal) {
                                    deleteModal.addEventListener('show.bs.modal', function (event) {
                                        var button = event.relatedTarget;
                                        deleteModal.querySelector('#deleteBudgetIdInput').value = button.getAttribute('data-id');
                                        deleteModal.querySelector('#deleteCategoryNameDisplay').textContent = button.getAttribute('data-name');
                                    });
                                }
                            });
                        </script>
                        <script>
                            (() => {
                                const byId = id => document.getElementById(id);
                                const modal = byId('budgetAI'), form = byId('aiForm');
                                if (!form) return;
                                const category = byId('aiCategory'), percent = byId('aiPercent'), threshold = byId('aiThreshold');
                                const submit = byId('aiSubmit'), back = byId('aiBack'), error = byId('aiError');
                                const rupiah = value => 'Rp' + Number(value).toLocaleString('id-ID', { maximumFractionDigits: 2 });
                                let draft = null, busy = false;

                                function message(text = '') {
                                    error.textContent = text;
                                    error.hidden = !text;
                                }

                                function render() {
                                    category.disabled = busy || !!draft;
                                    percent.disabled = threshold.disabled = !draft || busy;
                                    submit.disabled = back.disabled = busy;
                                    back.hidden = byId('aiResult').hidden = !draft;
                                    byId('aiPrivacy').hidden = !!draft;
                                    submit.textContent = busy ? (draft ? 'Menyimpan...' : 'Meminta saran Gemini...')
                                        : (draft ? 'Terapkan Budget' : 'Minta Rekomendasi');
                                }

                                function preview() {
                                    if (!draft) return;
                                    const valid = percent.validity.valid && threshold.validity.valid;
                                    // Bilangan bulat untuk menghindari selisih satu rupiah pada perkalian pecahan.
                                    const cents = value => BigInt(String(value).split('.')[0]) * 100n
                                        + BigInt(((String(value).split('.')[1] || '') + '00').slice(0, 2));
                                    const amount = valid ? cents(draft.income) * BigInt(Math.round(percent.valueAsNumber * 100)) / 1000000n : 0n;
                                    byId('aiAmount').textContent = valid ? 'Rp' + amount.toLocaleString('id-ID') : '-';
                                    byId('aiWarning').textContent = valid ? 'Peringatan saat pengeluaran mencapai '
                                        + rupiah(Number(amount) * threshold.valueAsNumber / 100) : '';
                                    byId('aiAmountLabel').textContent = percent.valueAsNumber === draft.percentage
                                        ? 'Usulan anggaran' : 'Anggaran setelah diedit';
                                    const exceeds = amount < 1n || amount * 100n > cents(draft.remaining);
                                    submit.disabled = busy || !valid || exceeds;
                                    message(!valid ? 'Isi persentase 0,01 sampai 100 dengan maksimal dua desimal.'
                                        : exceeds ? 'Nominal harus minimal Rp1 dan tidak melebihi sisa alokasi.'
                                            : Number(amount) < Number(draft.spent) ? 'Pengeluaran bulan ini sudah melebihi usulan ini.' : '');
                                }

                                async function post(values) {
                                    const response = await fetch(modal.dataset.endpoint, {
                                        method: 'POST',
                                        headers: { 'X-Budget-CSRF': modal.dataset.token },
                                        body: new URLSearchParams(values)
                                    });
                                    const data = await response.json().catch(() => ({}));
                                    if (!response.ok || data.error || (!data.id && !data.ok)) {
                                        throw new Error(data.error || 'Server belum mengembalikan hasil. Muat ulang halaman.');
                                    }
                                    return data;
                                }

                                function reset() {
                                    if (draft) post({ action: 'discard', id: draft.id }).catch(() => { });
                                    draft = null;
                                    message();
                                    render();
                                }

                                back.addEventListener('click', reset);
                                modal.addEventListener('hide.bs.modal', e => { if (busy) e.preventDefault(); });
                                modal.addEventListener('hidden.bs.modal', () => { reset(); form.reset(); });
                                percent.addEventListener('input', preview);
                                threshold.addEventListener('input', preview);
                                category.addEventListener('change', () => message());
                                form.addEventListener('submit', async event => {
                                    event.preventDefault();
                                    if (busy) return;
                                    busy = true;
                                    render();
                                    message();
                                    try {
                                        if (draft) {
                                            await post({
                                                action: 'apply', id: draft.id, percentage: percent.valueAsNumber.toString(),
                                                threshold: threshold.valueAsNumber.toString()
                                            });
                                            window.location.reload();
                                            return;
                                        }
                                        const result = await post({ action: 'generate', categoryId: category.value });
                                        if (!result.id || typeof result.reason !== 'string' || !result.reason.trim()
                                            || !(Number(result.amount) > 0) || !(Number(result.percentage) > 0)
                                            || !(Number(result.threshold) > 0) || !(Number(result.income) > 0)
                                            || !(Number(result.remaining) > 0)) {
                                            throw new Error('Jawaban belum lengkap. Coba lagi.');
                                        }
                                        draft = result;
                                        percent.value = draft.percentage;
                                        threshold.value = draft.threshold;
                                        for (const key of ['Income', 'Remaining', 'Previous', 'Spent']) {
                                            byId('ai' + key).textContent = rupiah(draft[key.toLowerCase()]);
                                        }
                                        byId('aiReason').textContent = draft.reason;
                                    } catch (e) {
                                        busy = false;
                                        render();
                                        message(e instanceof TypeError ? 'Koneksi terputus. Muat ulang untuk mengecek budget.' : e.message);
                                        return;
                                    }
                                    busy = false;
                                    render();
                                    preview();
                                });
                            })();
                        </script>

                    </body>

                    </html>