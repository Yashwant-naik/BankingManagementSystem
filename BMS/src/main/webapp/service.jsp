 <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>MyBank | Services</title>

    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Arial, sans-serif;
            background-color: #f4f6f9;
            padding-top: 70px; /* for fixed navbar */
        }

        /* Main Services Section */
        .services {
            padding: 40px;
            text-align: center;
        }

        .services h2 {
            color: #00264d;
            font-size: 34px;
            margin-bottom: 15px;
        }

        .services p {
            color: #000000; /* text black */
            font-size: 16px;
            margin-bottom: 40px;
        }

        /* Cards Grid */
        .cards {
            display: grid;
            grid-template-columns: repeat(5, 1fr); /* 5 cards in a row on desktop */
            gap: 30px;
            max-width: 1400px;
            margin: 0 auto 60px auto;
        }

        .card {
            background: #ffffff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 6px 14px rgba(0,0,0,0.1);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            text-align: center;
        }

        .card:hover {
            transform: translateY(-6px);
            box-shadow: 0 10px 20px rgba(0,0,0,0.15);
        }

        .card h3 {
            color: #004080;
            margin-bottom: 12px;
            font-size: 22px;
        }

        .card p {
            color: #000000; /* card text black */
            font-size: 14px;
            margin-bottom: 20px;
        }

        .card a,
        .card button {
            display: inline-block;
            padding: 12px 22px;
            background-color: #0059b3;
            color: #fff;
            font-weight: bold;
            text-decoration: none;
            border-radius: 6px;
            border: none;
            cursor: pointer;
            transition: background 0.3s ease;
        }

        .card a:hover,
        .card button:hover {
            background-color: #003366;
        }

        /* Responsive */
        @media(max-width:1200px){
            .cards {
                grid-template-columns: repeat(3, 1fr); /* 3 cards per row on medium screens */
            }
        }

        @media(max-width:768px){
            .cards {
                grid-template-columns: repeat(2, 1fr); /* 2 cards per row on tablets */
            }
        }

        @media(max-width:480px){
            .cards {
                grid-template-columns: 1fr; /* 1 card per row on mobile */
            }
        }
    </style>
</head>
<body>

    <!-- Include Navbar -->
    <jsp:include page="navbar.jsp" />

    <!-- Services Section -->
    <div class="services">
        <h2>Banking Services</h2>
        <p>Access secure and easy-to-use features to manage your finances.</p>

        <div class="cards">

            <div class="card">
                <h3>Deposit</h3>
                <p>Safely deposit money into your account anytime.</p>
                <a href="deposit.jsp">Deposit Now</a>
            </div>

            <div class="card">
                <h3>Withdraw</h3>
                <p>Withdraw funds quickly and securely.</p>
                <a href="Withdraw.jsp">Withdraw Now</a>
            </div>

            <div class="card">
                <h3>Transaction History</h3>
                <p>View all your past deposits, withdrawals, and transfers.</p>
                <form action="TransactionHistoryServlet" method="post">
                    <button type="submit">View History</button>
                </form>
            </div>

            <div class="card">
                <h3>Balance</h3>
                <p>Check your current account balance instantly.</p>
                <a href="balance.jsp">Check Balance</a>
            </div>

            <div class="card">
                <h3>Fund Transfer</h3>
                <p>Send money securely to other accounts.</p>
                <a href="transfer.jsp">Transfer Funds</a>
            </div>

        </div>
    </div>

</body>
</html>
 