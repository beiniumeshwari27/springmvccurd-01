<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>
<html>
<head>
<title>Car Form</title>
<style>
    body { 
        font-family: Arial, sans-serif; 
        background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%); 
        min-height: 100vh; padding: 20px; margin: 0;
    }
    .form-container {
        max-width: 500px; margin: 50px auto; background: white; 
        padding: 40px; border-radius: 15px; box-shadow: 0 15px 35px rgba(0,0,0,0.1);
    }
    h2 { 
        text-align: center; color: #2a5298; margin-bottom: 30px; 
        font-size: 28px; font-weight: bold;
    }
    label { 
        display: block; margin: 20px 0 8px; font-weight: bold; 
        color: #333; font-size: 16px;
    }
    input[type="text"], input[type="number"], select {
        width: 100%; padding: 15px; border: 2px solid #e0e6ed; 
        border-radius: 8px; font-size: 16px; box-sizing: border-box;
        transition: all 0.3s;
    }
    input:focus, select:focus {
        border-color: #2a5298; outline: none; 
        box-shadow: 0 0 8px rgba(42,82,152,0.2);
    }
    input[type="submit"] {
        width: 100%; background: linear-gradient(45deg, #28a745, #20c997); 
        color: white; border: none; padding: 18px; font-size: 18px; 
        border-radius: 8px; cursor: pointer; margin-top: 25px; font-weight: bold;
    }
    input[type="submit"]:hover { 
        transform: translateY(-2px); box-shadow: 0 8px 20px rgba(40,167,69,0.3);
    }
    .back-link {
        display: block; text-align: center; margin-top: 20px; 
        color: #2a5298; text-decoration: none; font-weight: bold;
    }
</style>
</head>
<body>
    <div class="form-container">
        <h2>🚗 ${car.id == null ? 'Add New Car' : 'Edit Car'}</h2>
        <form:form method="post" modelAttribute="car" action="${pageContext.request.contextPath}/cars">
            <form:hidden path="id" />
            
            <label>Make:</label>
            <form:input path="make" placeholder="e.g. Toyota" required="true"/>
            
            <label>Model:</label>
            <form:input path="model" placeholder="e.g. Camry" required="true"/>
            
            <label>Year:</label>
            <form:input path="year" type="number" placeholder="e.g. 2023"/>
            
            <label>Color:</label>
            <form:input path="color" placeholder="e.g. Red"/>
            
            <input type="submit" value="💾 Save Car"/>
        </form:form>
        <a href="${pageContext.request.contextPath}/cars" class="back-link">← Back to Garage</a>
    </div>
</body>
</html>
