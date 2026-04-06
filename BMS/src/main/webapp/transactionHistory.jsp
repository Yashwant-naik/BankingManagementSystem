 <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, DTO.Transaction" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>MyBank - Transaction History</title>

    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Arial, sans-serif;
            background: linear-gradient(135deg, #e6f0ff, #f9fbfd);
            min-height: 100vh;
        }

        /* Transaction History Section */
        .history {
            margin-top: 140px; /* space for navbar.jsp */
            max-width: 950px;
            margin-left: auto;
            margin-right: auto;
            background: rgba(255, 255, 255, 0.95);
            padding: 40px;
            border-radius: 16px;
            box-shadow: 0 12px 30px rgba(0,0,0,0.15);
        }

        .history h2 {
            text-align: center;
            color: #00264d;
            margin-bottom: 30px;
            font-size: 28px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th, td {
            padding: 14px;
            text-align: center;
            border-bottom: 1px solid #ddd;
            font-size: 15px;
        }

        th {
            background-color: #00264d;
            color: #ffffff;
            font-weight: bold;
        }

        tr:hover {
            background-color: #f5f9ff;
        }

        .credit {
            color: #1e7e34;
            font-weight: bold;
        }

        .debit {
            color: #c82333;
            font-weight: bold;
        }

        .no-data {
            text-align: center;
            font-weight: bold;
            color: #555;
            padding: 20px;
        }
    </style>
</head>
<body>

    <!-- Include Common Navbar -->
    <%@ include file="navbar.jsp" %>

    <!-- Transaction History -->
    <div class="history">
        <h2>Transaction History</h2>

        <table>
            <tr>
                <th>Date</th>
                <th>Transaction ID</th>
                <th>Amount</th>
                <th>Type</th>
                <th>Status</th>
            </tr>

            <%
                List<Transaction> transactions =
                        (List<Transaction>) session.getAttribute("transactions");

                if (transactions != null && !transactions.isEmpty()) {
                    for (Transaction t : transactions) {
            %>
            <tr>
                <td><%= t.getDate() %></td>
                <td><%= t.getTransactionId() %></td>
                <td class="<%= t.getType().equalsIgnoreCase("Credited") ? "credit" : "debit" %>">
                    ₹ <%= t.getAmount() %>
                </td>
                <td class="<%= t.getType().equalsIgnoreCase("Credited") ? "credit" : "debit" %>">
                    <%= t.getType() %>
                </td>
                <td><%= t.getStatus() %></td>
            </tr>
            <%
                    }
                } else {
            %>
            <tr>
                <td colspan="5" class="no-data">No transactions found.</td>
            </tr>
            <%
                }
            %>
        </table>
    </div>

</body>
</html>
 