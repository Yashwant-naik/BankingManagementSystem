 <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>MyBank - Withdraw</title>

    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Arial, sans-serif;
            background: linear-gradient(135deg, #e6f0ff, #f9fbfd);
            min-height: 100vh;
        }

        /* Withdraw Form Section */
        .withdraw {
            margin-top: 140px; /* space for navbar.jsp */
            max-width: 600px;
            margin-left: auto;
            margin-right: auto;
            background: #ffffff;
            padding: 40px;
            border-radius: 16px;
            box-shadow: 0 12px 30px rgba(0,0,0,0.15);
        }

        .withdraw h2 {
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
            background-color: #b30000; /* withdraw action */
            color: #ffffff;
            font-weight: bold;
            border: none;
            border-radius: 30px;
            cursor: pointer;
            font-size: 15px;
            transition: background 0.3s ease;
        }

        .btn-submit:hover {
            background-color: #800000;
        }
    </style>
</head>
<body>

    <!-- Common Navbar -->
    <%@ include file="navbar.jsp" %>

    <!-- Withdraw Form -->
    <div class="withdraw">
        <h2>Withdraw Money</h2>

        <form action="WithdrawServlet" method="post">
            <div class="form-group">
                <label>Customer Name</label>
                <input type="text" name="name" value="${name}" readonly>
            </div>

            <div class="form-group">
                <label>Email</label>
                <input type="text" name="email" placeholder="Enter your Email ID" required>
            </div>

            <div class="form-group">
                <label>Amount</label>
                <input type="number" name="amount" placeholder="Enter withdraw amount" required>
            </div>

            <button type="submit" class="btn-submit">Submit Withdraw</button>
        </form>
    </div>

</body>
</html>
 