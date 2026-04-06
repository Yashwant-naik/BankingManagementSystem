 <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>MyBank - Deposit</title>

    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Arial, sans-serif;
            background: linear-gradient(135deg, #e6f0ff, #f9fbfd);
            min-height: 100vh;
        }

        /* Deposit Form Section */
        .deposit {
            margin-top: 140px; /* space for navbar.jsp */
            max-width: 600px;
            margin-left: auto;
            margin-right: auto;
            background: rgba(255, 255, 255, 0.95);
            padding: 40px;
            border-radius: 16px;
            box-shadow: 0 12px 30px rgba(0,0,0,0.15);
        }

        .deposit h2 {
            text-align: center;
            color: #00264d;
            margin-bottom: 30px;
            font-size: 28px;
        }

        .form-group {
            margin-bottom: 22px;
        }

        label {
            display: block;
            font-weight: 600;
            color: #003366;
            margin-bottom: 8px;
        }

        input {
            width: 100%;
            padding: 14px;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 16px;
            background-color: #f9f9f9;
        }

        input:focus {
            border-color: #0059b3;
            outline: none;
            background-color: #ffffff;
        }

        input[readonly] {
            background-color: #eef5ff;
            border: 1px solid #0059b3;
            font-weight: bold;
            color: #00264d;
        }

        .btn-submit {
            width: 100%;
            padding: 15px;
            background-color: #0059b3;
            color: #ffffff;
            font-weight: bold;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 16px;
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

    <!-- Deposit Form -->
    <div class="deposit">
        <h2>Deposit Money</h2>

        <form action="DepositServlet" method="post">

            <div class="form-group">
                <label>Customer Name</label>
                <input type="text" name="name" value="${name}" readonly>
            </div>

            <div class="form-group">
                <label for="email">Enter Email</label>
                <input type="text" id="email" name="email" placeholder="Enter your Email Id" required>
            </div>

            <div class="form-group">
                <label for="amount">Amount</label>
                <input type="number" id="amount" name="amount" placeholder="Enter deposit amount" required>
            </div>

            <button type="submit" class="btn-submit">Submit Deposit</button>
        </form>
    </div>

</body>
</html>
 