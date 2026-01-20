<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<html>
<head><title>Lab 5 - Form</title></head>
<body>
    <h2>ĐĂNG KÝ NHÂN VIÊN</h2>

    <form:form action="/save-employee" method="post" modelAttribute="employee">

        <p>Họ tên: <form:input path="name" /></p>

        <p>Giới tính:
            <form:radiobutton path="gender" value="Nam" label="Nam"/>
            <form:radiobutton path="gender" value="Nữ" label="Nữ"/>
        </p>

        <p>Phòng ban:
            <form:select path="department" items="${deptList}" />
        </p>

        <p>Kỹ năng:
            <form:checkboxes path="skills" items="${skillList}" />
        </p>

        <button type="submit">Gửi</button>
    </form:form>
</body>
</html>