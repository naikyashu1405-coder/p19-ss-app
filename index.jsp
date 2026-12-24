<%@ page import="java.sql.*" %>
<%@ page import="java.time.*" %>

<html>
<head>
    <title>Success Story App</title>
    <link rel="stylesheet" href="mystyle.css" />
</head>
<body>
    <div class="nav">
        <a href="index.jsp">Home</a>
        <a href="view.jsp">View</a>
    </div>

    <h1>Home Page</h1>
    <form method="POST">
        <input type="text" name="name" placeholder="Enter Name" required />
        <br/><br/>
        <input type="text" name="company" placeholder="Enter Company Name" required />
        <br/><br/>
        <input type="number" step="0.01" name="salary" placeholder="Enter Salary" required min="2.0" />
        <br/><br/>
        <input type="submit" name="btn" />
    </form>

    <%
        if (request.getParameter("btn") != null) {
            String name = request.getParameter("name");
            String company = request.getParameter("company");
            double salary = Double.parseDouble(request.getParameter("salary"));
            LocalDateTime dt = LocalDateTime.now();

            try {
                DriverManager.registerDriver(new com.mysql.cj.jdbc.Driver());
                String url = "jdbc:mysql://sql12.freesqldatabase.com:3306/sql12843064";
                Connection con = DriverManager.getConnection(url, "sql12843064", "8BAV9MbUqr");

                String sql = "insert into student(name, company, salary, date_and_time) values (?, ?, ?, ?)";
                PreparedStatement pst = con.prepareStatement(sql);
                pst.setString(1, name);
                pst.setString(2, company);
                pst.setDouble(3, salary);
                pst.setString(4, dt.toString());
                pst.executeUpdate();

                out.println("congrats");
                con.close();
            } catch (SQLException e) {
                out.println("sql issue " + e);
            } catch (Exception e) {
                out.println("issue " + e);
            }
        }
    %>
</body>
</html>