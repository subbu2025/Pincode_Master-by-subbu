<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:set var="contextPath" value="${pageContext.request.contextPath}" />

<!DOCTYPE html>
<html>
<head>
    <title>Pincode List</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f2f4f7;
            margin: 0;
            padding: 20px;
        }

        .container {
            width: 90%;
            margin: auto;
            background: white;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 0 12px rgba(0,0,0,0.15);
        }

        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 20px;
        }

        .btn {
            padding: 8px 14px;
            border: none;
            border-radius: 4px;
            text-decoration: none;
            color: white;
            font-size: 14px;
            cursor: pointer;
        }

        .add    { background: #007bff; }
        .edit   { background: #28a745; }
        .delete { background: #dc3545; }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }

        th, td {
            padding: 12px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }

        th {
            background: #007bff;
            color: white;
        }

        tr:hover { background: #f9f9f9; }

        img {
            width: 60px;
            height: 60px;
            object-fit: cover;
            border-radius: 5px;
            border: 1px solid #ccc;
        }

        .message {
            text-align: center;
            padding: 10px;
            margin-bottom: 10px;
            border-radius: 5px;
        }

        .success { background: #d4edda; color: #155724; }
        .error   { background: #f8d7da; color: #721c24; }
    </style>
</head>

<body>
<div class="container">

    <h2>Pincode Records</h2>

    <c:if test="${not empty successMsg}">
        <div class="message success">${successMsg}</div>
    </c:if>

    <c:if test="${not empty errorMsg}">
        <div class="message error">${errorMsg}</div>
    </c:if>

    <%-- FIX ERROR 7: Changed /pincode/new → /pincode/save to match controller's @GetMapping("/save") --%>
    <a href="${contextPath}/pincode/save" class="btn add">+ Add New Pincode</a>

    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Pincode</th>
                <th>Area Name</th>
                <th>City</th>
                <th>State</th>
                <th>Image</th>
                <th>Actions</th>
            </tr>
        </thead>

        <tbody>
            <c:choose>
                <c:when test="${not empty pins}">
                    <c:forEach var="pin" items="${pins}">
                        <tr>
                            <td>${pin.id}</td>
                            <td>${pin.pincode}</td>
                            <td>${pin.areaName}</td>
                            <td>${pin.city}</td>
                            <td>${pin.state}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${not empty pin.image}">
                                        <img src="${contextPath}/pincode/image/${pin.id}" alt="pin image"/>
                                    </c:when>
                                    <c:otherwise>No Image</c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <a class="btn edit"
                                   href="${contextPath}/pincode/update/${pin.id}">
                                    Edit
                                </a>

                                <%--
                                    FIX ERROR 1 + 8:
                                    Controller delete is now @PostMapping so this POST form is correct.
                                    Previously controller was @GetMapping — mismatched.
                                --%>
                                <form action="${contextPath}/pincode/delete/${pin.id}"
                                      method="post" style="display:inline;">
                                    <button type="submit" class="btn delete"
                                            onclick="return confirm('Delete this record?');">
                                        Delete
                                    </button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <tr>
                        <td colspan="7">No Records Found</td>
                    </tr>
                </c:otherwise>
            </c:choose>
        </tbody>
    </table>

</div>
</body>
</html>