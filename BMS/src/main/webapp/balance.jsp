 <%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>MyBank | Account Balance</title>

<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">

<style>
body {
    margin: 0;
    font-family: 'Inter', sans-serif;
    background: #f1f5f9;
    min-height: 100vh;
}

/* BALANCE CARD */
.balance-section {
    margin-top: 120px;
    max-width: 520px;
    margin-left: auto;
    margin-right: auto;
    background: #ffffff;
    padding: 35px;
    border-radius: 18px;
    box-shadow: 0 15px 40px rgba(0,0,0,0.12);
}

.balance-section h1 {
    text-align: center;
    font-size: 1.8rem;
    color: #1e40af;
    margin-bottom: 30px;
}

/* FORM */
.form-group {
    margin-bottom: 25px;
}

label {
    display: block;
    font-weight: 600;
    color: #000000;
    margin-bottom: 8px;
}

input[type="text"] {
    width: 100%;
    padding: 14px;
    font-size: 18px;
    border-radius: 10px;
    border: 1px solid #cbd5e1;
    background: #f8fafc;
    color: #000000;
    font-weight: 600;
}

input[readonly] {
    background: #eef2ff;
    border-color: #1e40af;
}

/* BUTTON */
.btn {
    width: 100%;
    padding: 14px;
    border-radius: 30px;
    border: none;
    background: #1e40af;
    color: #ffffff;
    font-size: 15px;
    font-weight: 600;
    cursor: pointer;
    transition: 0.3s;
}

.btn:hover {
    background: #2563eb;
}
</style>
</head>

<body>

<!-- ✅ COMMON NAVBAR -->
<jsp:include page="navbar.jsp" />

<!-- BALANCE CARD -->
<div class="balance-section">
    <h1>Your Account Balance</h1>

    <form action="BalanceServlet" method="post">
        <div class="form-group">
            <label>Available Balance</label>
            <input type="text" value="${balanced}" readonly>
        </div>

        <button type="submit" class="btn">Refresh Balance</button>
    </form>
</div>

</body>
</html>
 