 <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>MyBank - Fund Transfer</title>

    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Arial, sans-serif;
            background: linear-gradient(135deg, #e6f0ff, #f9fbfd);
            min-height: 100vh;
        }

        /* Transfer Form Section */
        .transfer {
            margin-top: 140px; /* space for navbar.jsp */
            max-width: 600px;
            margin-left: auto;
            margin-right: auto;
            background: #ffffff;
            padding: 40px;
            border-radius: 16px;
            box-shadow: 0 12px 30px rgba(0,0,0,0.15);
        }

        .transfer h2 {
            text-align: center;
            color: #00264d;
            margin-bottom: 25px;
            font-size: 26px;
        }

        .form-group {
            margin-bottom: 18px;
        }

        label {
            display: block;
            font-weight: 600;
            color: #000000;
            margin-bottom: 8px;
        }

        input {
            width: 100%;
            padding: 12px;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 15px;
            color: #000000;
        }

        input[readonly] {
            background-color: #eef5ff;
            border: 1px solid #0059b3;
            font-weight: 600;
        }

        input:focus {
            border-color: #0059b3;
            outline: none;
        }

        .btn-submit {
            width: 100%;
            padding: 14px;
            background-color: #0059b3;
            color: #ffffff;
            font-weight: bold;
            border: none;
            border-radius: 30px;
            cursor: pointer;
            font-size: 15px;
            transition: background 0.3s ease;
        }

        .btn-submit:hover {
            background-color: #003366;
        }
    </style>
</head>
<body>

    <!-- Include Common Navbar -->
    <%@ include file="navbar.jsp" %>

    <!-- Fund Transfer Form -->
    <div class="transfer">
        <h2>Fund Transfer</h2>

        <form action="FundTransferServlet" method="post">
            <div class="form-group">
                <label>Sender Name</label>
                <input type="text" name="name" value="${name}" readonly>
            </div>

            <div class="form-group">
                <label>Sender Gmail</label>
                <input type="text" name="email" value="${email}" readonly>
            </div>

            <div class="form-group">
                <label>Receiver Gmail</label>
                <input type="text" name="Rmail" placeholder="Enter receiver's Gmail" required>
            </div>

            <div class="form-group">
                <label>Amount</label>
                <input type="number" name="amount" placeholder="Enter transfer amount" required>
            </div>

            <button type="submit" class="btn-submit">Submit Transfer</button>
        </form>
    </div>

</body>
</html>
 