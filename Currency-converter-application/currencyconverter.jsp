<%--JSP program to create currency converter application (Allows users to select currencies for conversion using option)--%>
<%// program 3 %>
<%@ page import="java.util.*, java.math.BigDecimal, java.math.RoundingMode" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<%
    
    Map<String, BigDecimal> RATES = new LinkedHashMap<>();
    RATES.put("USD - US Dollar", new BigDecimal("1.0000"));
    RATES.put("INR - Indian Rupee", new BigDecimal("84.5000"));
    RATES.put("EUR - Euro", new BigDecimal("0.9200"));
    RATES.put("GBP - British Pound", new BigDecimal("0.7800"));
    RATES.put("JPY - Japanese Yen", new BigDecimal("146.0000"));
    RATES.put("AED - UAE Dirham", new BigDecimal("3.6725"));
    RATES.put("AUD - Australian Dollar", new BigDecimal("1.4800"));
    RATES.put("CAD - Canadian Dollar", new BigDecimal("1.3500"));

    
    String[] keys = RATES.keySet().toArray(new String[0]);
    String from = request.getParameter("from");
    String to = request.getParameter("to");
    String amountStr = request.getParameter("amount");

    BigDecimal result = null;
    String message = null;

    if (request.getMethod().equalsIgnoreCase("POST")) {
        try {
            if (from == null || to == null || amountStr == null ||
                from.isEmpty() || to.isEmpty() || amountStr.trim().isEmpty()) {
                throw new IllegalArgumentException("Please fill all fields.");
            }

            BigDecimal amount = new BigDecimal(amountStr.trim());
            if (amount.compareTo(BigDecimal.ZERO) < 0) {
                throw new IllegalArgumentException("Amount cannot be negative.");
            }

            
            BigDecimal rateFrom = RATES.get(from);
            BigDecimal rateTo = RATES.get(to);

            if (rateFrom == null || rateTo == null) {
                throw new IllegalArgumentException("Invalid currency selection.");
            }

            
            BigDecimal amountInUSD = amount.divide(rateFrom, RoundingMode.HALF_UP);
            result = amountInUSD.multiply(rateTo).setScale(2, RoundingMode.HALF_UP);

        } catch (NumberFormatException nfe) {
            message = "Please enter a valid numeric amount.";
        } catch (IllegalArgumentException iae) {
            message = iae.getMessage();
        } catch (Exception e) {
            message = "Something went wrong: " + e.getMessage();
        }
    }
%>
<!DOCTYPE HTML>
<html>
<head>
    <meta charset="UTF-8">
    <title>Currency Converter (JSP)</title>
    <style>
        body { font-family: Arial, Helvetica, sans-serif; background: #f6f7fb; margin: 0; }
        .wrapper { max-width: 1000px; margin: 40px auto; background: #FFF; border-radius: 12px; box-shadow: 0 10px 25px rgba(0,0,0,0.08); padding: 26px 28px; }
        h1 { margin: 0 0 14px; font-size: 22px; }
        p.note { margin-top: 0; color: #666; font-size: 13px; }
        .row { display: grid; grid-template-columns: 1fr 1fr; gap: 14px; margin-top: 14px; }
        label { font-size: 13px; color: #333; }
        input, select { width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 8px; font-size: 14px; background: #fafafa; box-sizing: border-box; }
        .full { grid-column: 1 / -1; }
        .btn { background: #4caf50; color: white; border: none; padding: 12px 14px; border-radius: 8px; cursor: pointer; font-weight: 600; width: 100%; }
        .btn:hover { opacity: 0.9; }
        .result { margin-top: 18px; padding: 12px; border-radius: 8px; background: #e0f2f1; border: 1px solid #b2dfdb; color: #004d40; font-weight: 600; }
        .error { margin-top: 18px; padding: 12px; border-radius: 8px; background: #ffebee; border: 1px solid #ffcdd2; color: #c62828; }
        .rate-box { margin-top: 20px; font-size: 12px; color: #555; }
        footer { margin-top: 22px; font-size: 12px; color: #666; }
    </style>
</head>
<body>
    <div class="wrapper">
        <h1>Currency Converter</h1>
        <p class="note">Demo rates (relative to USD) are hardcoded for simplicity. Update the map at the top as needed.</p>
        <form method="post" action="currencyconverter.jsp">
            <div class="row">
                <div>
                    <label>From Currency</label>
                    <select name="from" required>
                        <option value="">--Select--</option>
                        <%
                            for (String k : keys) {
                                String selected = (k.equals(from)) ? "selected" : "";
                        %>
                        <option value="<%= k %>" <%= selected %>><%= k %></option>
                        <%
                            }
                        %>
                    </select>
                </div>
                <div>
                    <label>To Currency</label>
                    <select name="to" required>
                        <option value="">--Select--</option>
                        <%
                            for (String k : keys) {
                                String selected = (k.equals(to)) ? "selected" : "";
                        %>
                        <option value="<%= k %>" <%= selected %>><%= k %></option>
                        <%
                            }
                        %>
                    </select>
                </div>
            </div>
            <div class="row">
                <div class="full">
                    <label>Amount</label>
                    <input type="text" name="amount" placeholder="e.g., 1000" value="<%= amountStr != null ? amountStr : "" %>" required>
                </div>
            </div>
            <div class="row">
                <div class="full">
                    <button type="submit" class="btn">Convert</button>
                </div>
            </div>
        </form>
                 
        <% if (message != null) { %>
            <div class="error"><%= message %></div>
        <% } %>
                 
        <% if (result != null) { %>
            <div class="result">
                <%= amountStr %> in <strong><%= from %></strong> = <strong><%= result.toPlainString() %></strong> in <strong><%= to %></strong>
            </div>
        <% } %>
                 
        <div class="rate-box">
            <strong>Note:</strong> Rates used (per 1 USD):
            <ul>
                <% for (Map.Entry<String, BigDecimal> e : RATES.entrySet()) { %>
                    <li><%= e.getKey() %>: <%= e.getValue().toPlainString() %></li>
                <% } %>
            </ul>
        </div>
        <footer>Tip: Add ordered currencies in the RATES map at the top of this file.</footer>
    </div>
</body>
</html>
