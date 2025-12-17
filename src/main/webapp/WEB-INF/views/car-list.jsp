<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<html>
<head>
<title>Car Garage</title>
<style>
    body { 
        font-family: Arial, sans-serif; 
        background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%); 
        min-height: 100vh; padding: 20px; margin: 0;
    }
    .header { 
        text-align: center; color: white; margin-bottom: 40px; 
    }
    .header h1 { font-size: 40px; margin-bottom: 10px; }
    .add-btn {
        display: block; width: 250px; margin: 0 auto 40px; 
        background: linear-gradient(45deg, #28a745, #20c997); 
        color: white; padding: 20px 30px; text-decoration: none; 
        border-radius: 50px; font-size: 20px; font-weight: bold; 
        text-align: center; box-shadow: 0 10px 25px rgba(40,167,69,0.3);
    }
    .add-btn:hover { 
        transform: translateY(-3px); box-shadow: 0 15px 35px rgba(40,167,69,0.4);
    }
    .table-container {
        background: white; border-radius: 20px; overflow: hidden; 
        box-shadow: 0 20px 40px rgba(0,0,0,0.1); max-width: 1100px; margin: auto;
    }
    table { width: 100%; border-collapse: collapse; }
    th { 
        background: linear-gradient(45deg, #2a5298, #1e3c72); color: white; 
        padding: 20px; text-align: left; font-weight: bold; font-size: 16px;
    }
    td { padding: 20px; border-bottom: 1px solid #f0f0f0; }
    tr:hover { background: #f8faff; }
    .car-name { font-weight: bold; font-size: 18px; color: #2a5298; }
    .car-details { color: #666; font-size: 14px; margin-top: 5px; }
    .actions { white-space: nowrap; }
    .edit-btn, .delete-btn {
        padding: 12px 24px; margin: 0 8px; border-radius: 10px; 
        text-decoration: none; font-weight: bold; font-size: 14px; 
        transition: all 0.3s; display: inline-block;
    }
    .edit-btn { background: #007bff; color: white; }
    .edit-btn:hover { background: #0056b3; transform: translateY(-2px); }
    .delete-btn { background: #dc3545; color: white; }
    .delete-btn:hover { background: #c82333; transform: translateY(-2px); }
</style>
</head>
<body>
    <div class="header">
        <h1>🚗 Car Garage Management</h1>
        <p>Manage your vehicle collection</p>
    </div>
    
    <a class="add-btn" href="${pageContext.request.contextPath}/cars/new">➕ Add New Car</a>
    
    <div class="table-container">
        <table>
            <tr>
                <th>ID</th>
                <th>Car Details</th>
                <th>Year</th>
                <th>Color</th>
                <th>Actions</th>
            </tr>
            <c:forEach var="car" items="${cars}">
                <tr>
                    <td>${car.id}</td>
                    <td>
                        <div class="car-name">${car.make} ${car.model}</div>
                        <div class="car-details">
    <c:if test="${not empty car.color}">
        Color: ${car.color}
    </c:if>
</div>

                    </td>
                    <td>${car.year}</td>
                    <td>${car.color}</td>
                    <td class="actions">
                        <a class="edit-btn" href="${pageContext.request.contextPath}/cars/edit/${car.id}">✏️ Edit</a>
                        <a class="delete-btn" href="${pageContext.request.contextPath}/cars/delete/${car.id}"
                           onclick="return confirm('Remove this car from garage?')">🗑️ Delete</a>
                    </td>
                </tr>
            </c:forEach>
        </table>
    </div>
</body>
</html>
