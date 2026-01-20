<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<html>
<head><title>Kết quả</title></head>
<body>
    <h2>THÔNG TIN ĐÃ NHẬP</h2>
    <ul>
        <li>Họ tên: ${employee.name}</li>
        <li>Giới tính: ${employee.gender}</li>
        <li>Phòng ban: ${employee.department}</li>
        <li>Kỹ năng: ${employee.skills}</li>
    </ul>
    <a href="/add-employee">Quay lại</a>
</body>
</html>