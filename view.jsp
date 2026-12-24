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

    <h1>View Page</h1>
    <br/>
    <table border="5">
        <thead>
            <tr>
                <th>Name</th>
                <th>Company</th>
                <th>Salary</th>
            </tr>
        </thead>
        <tbody>
            <%
                try {
                    DriverManager.registerDriver(new com.mysql.cj.jdbc.Driver());
                    String url = "jdbc:mysql://sql12.freesqldatabase.com:3306/sql12843064";
                    Connection con = DriverManager.getConnection(url, "sql12843064", "8BAV9MbUqr");

                    String sql = "select name, company, salary from student";
                    PreparedStatement pst = con.prepareStatement(sql);
                    ResultSet rs = pst.executeQuery();

                    while (rs.next()) {
                        String name = rs.getString(1);
                        String company = rs.getString(2);
                        double salary = rs.getDouble(3);
            %>
                        <tr>
                            <td><%= name %></td>
                            <td><%= company %></td>
                            <td><%= salary %></td>
                        </tr>
            <%
                    }
                    rs.close();
                    con.close();
                } catch (SQLException e) {
                    out.println("sql issue " + e);
                } catch (Exception e) {
                    out.println("issue " + e);
                }
            %>
        </tbody>
    </table>
</body>
</html>