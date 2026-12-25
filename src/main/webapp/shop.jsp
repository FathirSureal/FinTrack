<%@ page isELIgnored="false" language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
            <%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
                <c:if test="${empty sessionScope.user or requestScope.products == null}">
                    <c:redirect url="/shop" />
                </c:if>
                <fmt:setLocale value="id_ID" />
                <c:url var="shopUrl" value="/shop" />
                <c:set var="token" value="${sessionScope.shopToken}" />
                <c:set var="onlyFavorites" value="${param.favorites eq '1' and empty panel and empty selected}" />
                <c:url var="historyUrl" value="/shop">
                    <c:param name="panel" value="history" />
                </c:url>
                <c:url var="favoritesUrl" value="/shop">
                    <c:param name="favorites" value="1" />
                </c:url>
                <c:set var="pageTitle" value="E-Money Shop" />
                <c:choose>
                    <c:when test="${not empty selected}">
                        <c:set var="pageTitle" value="Product Details" />
                    </c:when>
                    <c:when test="${panel eq 'cart' and not empty shopPayment}">
                        <c:set var="pageTitle" value="Payment" />
                    </c:when>
                    <c:when test="${panel eq 'cart'}">
                        <c:set var="pageTitle" value="Shopping Cart" />
                    </c:when>
                    <c:when test="${panel eq 'history'}">
                        <c:set var="pageTitle" value="Purchase History" />
                    </c:when>
                    <c:when test="${onlyFavorites}">
                        <c:set var="pageTitle" value="Favorites" />
                    </c:when>
                </c:choose>
                <!DOCTYPE html>
                <html lang="en">

                <head>
                    <meta charset="UTF-8">
                    <meta name="viewport" content="width=device-width, initial-scale=1">
                    <title>FinTrack - Shop</title>

                    <link rel="icon" type="image/png" href="${pageContext.request.contextPath}/images/favicon.png">
                    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
                        rel="stylesheet">
                    <link rel="stylesheet"
                        href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
                    <link href="https://fonts.googleapis.com/css2?family=Instrument+Sans:wght@400;600;700&display=swap"
                        rel="stylesheet">
                    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">
                    <style>
                        .shop-detail-visual {
                            display: flex;
                            align-items: center;
                            justify-content: center;
                            min-height: 260px;
                            height: 100%;
                            padding: 1rem;
                            background: #eff7ed;
                            border-radius: 18px;
                        }

                        .shop-photo {
                            display: none;
                            object-fit: contain;
                        }

                        .shop-card-image .shop-photo {
                            width: min(76%, 170px);
                            height: 105px;
                            border-radius: 12px;
                            filter: drop-shadow(0 8px 9px rgba(0, 0, 0, .16));
                        }

                        .shop-card-image .shop-fav-btn {
                            z-index: 1;
                        }

                        .shop-detail-visual .shop-photo {
                            width: 100%;
                            height: auto;
                            max-height: 230px;
                        }

                        .shop-photo.is-ready {
                            display: block;
                        }

                        .shop-photo.is-ready+.shop-emoney-card {
                            display: none;
                        }

                        .shop-cart-add:disabled {
                            opacity: .45;
                            cursor: not-allowed;
                        }

                        .trx-overlap-container.shop-overlap {
                            margin-top: -2.4rem;
                        }
                    </style>
                </head>

                <body>

                    <jsp:include page="/navbar.jsp" />

                    <form id="openCart" method="get" action="${shopUrl}" hidden>
                        <input type="hidden" name="panel" value="cart">
                    </form>

                    <!-- HEADER -->
                    <div class="trx-header">
                        <div class="container">
                            <div class="d-flex justify-content-between align-items-center flex-wrap gap-3">
                                <div>
                                    <p class="mb-1 text-light-teal">Find your favorite e-money card.</p>
                                    <h2 class="fw-bold mb-0">${pageTitle}</h2>
                                </div>
                                <div class="d-flex align-items-center flex-wrap gap-2">
                                    <c:if test="${not empty panel or not empty selected or onlyFavorites}">
                                        <a class="btn-date-dash text-decoration-none" href="${shopUrl}">
                                            <i class="bi bi-arrow-left"></i> Back to shop
                                        </a>
                                    </c:if>
                                    <a class="btn-date-dash text-decoration-none ${onlyFavorites ? 'active-nav' : ''}"
                                        href="${favoritesUrl}">
                                        <i class="bi bi-heart"></i> Favorites
                                    </a>
                                    <a class="btn-date-dash text-decoration-none ${panel eq 'history' ? 'active-nav' : ''}"
                                        href="${historyUrl}">
                                        <i class="bi bi-clock-history"></i> History
                                    </a>
                                    <button class="btn-eye-trx shop-cart-btn" id="cartButton" title="Cart" type="submit"
                                        form="openCart" aria-label="Cart">
                                        <i class="bi bi-cart3"></i>
                                        <span class="shop-cart-badge" id="cartBadge"
                                            style="display:${cart.count gt 0 ? 'flex' : 'none'}"
                                            aria-live="polite">${cart.count}</span>
                                    </button>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- MAIN CONTENT -->
                    <div
                        class="container trx-overlap-container mb-5 ${empty panel and empty selected ? 'shop-overlap' : ''}">

                        <c:if test="${not empty shopMessage}">
                            <div id="shopMessage" data-failed="${shopFailed eq true}" role="status"
                                class="alert ${shopFailed ? 'alert-warning' : 'alert-success'}">
                                <c:out value="${shopMessage}" />
                            </div>
                        </c:if>
                        <c:if test="${(panel eq 'cart' and (not empty cart.items or not empty shopPayment))
              or (panel eq 'history' and not empty orderHistory)}">

                            <c:url var="profileUrl" value="/profile" />

                            <section
                                class="trx-table-card p-4 mb-3 d-flex align-items-center justify-content-between flex-wrap gap-3"
                                lang="id" aria-labelledby="shippingTitle">

                                <div class="text-break">
                                    <h3 id="shippingTitle" class="fs-6 fw-bold mb-2">
                                        <i class="bi bi-geo-alt me-1 text-success"></i>
                                        ${panel eq 'history' ? 'Alamat profil saat ini' : 'Alamat pengiriman'}
                                    </h3>

                                    <c:choose>
                                        <c:when test="${not empty shippingProfile.address}">

                                            <strong>
                                                <c:out value="${shippingProfile.displayName}" />
                                            </strong>

                                            <c:if test="${not empty shippingProfile.phoneNumber}">
                                                ·
                                                <c:out value="${shippingProfile.phoneNumber}" />
                                            </c:if>

                                            <div style="white-space: pre-line">
                                                <c:out value="${shippingProfile.address}" />
                                            </div>

                                            <c:if test="${panel eq 'history' or not empty shopPayment}">
                                                <small class="text-secondary">
                                                    Alamat mengikuti profil terbaru dan bisa berbeda dari saat
                                                    pembelian.
                                                </small>
                                            </c:if>

                                        </c:when>

                                        <c:when test="${panel eq 'cart' and empty shopPayment}">
                                            <div class="text-danger" role="alert">
                                                Lengkapi alamat di profil sebelum checkout.
                                            </div>
                                        </c:when>

                                        <c:otherwise>
                                            Alamat di profil masih kosong.
                                        </c:otherwise>
                                    </c:choose>
                                </div>

                                <a class="btn-trx-cancel text-decoration-none" href="${fn:escapeXml(profileUrl)}">
                                    ${empty shippingProfile.address ? 'Lengkapi profil' : 'Ubah profil'}
                                </a>

                            </section>
                        </c:if>

                        <c:choose>
                            <%-- PRODUCT DETAILS --%>
                                <c:when test="${not empty selected}">
                                    <section class="trx-table-card p-4">
                                        <div class="row g-4 align-items-stretch">
                                            <div class="col-12 col-md-5">
                                                <div class="shop-detail-visual">
                                                    <img class="shop-photo"
                                                        src="${pageContext.request.contextPath}/images/products/${fn:escapeXml(selected.productId)}.png"
                                                        alt="Card ${fn:escapeXml(selected.productName)}"
                                                        onload="this.classList.add('is-ready')">
                                                    <div class="shop-emoney-card">
                                                        <i class="bi bi-cpu shop-emoney-chip"></i>
                                                        <span class="shop-emoney-brand text-truncate">
                                                            <c:out value="${selected.productName}" />
                                                        </span>
                                                        <span class="shop-emoney-bank">
                                                            <c:out value="${selected.bank.bankName}" />
                                                        </span>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-12 col-md-7 d-flex flex-column justify-content-center">
                                                <h3 class="fw-bold mb-1">
                                                    <c:out value="${selected.productName}" />
                                                </h3>
                                                <p class="shop-product-bank">
                                                    <c:out value="${selected.bank.bankName}" /> ·
                                                    <c:out value="${selected.productId}" />
                                                </p>
                                                <p class="shop-product-price">Rp
                                                    <fmt:formatNumber value="${selected.unitPrice}"
                                                        maxFractionDigits="2" />
                                                </p>
                                                <div class="mb-4">
                                                    <span class="trx-badge-category">Stock: ${selected.stock}
                                                        <c:out value="${selected.unit}" />
                                                    </span>
                                                </div>
                                                <c:choose>
                                                    <c:when test="${selected.stock gt 0}">
                                                        <form method="post" action="${shopUrl}"
                                                            class="d-flex align-items-end flex-wrap gap-3">
                                                            <input type="hidden" name="token" value="${token}">
                                                            <input type="hidden" name="action" value="add">
                                                            <input type="hidden" name="id"
                                                                value="${fn:escapeXml(selected.productId)}">
                                                            <div>
                                                                <label class="trx-label" for="qty">Quantity</label>
                                                                <input id="qty" class="trx-input"
                                                                    style="max-width: 110px" type="number" name="qty"
                                                                    min="1" max="${selected.stock}" value="1" required>
                                                            </div>
                                                            <button class="btn-trx-submit py-3" type="submit">
                                                                <i class="bi bi-cart-plus"></i> Add to cart
                                                            </button>
                                                        </form>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <div><span class="trx-type-badge type-expense">Out of
                                                                stock</span></div>
                                                    </c:otherwise>
                                                </c:choose>
                                            </div>
                                        </div>
                                    </section>
                                </c:when>

                                <%-- SNAP SANDBOX. Nominal selalu dari salinan pesanan di server. --%>
                                    <c:when test="${panel eq 'cart' and not empty shopPayment}">
                                        <section class="dash-card summary-green h-auto mx-auto" style="max-width: 720px"
                                            aria-labelledby="checkoutTitle">
                                            <div
                                                class="d-flex flex-wrap gap-2 justify-content-between align-items-center mb-2">
                                                <h5 id="checkoutTitle" class="fw-bold mb-0">Order summary</h5>
                                                <span class="badge rounded-pill text-bg-warning">Midtrans Sandbox · Test
                                                    only</span>
                                            </div>
                                            <p class="small text-secondary text-break">Order
                                                <c:out value="${shopPayment.orderId}" />
                                            </p>
                                            <c:forEach var="line" items="${shopPayment.lines}">
                                                <div
                                                    class="d-flex justify-content-between flex-wrap py-2 border-bottom gap-2">
                                                    <span>
                                                        <c:out value="${line.name}" /> × ${line.quantity}
                                                    </span>
                                                    <span class="trx-amount">Rp
                                                        <fmt:formatNumber value="${line.subtotal}"
                                                            maxFractionDigits="2" />
                                                    </span>
                                                </div>
                                            </c:forEach>
                                            <div
                                                class="d-flex justify-content-between align-items-center flex-wrap gap-2 mt-3">
                                                <div class="small text-secondary">FinTrack wallet
                                                    #${shopPayment.accountId}
                                                    <c:forEach var="w" items="${shopWallets}">
                                                        <c:if test="${w.accountId eq shopPayment.accountId}"> ·
                                                            <c:out value="${w.accountName}" />
                                                        </c:if>
                                                    </c:forEach>
                                                </div>
                                                <p class="amount">Total Rp
                                                    <fmt:formatNumber value="${shopPayment.amount}"
                                                        maxFractionDigits="2" />
                                                </p>
                                            </div>
                                            <div class="mt-4 p-3 rounded-4 bg-light">
                                                <c:choose>
                                                    <c:when test="${shopPayment.state eq 'VERIFIED'}">
                                                        <h6>Payment verified</h6>
                                                        <p class="mb-0">Do not pay again. Check wallet balance, stock
                                                            and the Shopping category,
                                                            then retry recording this purchase.</p>
                                                    </c:when>
                                                    <c:when test="${shopPayment.state eq 'CREATING'}">
                                                        <p class="mb-0">Preparing payment. If interrupted, check again
                                                            after 90 seconds.</p>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <h6>Waiting for payment</h6>
                                                        <p class="mb-1">Open the test checkout in a new tab. Use the
                                                            Midtrans simulator only.
                                                            Never transfer real money.</p>
                                                        <p class="mb-0 small text-secondary">Return here to check the
                                                            result. If you already paid,
                                                            use Check payment. The payment window is 15 minutes.</p>
                                                    </c:otherwise>
                                                </c:choose>
                                            </div>
                                            <div class="d-flex flex-wrap align-items-center gap-2 mt-3">
                                                <c:if test="${not empty paymentUrl and shopPayment.state eq 'PENDING'}">
                                                    <a class="btn-trx-submit text-decoration-none" target="_blank"
                                                        rel="noopener noreferrer"
                                                        href="${fn:escapeXml(paymentUrl)}">Open Midtrans Sandbox <i
                                                            class="bi bi-box-arrow-up-right ms-1"></i></a>
                                                </c:if>
                                                <form id="checkMidtrans" action="${shopUrl}" method="post"
                                                    data-auto="${shopPayment.state eq 'PENDING' and not shopFailed}">
                                                    <input type="hidden" name="token" value="${fn:escapeXml(token)}">
                                                    <input type="hidden" name="action" value="checkPayment">
                                                    <input type="hidden" name="orderId"
                                                        value="${fn:escapeXml(shopPayment.orderId)}">
                                                    <button class="btn-trx-cancel" type="submit">${shopPayment.state eq
                                                        'VERIFIED' ? 'Retry recording' : 'Check payment'}</button>
                                                </form>
                                                <c:if test="${shopPayment.state eq 'PENDING'}">
                                                    <form action="${shopUrl}" method="post" id="cancelMidtrans"
                                                        class="ms-auto">
                                                        <input type="hidden" name="token"
                                                            value="${fn:escapeXml(token)}">
                                                        <input type="hidden" name="action" value="cancelPayment">
                                                        <input type="hidden" name="orderId"
                                                            value="${fn:escapeXml(shopPayment.orderId)}">
                                                        <button class="btn-trx-delete-confirm" type="submit">Cancel
                                                            payment</button>
                                                    </form>
                                                </c:if>
                                            </div>
                                            <div class="form-text" id="paymentHint" role="status"></div>
                                        </section>
                                    </c:when>

                                    <%-- CART --%>
                                        <c:when test="${panel eq 'cart'}">
                                            <c:if test="${empty cart.items}">
                                                <section class="trx-table-card">
                                                    <div class="trx-empty d-flex">
                                                        <i class="bi bi-cart3"></i>
                                                        <p>Your cart is empty.</p>
                                                        <a class="btn-trx-submit text-decoration-none"
                                                            href="${shopUrl}">Continue shopping</a>
                                                    </div>
                                                </section>
                                            </c:if>
                                            <c:if test="${not empty cart.items}">
                                                <c:set var="canCheckout" value="${true}" />
                                                <div class="row g-4 align-items-start">
                                                    <div class="col-12 col-lg-8">
                                                        <section class="trx-table-card">
                                                            <div class="trx-filter-bar"><span
                                                                    class="trx-filter-bar-title">Items</span></div>
                                                            <c:forEach var="row" items="${cart.items}">
                                                                <c:set var="p" value="${row.product}" />
                                                                <div
                                                                    class="d-flex flex-wrap align-items-center justify-content-between gap-3 px-4 py-3 border-bottom">
                                                                    <div>
                                                                        <h6 class="shop-product-name">
                                                                            <c:out value="${p.productName}" />
                                                                        </h6>
                                                                        <div class="small text-secondary">
                                                                            Rp
                                                                            <fmt:formatNumber value="${p.unitPrice}"
                                                                                maxFractionDigits="2" />
                                                                            × ${row.quantity} · Stock: ${p.stock}
                                                                        </div>
                                                                        <c:if test="${row.quantity gt p.stock}">
                                                                            <c:set var="canCheckout" value="${false}" />
                                                                            <div class="small text-danger">Reduce the
                                                                                quantity or remove this item.</div>
                                                                        </c:if>
                                                                    </div>
                                                                    <form action="${shopUrl}" method="post"
                                                                        class="d-flex align-items-center gap-2 ms-auto">
                                                                        <input type="hidden" name="token"
                                                                            value="${token}">
                                                                        <input type="hidden" name="id"
                                                                            value="${fn:escapeXml(p.productId)}">
                                                                        <c:if test="${p.stock gt 0}">
                                                                            <input class="trx-input" style="width: 80px"
                                                                                aria-label="Quantity ${fn:escapeXml(p.productName)}"
                                                                                type="number" min="1" max="${p.stock}"
                                                                                name="qty" value="${row.quantity}"
                                                                                required>
                                                                            <button class="btn-icon-edit" name="action"
                                                                                value="quantity" title="Update quantity"
                                                                                aria-label="Update quantity">
                                                                                <i class="bi bi-check-lg"></i>
                                                                            </button>
                                                                        </c:if>
                                                                        <button class="btn-icon-delete" name="action"
                                                                            value="remove" title="Remove"
                                                                            aria-label="Remove" formnovalidate>
                                                                            <i class="bi bi-trash"></i>
                                                                        </button>
                                                                    </form>
                                                                    <span class="trx-amount text-end"
                                                                        style="min-width: 110px">Rp
                                                                        <fmt:formatNumber value="${row.subtotal}"
                                                                            maxFractionDigits="2" />
                                                                    </span>
                                                                </div>
                                                            </c:forEach>
                                                        </section>
                                                    </div>
                                                    <div class="col-12 col-lg-4">
                                                        <aside class="dash-card summary-green h-auto">
                                                            <h6>Total</h6>
                                                            <p class="amount mb-3">Rp
                                                                <fmt:formatNumber value="${cart.total}"
                                                                    maxFractionDigits="2" />
                                                            </p>
                                                            <c:if
                                                                test="${canCheckout and not empty shippingProfile.address}">
                                                                <c:choose>
                                                                    <c:when test="${empty shopWallets}">
                                                                        <p class="last-month">
                                                                            <a
                                                                                href="${pageContext.request.contextPath}/wallet">Add
                                                                                a wallet</a> to check out.
                                                                        </p>
                                                                    </c:when>
                                                                    <c:otherwise>
                                                                        <form action="${shopUrl}" method="post">
                                                                            <input type="hidden" name="token"
                                                                                value="${fn:escapeXml(token)}">
                                                                            <input type="hidden" name="action"
                                                                                value="checkout">
                                                                            <input type="hidden" name="review"
                                                                                value="${fn:escapeXml(review)}">
                                                                            <label for="checkoutWallet"
                                                                                class="trx-label">FinTrack
                                                                                wallet</label>
                                                                            <c:set var="canPay" value="${false}" />
                                                                            <select id="checkoutWallet" name="accountId"
                                                                                class="trx-input"
                                                                                aria-describedby="walletHint" required>
                                                                                <option value="" selected disabled>
                                                                                    Choose a wallet</option>
                                                                                <c:forEach var="wallet"
                                                                                    items="${shopWallets}">
                                                                                    <c:set var="enough"
                                                                                        value="${wallet.balance ge cart.total}" />
                                                                                    <c:if test="${enough}">
                                                                                        <c:set var="canPay"
                                                                                            value="${true}" />
                                                                                    </c:if>
                                                                                    <option value="${wallet.accountId}"
                                                                                        ${enough ? '' : 'disabled' }>
                                                                                        <c:out
                                                                                            value="${wallet.accountName}" />
                                                                                        · Rp
                                                                                        <fmt:formatNumber
                                                                                            value="${wallet.balance}"
                                                                                            maxFractionDigits="2" />
                                                                                        ${enough ? '' : ' (insufficient
                                                                                        balance)'}
                                                                                    </option>
                                                                                </c:forEach>
                                                                            </select>
                                                                            <c:choose>
                                                                                <c:when test="${canPay}">
                                                                                    <p id="walletHint"
                                                                                        class="form-text mb-3">
                                                                                        Choose the wallet for your
                                                                                        FinTrack records. Use test
                                                                                        payments only.
                                                                                        After verification, FinTrack
                                                                                        will deduct this total and
                                                                                        record one
                                                                                        <strong>Shopping</strong>
                                                                                        expense.
                                                                                    </p>
                                                                                    <button type="submit"
                                                                                        class="btn-trx-submit w-100 justify-content-center">Continue
                                                                                        to Midtrans</button>
                                                                                </c:when>
                                                                                <c:otherwise>
                                                                                    <p id="walletHint"
                                                                                        class="form-text text-danger">
                                                                                        No wallet has enough funds.
                                                                                        <a
                                                                                            href="${pageContext.request.contextPath}/wallet">Manage
                                                                                            wallets</a>
                                                                                    </p>
                                                                                </c:otherwise>
                                                                            </c:choose>
                                                                        </form>
                                                                    </c:otherwise>
                                                                </c:choose>
                                                            </c:if>
                                                        </aside>
                                                    </div>
                                                </div>
                                            </c:if>
                                        </c:when>

                                        <%-- PURCHASE HISTORY --%>
                                            <c:when test="${panel eq 'history'}">
                                                <c:if test="${empty orderHistory}">
                                                    <section class="trx-table-card" lang="id">
                                                        <div class="trx-empty d-flex">
                                                            <i class="bi bi-clock-history" aria-hidden="true"></i>
                                                            <p>Belum ada pesanan.</p>
                                                        </div>
                                                    </section>
                                                </c:if>
                                                <c:forEach var="order" items="${orderHistory}">
                                                    <c:set var="hasShipment"
                                                        value="${(order.paymentState eq 'PAID' or empty order.paymentState) and not empty order.sale and (order.sale.shipped or order.sale.completed)}" />
                                                    <section class="trx-table-card mb-3" lang="id">
                                                        <div class="trx-filter-bar">
                                                            <div class="text-break">
                                                                <h3 class="trx-filter-bar-title mb-0">
                                                                    Pesanan<c:if test="${not empty order.sale}">
                                                                        #${order.sale.saleId}</c:if>
                                                                </h3>
                                                                <c:if test="${not empty order.orderId}">
                                                                    <small class="text-secondary">
                                                                        <c:out value="${order.orderId}" />
                                                                    </small>
                                                                </c:if>
                                                            </div>
                                                            <span class="small text-secondary">
                                                                <c:out
                                                                    value="${fn:replace(order.createdAt, 'T', ' ')}" />
                                                            </span>
                                                        </div>

                                                        <div
                                                            class="d-flex align-items-center flex-wrap gap-3 px-4 py-3 bg-light">
                                                            <div>
                                                                <div class="small text-secondary mb-1">Pembayaran</div>
                                                                <c:choose>
                                                                    <c:when test="${order.pending}">
                                                                        <span
                                                                            class="badge rounded-pill px-3 py-2 bg-warning-subtle text-warning-emphasis">Menunggu
                                                                            pembayaran</span>
                                                                    </c:when>
                                                                    <c:when test="${order.paymentState eq 'CREATING'}">
                                                                        <span
                                                                            class="badge rounded-pill px-3 py-2 bg-info-subtle text-info-emphasis">Sedang
                                                                            disiapkan</span>
                                                                    </c:when>
                                                                    <c:when test="${order.paymentState eq 'VERIFIED'}">
                                                                        <span
                                                                            class="badge rounded-pill px-3 py-2 bg-info-subtle text-info-emphasis">Terverifikasi</span>
                                                                    </c:when>
                                                                    <c:when test="${order.paymentState eq 'PAID'}">
                                                                        <span
                                                                            class="badge rounded-pill px-3 py-2 bg-success-subtle text-success-emphasis">Lunas</span>
                                                                    </c:when>
                                                                    <c:when test="${order.paymentState eq 'CLOSED'}">
                                                                        <span
                                                                            class="badge rounded-pill px-3 py-2 bg-secondary-subtle text-secondary-emphasis">Ditutup</span>
                                                                    </c:when>
                                                                    <c:otherwise><span class="small">Tidak
                                                                            tersedia</span></c:otherwise>
                                                                </c:choose>
                                                            </div>
                                                            <div>
                                                                <div class="small text-secondary mb-1">Pengiriman</div>
                                                                <c:choose>
                                                                    <c:when test="${hasShipment}">
                                                                        <span
                                                                            class="badge rounded-pill px-3 py-2 ${order.sale.shipped ? 'bg-primary-subtle text-primary-emphasis' : 'bg-success-subtle text-success-emphasis'}">
                                                                            <i class="bi ${order.sale.shipped ? 'bi-truck' : 'bi-check-circle'} me-1"
                                                                                aria-hidden="true"></i>
                                                                            ${order.sale.shipped ? 'Dikirim' :
                                                                            'Selesai'}
                                                                        </span>
                                                                    </c:when>
                                                                    <c:when
                                                                        test="${order.pending or order.paymentState eq 'CREATING' or order.paymentState eq 'VERIFIED'}">
                                                                        <span class="small">Belum dikirim</span>
                                                                    </c:when>
                                                                    <c:when test="${order.paymentState eq 'CLOSED'}">
                                                                        <span class="small">Tidak dikirim</span>
                                                                    </c:when>
                                                                    <c:otherwise><span class="small">Data pengiriman
                                                                            tidak tersedia</span></c:otherwise>
                                                                </c:choose>
                                                            </div>
                                                            <c:if test="${hasShipment}">
                                                                <div class="small ms-md-auto">
                                                                    <div class="text-secondary mb-1">Resi simulasi</div>
                                                                    <strong class="text-nowrap">
                                                                        <c:out value="${order.trackingNumber}" />
                                                                    </strong>
                                                                </div>
                                                            </c:if>
                                                        </div>

                                                        <%-- Utamakan rincian saat checkout. Gunakan detail penjualan
                                                            untuk data lama. --%>
                                                            <c:set var="historyLines" value="${order.lines}" />
                                                            <c:set var="fromCheckout"
                                                                value="${not empty historyLines}" />
                                                            <c:if test="${not fromCheckout and not empty order.sale}">
                                                                <c:set var="historyLines"
                                                                    value="${order.sale.details}" />
                                                            </c:if>
                                                            <div class="table-responsive px-3">
                                                                <table class="trx-table mt-3">
                                                                    <thead>
                                                                        <tr>
                                                                            <th scope="col">Produk</th>
                                                                            <th scope="col"
                                                                                class="d-none d-md-table-cell">Jumlah
                                                                            </th>
                                                                            <th scope="col"
                                                                                class="d-none d-md-table-cell">Harga
                                                                                satuan</th>
                                                                            <th scope="col" class="text-end">Subtotal
                                                                            </th>
                                                                        </tr>
                                                                    </thead>
                                                                    <tbody>
                                                                        <c:forEach var="line" items="${historyLines}">
                                                                            <c:set var="unitPrice"
                                                                                value="${fromCheckout ? line.price : line.salePrice}" />
                                                                            <tr>
                                                                                <td class="text-break">
                                                                                    <c:out
                                                                                        value="${fromCheckout ? line.name : line.product.productName}" />
                                                                                    <div
                                                                                        class="d-md-none text-secondary">
                                                                                        ${line.quantity} × Rp
                                                                                        <fmt:formatNumber
                                                                                            value="${unitPrice}"
                                                                                            maxFractionDigits="2" />
                                                                                    </div>
                                                                                </td>
                                                                                <td class="d-none d-md-table-cell">
                                                                                    ${line.quantity}</td>
                                                                                <td class="d-none d-md-table-cell">Rp
                                                                                    <fmt:formatNumber
                                                                                        value="${unitPrice}"
                                                                                        maxFractionDigits="2" />
                                                                                </td>
                                                                                <td class="text-end">Rp
                                                                                    <fmt:formatNumber
                                                                                        value="${line.subtotal}"
                                                                                        maxFractionDigits="2" />
                                                                                </td>
                                                                            </tr>
                                                                        </c:forEach>
                                                                        <c:if test="${empty historyLines}">
                                                                            <tr>
                                                                                <td colspan="4" class="text-secondary">
                                                                                    Detail produk tidak tersedia.</td>
                                                                            </tr>
                                                                        </c:if>
                                                                    </tbody>
                                                                </table>
                                                            </div>
                                                            <div
                                                                class="d-flex justify-content-between align-items-center flex-wrap gap-2 px-4 py-3 border-top">
                                                                <span class="trx-amount">Total Rp
                                                                    <fmt:formatNumber value="${order.total}"
                                                                        maxFractionDigits="2" />
                                                                </span>
                                                                <c:if test="${hasShipment and order.sale.shipped}">
                                                                    <form method="post"
                                                                        action="${fn:escapeXml(shopUrl)}"
                                                                        onsubmit="return window.confirm('Pesanan #${order.sale.saleId} sudah diterima? Status akan berubah menjadi Selesai.');">
                                                                        <input type="hidden" name="token"
                                                                            value="${fn:escapeXml(token)}">
                                                                        <input type="hidden" name="action"
                                                                            value="confirmReceipt">
                                                                        <input type="hidden" name="saleId"
                                                                            value="${order.sale.saleId}">
                                                                        <button type="submit" class="btn-trx-submit"
                                                                            aria-label="Pesanan Diterima untuk pesanan nomor ${order.sale.saleId}">
                                                                            Pesanan Diterima
                                                                        </button>
                                                                    </form>
                                                                </c:if>
                                                            </div>

                                                            <c:if
                                                                test="${not empty order.orderId and (order.pending or order.paymentState eq 'CREATING' or order.paymentState eq 'VERIFIED')}">
                                                                <div class="px-4 py-3 border-top">
                                                                    <c:choose>
                                                                        <c:when test="${order.pending}">
                                                                            <p class="small text-secondary mb-2">Sudah
                                                                                membayar di Sandbox? Klik Cek pembayaran
                                                                                agar pesanan tercatat.</p>
                                                                        </c:when>
                                                                        <c:when
                                                                            test="${order.paymentState eq 'VERIFIED'}">
                                                                            <p class="small text-secondary mb-2">
                                                                                Pembayaran sudah terverifikasi, tetapi
                                                                                pesanan belum tercatat. Jangan bayar
                                                                                lagi.</p>
                                                                        </c:when>
                                                                        <c:otherwise>
                                                                            <p class="small text-secondary mb-2">Tunggu
                                                                                sebentar, lalu cek kembali status
                                                                                pembayaran.</p>
                                                                        </c:otherwise>
                                                                    </c:choose>
                                                                    <div
                                                                        class="d-flex align-items-center flex-wrap gap-2">
                                                                        <c:if test="${order.pending}">
                                                                            <button type="submit" form="openCart"
                                                                                class="btn-trx-submit">Lanjutkan
                                                                                pembayaran</button>
                                                                        </c:if>
                                                                        <form method="post"
                                                                            action="${fn:escapeXml(shopUrl)}">
                                                                            <input type="hidden" name="token"
                                                                                value="${fn:escapeXml(token)}">
                                                                            <input type="hidden" name="panel"
                                                                                value="history">
                                                                            <input type="hidden" name="action"
                                                                                value="checkPayment">
                                                                            <input type="hidden" name="orderId"
                                                                                value="${fn:escapeXml(order.orderId)}">
                                                                            <button type="submit"
                                                                                class="btn-trx-cancel">
                                                                                ${order.paymentState eq 'VERIFIED' ?
                                                                                'Coba pencatatan ulang' : 'Cek
                                                                                pembayaran'}
                                                                            </button>
                                                                        </form>
                                                                        <c:if test="${order.pending}">
                                                                            <form method="post"
                                                                                action="${fn:escapeXml(shopUrl)}"
                                                                                class="ms-md-auto"
                                                                                onsubmit="return window.confirm('Batalkan pembayaran Sandbox untuk pesanan ini?');">
                                                                                <input type="hidden" name="token"
                                                                                    value="${fn:escapeXml(token)}">
                                                                                <input type="hidden" name="panel"
                                                                                    value="history">
                                                                                <input type="hidden" name="action"
                                                                                    value="cancelPayment">
                                                                                <input type="hidden" name="orderId"
                                                                                    value="${fn:escapeXml(order.orderId)}">
                                                                                <button type="submit"
                                                                                    class="btn-trx-delete-confirm">Batalkan</button>
                                                                            </form>
                                                                        </c:if>
                                                                    </div>
                                                                </div>
                                                            </c:if>
                                                    </section>
                                                </c:forEach>
                                            </c:when>

                                            <c:otherwise>
                                                <!-- SEARCH + FILTER -->
                                                <div class="trx-table-card mb-4">
                                                    <div class="trx-filter-bar border-0">
                                                        <div class="trx-search-wrap">
                                                            <i class="bi bi-search trx-search-icon"></i>
                                                            <input type="text"
                                                                class="trx-search-input shop-search-input"
                                                                id="shopSearch" aria-label="Search e-money card or bank"
                                                                placeholder="Search e-money card or bank...">
                                                        </div>
                                                        <div class="trx-filter-tabs flex-wrap" id="bankFilter">
                                                            <button class="trx-filter-tab active"
                                                                data-bank="all">All</button>
                                                            <button class="trx-filter-tab" data-bank="mandiri">Bank
                                                                Mandiri</button>
                                                            <button class="trx-filter-tab" data-bank="bni">BNI</button>
                                                            <button class="trx-filter-tab" data-bank="bri">BRI</button>
                                                            <button class="trx-filter-tab" data-bank="bca">BCA</button>
                                                            <button class="trx-filter-tab" data-bank="other">Other
                                                                Banks</button>
                                                        </div>
                                                    </div>
                                                </div>

                                                <!-- PRODUCT GRID -->
                                                <div class="row g-4" id="productGrid"
                                                    data-favorites-only="${onlyFavorites}">
                                                    <%-- Use the reference bank order with actual products, IDs and
                                                        prices. --%>
                                                        <c:forTokens var="groupKey" items="mandiri,bni,bri,bca,other"
                                                            delims=",">
                                                            <c:forEach var="p" items="${products}" varStatus="row">
                                                                <c:set var="issuer"
                                                                    value="${fn:replace(fn:toLowerCase(fn:trim(p.bank.bankName)), 'bank ', '')}" />
                                                                <c:set var="issuerPrefix" value="${issuer} " />
                                                                <c:set var="key"
                                                                    value="${(issuer eq 'mandiri' or issuer eq 'bni' or issuer eq 'bri' or issuer eq 'bca') ? issuer : 'other'}" />
                                                                <c:if test="${key eq groupKey}">
                                                                    <c:set var="fav"
                                                                        value="${favoriteIds[p.productId] eq true}" />
                                                                    <c:set var="cardName" value="${p.productName}" />
                                                                    <c:set var="cardBank" value="${p.bank.bankName}" />
                                                                    <c:set var="label" value="${p.productName}" />
                                                                    <c:set var="nameLower"
                                                                        value="${fn:toLowerCase(fn:trim(p.productName))}" />
                                                                    <c:choose>
                                                                        <c:when
                                                                            test="${key eq 'mandiri' and (nameLower eq 'e-money mandiri' or nameLower eq 'mandiri e-money' or nameLower eq 'e-money')}">
                                                                            <c:set var="cardName" value="e-money" />
                                                                            <c:set var="cardBank" value="mandiri" />
                                                                            <c:set var="label"
                                                                                value="e-money Mandiri Livin'" />
                                                                        </c:when>
                                                                        <c:when
                                                                            test="${key eq 'bni' or key eq 'bri' or key eq 'bca' or issuer eq 'btn'}">
                                                                            <c:set var="cardBank"
                                                                                value="${fn:toUpperCase(issuer)}" />
                                                                            <c:choose>
                                                                                <c:when
                                                                                    test="${fn:startsWith(nameLower, issuerPrefix)}">
                                                                                    <c:set var="cardName"
                                                                                        value="${fn:substringAfter(p.productName, ' ')}" />
                                                                                </c:when>
                                                                                <c:otherwise>
                                                                                    <c:set var="label"
                                                                                        value="${cardBank} ${p.productName}" />
                                                                                </c:otherwise>
                                                                            </c:choose>
                                                                        </c:when>
                                                                    </c:choose>
                                                                    <c:url var="detailUrl" value="/shop/detail">
                                                                        <c:param name="id" value="${p.productId}" />
                                                                    </c:url>

                                                                    <div class="col-12 col-sm-6 col-lg-4 col-xl-3 product-col"
                                                                        data-bank="${key}" data-favorite="${fav}"
                                                                        data-name="${fn:escapeXml(fn:toLowerCase(label))} ${fn:escapeXml(nameLower)}"
                                                                        data-bank-name="${fn:escapeXml(fn:toLowerCase(p.bank.bankName))}">
                                                                        <form id="item-${row.index}"
                                                                            class="shop-item-form" action="${shopUrl}"
                                                                            method="post" hidden>
                                                                            <input type="hidden" name="token"
                                                                                value="${fn:escapeXml(token)}">
                                                                            <input type="hidden" name="id"
                                                                                value="${fn:escapeXml(p.productId)}">
                                                                            <input type="hidden" name="qty" value="1">
                                                                        </form>
                                                                        <div class="card fintrack-card shop-card"
                                                                            data-id="${fn:escapeXml(p.productId)}">
                                                                            <div class="shop-card-image shop-bg-${key}">
                                                                                <button
                                                                                    class="shop-fav-btn${fav ? ' active' : ''}"
                                                                                    type="submit"
                                                                                    form="item-${row.index}"
                                                                                    name="action"
                                                                                    value="${fav ? 'unfavorite' : 'favorite'}"
                                                                                    aria-label="Favorite"
                                                                                    aria-pressed="${fav}">
                                                                                    <i
                                                                                        class="bi ${fav ? 'bi-heart-fill' : 'bi-heart'}"></i>
                                                                                </button>
                                                                                <img class="shop-photo"
                                                                                    src="${pageContext.request.contextPath}/images/products/${fn:escapeXml(p.productId)}.png"
                                                                                    alt="Card ${fn:escapeXml(p.productName)}"
                                                                                    onload="this.classList.add('is-ready')">
                                                                                <div class="shop-emoney-card">
                                                                                    <i
                                                                                        class="bi bi-cpu shop-emoney-chip"></i>
                                                                                    <span class="shop-emoney-brand">
                                                                                        <c:out value="${cardName}" />
                                                                                    </span>
                                                                                    <span class="shop-emoney-bank">
                                                                                        <c:out value="${cardBank}" />
                                                                                    </span>
                                                                                </div>
                                                                            </div>
                                                                            <div
                                                                                class="shop-card-body d-flex flex-column flex-grow-1">
                                                                                <h6 class="shop-product-name">
                                                                                    <c:out value="${label}" />
                                                                                </h6>
                                                                                <p class="shop-product-bank">
                                                                                    <c:out value="${p.bank.bankName}" />
                                                                                </p>
                                                                                <p class="shop-product-price">Rp
                                                                                    <fmt:formatNumber
                                                                                        value="${p.unitPrice}"
                                                                                        type="number"
                                                                                        maxFractionDigits="2" />
                                                                                </p>
                                                                                <div class="shop-actions mt-auto">
                                                                                    <a href="${fn:escapeXml(detailUrl)}"
                                                                                        class="btn-trx-submit shop-buy-btn text-decoration-none">Buy
                                                                                        Now</a>
                                                                                    <button type="submit"
                                                                                        form="item-${row.index}"
                                                                                        name="action" value="add"
                                                                                        class="shop-cart-add"
                                                                                        title="${p.stock gt 0 ? 'Add to cart' : 'Out of stock'}"
                                                                                        aria-label="Add to cart"
                                                                                        ${p.stock le 0 ? 'disabled' : ''
                                                                                        }>
                                                                                        <i class="bi bi-cart-plus"></i>
                                                                                    </button>
                                                                                </div>
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                </c:if>
                                                            </c:forEach>
                                                        </c:forTokens>
                                                </div>

                                                <!-- EMPTY STATE -->
                                                <div class="trx-table-card mt-4" id="shopEmpty"
                                                    style="display:${empty products ? 'block' : 'none'};">
                                                    <div class="trx-empty d-flex">
                                                        <i class="bi bi-inbox"></i>
                                                        <p>No e-money cards found</p>
                                                    </div>
                                                </div>
                                            </c:otherwise>
                        </c:choose>
                    </div>

                    <!-- TOAST -->
                    <div class="toast-container position-fixed bottom-0 end-0 p-3" style="z-index: 9999;">
                        <div id="shopToast" class="toast align-items-center text-bg-success border-0" role="alert">
                            <div class="d-flex">
                                <div class="toast-body">
                                    <i class="bi bi-check-circle-fill me-2"></i>
                                    <span id="shopToastText">Added to cart.</span>
                                </div>
                                <button type="button" class="btn-close btn-close-white me-2 m-auto"
                                    data-bs-dismiss="toast" aria-label="Close"></button>
                            </div>
                        </div>
                    </div>

                    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

                    <script>
                        // Localhost tidak menerima webhook. Periksa dari server saat tab Cart aktif.
                        (() => {
                            'use strict';
                            const form = document.getElementById('checkMidtrans');
                            if (!form) return;
                            const cancel = document.getElementById('cancelMidtrans');
                            let stop = false;
                            if (cancel) cancel.addEventListener('submit', event => {
                                if (!window.confirm('Cancel this Sandbox payment?')) event.preventDefault();
                                else stop = true;
                            });
                            form.addEventListener('submit', () => { stop = true; });
                            if (form.dataset.auto !== 'true' || !window.fetch) return;
                            const hint = document.getElementById('paymentHint');
                            let checking = false, tries = 0, last = 0;
                            hint.textContent = 'Automatic status check is on while this tab is active.';
                            async function verify() {
                                if (document.hidden || checking || stop || Date.now() - last < 3000) return;
                                checking = true;
                                last = Date.now();
                                tries++;
                                try {
                                    const data = new URLSearchParams(new FormData(form));
                                    data.set('auto', '1');
                                    const res = await fetch(form.getAttribute('action'), {
                                        method: 'POST', credentials: 'same-origin', cache: 'no-store', body: data
                                    });
                                    if (stop) return;
                                    const result = res.headers.get('X-Shop-Result');
                                    if (res.redirected || res.status !== 204) throw new Error();
                                    if (result === 'history' || result === 'cart') {
                                        stop = true;
                                        window.location.replace(form.getAttribute('action') + '?panel=' + result);
                                        return;
                                    }
                                    if (tries >= 60) {
                                        stop = true;
                                        hint.textContent = 'Use Check payment to refresh the payment status.';
                                    }
                                } catch (e) {
                                    stop = true;
                                    hint.textContent = 'Automatic check paused. Click Check payment before attempting any further payment.';
                                } finally {
                                    checking = false;
                                }
                            }
                            document.addEventListener('visibilitychange', verify);
                            const timer = window.setInterval(() => {
                                if (stop) window.clearInterval(timer);
                                else verify();
                            }, 15000);
                            window.setTimeout(verify, 2500);
                        })();

                        (() => {
                            'use strict';

                            const grid = document.getElementById('productGrid');
                            if (!grid) return;

                            const cartBadge = document.getElementById('cartBadge');
                            const searchInput = document.getElementById('shopSearch');
                            const stockCards = Array.from(grid.querySelectorAll('.product-col'));
                            const tabs = document.querySelectorAll('#bankFilter .trx-filter-tab');
                            const toastEl = document.getElementById('shopToast');
                            const favoritesOnly = grid.dataset.favoritesOnly === 'true';
                            let currentBank = 'all';
                            let saving = false;

                            function showToast(message, failed) {
                                document.getElementById('shopToastText').textContent = message;
                                toastEl.classList.toggle('text-bg-success', !failed);
                                toastEl.classList.toggle('text-bg-danger', Boolean(failed));
                                toastEl.querySelector('.toast-body i').className = failed
                                    ? 'bi bi-exclamation-circle-fill me-2' : 'bi bi-check-circle-fill me-2';
                                if (window.bootstrap && window.bootstrap.Toast) {
                                    bootstrap.Toast.getOrCreateInstance(toastEl, { delay: 2000 }).show();
                                } else {
                                    toastEl.classList.add('show');
                                    setTimeout(() => toastEl.classList.remove('show'), 2500);
                                }
                            }

                            function applyShopFilters() {
                                const query = searchInput.value.trim().toLowerCase();
                                let visible = 0;
                                stockCards.forEach(col => {
                                    const matchBank = currentBank === 'all' || col.dataset.bank === currentBank;
                                    const matchSearch = col.dataset.name.includes(query) || col.dataset.bankName.includes(query);
                                    const show = matchBank && matchSearch && (!favoritesOnly || col.dataset.favorite === 'true');
                                    col.style.display = show ? '' : 'none';
                                    if (show) visible++;
                                });
                                document.getElementById('shopEmpty').style.display = visible === 0 ? 'block' : 'none';
                            }

                            searchInput.addEventListener('input', applyShopFilters);
                            tabs.forEach(tab => {
                                tab.addEventListener('click', () => {
                                    tabs.forEach(item => item.classList.toggle('active', item === tab));
                                    currentBank = tab.dataset.bank;
                                    applyShopFilters();
                                });
                            });
                            applyShopFilters();

                            /* Use the existing servlet's POST/redirect/GET response as the source of truth. */
                            grid.addEventListener('submit', async event => {
                                const form = event.target;
                                const button = event.submitter;
                                if (!button || !form.matches('.shop-item-form') || !window.fetch) return;
                                event.preventDefault();
                                if (saving) return;

                                const action = button.value;
                                const col = form.closest('.product-col');
                                const body = new URLSearchParams(new FormData(form));
                                body.set('action', action);
                                saving = true;
                                button.setAttribute('aria-busy', 'true');

                                try {
                                    const response = await fetch(form.getAttribute('action'), {
                                        method: 'POST',
                                        credentials: 'same-origin',
                                        cache: 'no-store',
                                        body: body
                                    });

                                    if (response.status === 403 || (response.redirected && new URL(response.url).pathname.endsWith('/login.jsp'))) {
                                        window.location.reload();
                                        return;
                                    }
                                    if (!response.ok) throw new Error('Request failed');

                                    const nextPage = new DOMParser().parseFromString(await response.text(), 'text/html');
                                    const nextBadge = nextPage.getElementById('cartBadge');
                                    const message = nextPage.getElementById('shopMessage');
                                    if (!nextBadge || !message) throw new Error('Missing shop response');

                                    const count = nextBadge.textContent.trim();
                                    cartBadge.textContent = count;
                                    cartBadge.style.display = Number(count) > 0 ? 'flex' : 'none';

                                    if (message.dataset.failed === 'true') {
                                        showToast(message.textContent.trim(), true);
                                        return;
                                    }
                                    if (action === 'add') {
                                        showToast(col.querySelector('.shop-product-name').textContent.trim() + ' added to cart.');
                                    } else {
                                        const newCard = Array.from(nextPage.querySelectorAll('.shop-card[data-id]'))
                                            .find(card => card.dataset.id === body.get('id'));
                                        if (!newCard) throw new Error('Product missing');
                                        const favorite = newCard.querySelector('.shop-fav-btn').getAttribute('aria-pressed') === 'true';
                                        col.dataset.favorite = String(favorite);
                                        button.value = favorite ? 'unfavorite' : 'favorite';
                                        button.classList.toggle('active', favorite);
                                        button.setAttribute('aria-pressed', String(favorite));
                                        button.querySelector('i').className = favorite ? 'bi bi-heart-fill' : 'bi bi-heart';
                                        applyShopFilters();
                                    }
                                } catch (error) {
                                    showToast('Unable to confirm this change. Refresh the page before trying again.', true);
                                } finally {
                                    button.removeAttribute('aria-busy');
                                    saving = false;
                                }
                            });

                            window.addEventListener('pageshow', event => {
                                if (event.persisted) window.location.reload();
                            });
                        })();
                    </script>

                </body>

                </html>