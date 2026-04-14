<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Pincode Form</title>
    <%-- FIX 5: Removed wrong duplicate script tag from head (/js/js/validation.js) --%>
    <style>
        body {
            font-family: Arial, Helvetica, sans-serif;
            background-color: #f2f4f7;
            margin: 0;
        }

        .container {
            width: 520px;
            margin: 50px auto;
            background: #ffffff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.15);
        }

        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 25px;
        }

        .form-group {
            margin-bottom: 18px;
        }

        label {
            font-weight: bold;
            display: block;
            margin-bottom: 6px;
        }

        input[type=text],
        select {
            width: 100%;
            padding: 9px;
            border-radius: 5px;
            border: 1px solid #ccc;
            font-size: 14px;
        }

        input[type=file] {
            margin-top: 5px;
        }

        .btn {
            width: 100%;
            background-color: #007bff;
            color: white;
            border: none;
            padding: 11px;
            font-size: 15px;
            border-radius: 6px;
            cursor: pointer;
            margin-top: 15px;
        }

        .btn:hover {
            background-color: #0056b3;
        }

        .back-link {
            text-align: center;
            margin-top: 18px;
        }

        .back-link a {
            text-decoration: none;
            color: #007bff;
            font-weight: 500;
        }

        .back-link a:hover {
            text-decoration: underline;
        }

        .overlay {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.55);
            z-index: 9999;
            justify-content: center;
            align-items: center;
        }

        .popup-box {
            background: #ffffff;
            width: 400px;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.3);
        }

        .popup-box .popup-header {
            background: #f8d7da;
            padding: 14px 20px;
            border-bottom: 1px solid #f1aeb5;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .popup-box .popup-header span {
            font-size: 15px;
            font-weight: bold;
            color: #842029;
        }

        .popup-box .popup-body {
            padding: 20px;
        }

        .popup-box .popup-body p {
            margin: 0 0 6px;
            font-size: 14px;
            color: #333;
            line-height: 1.5;
        }

        .popup-box .popup-footer {
            padding: 10px 20px 16px;
            text-align: right;
        }

        .popup-box .popup-footer button {
            padding: 9px 24px;
            background-color: #dc3545;
            color: #fff;
            border: none;
            border-radius: 5px;
            font-size: 14px;
            cursor: pointer;
        }

        .popup-box .popup-footer button:hover {
            background-color: #bb2d3b;
        }
    </style>
</head>

<body>

    <div class="overlay" id="errorOverlay">
        <div class="popup-box">
            <div class="popup-header">
                <span>&#9888; Error Occurred</span>
            </div>
            <div class="popup-body">
                <p id="errorMessage"></p>
            </div>
            <div class="popup-footer">
                <%-- FIX 6: Close overlay instead of going back (avoids losing form data) --%>
                <button onclick="document.getElementById('errorOverlay').style.display='none';">Close</button>
            </div>
        </div>
    </div>

    <div class="container">

        <h2>${mode == 'edit' ? 'Edit' : 'Add'} Pincode</h2>

        <c:choose>
            <c:when test="${mode == 'edit'}">
                <c:set var="formAction"
                       value="${pageContext.request.contextPath}/pincode/update/${pin.id}"/>
            </c:when>
            <c:otherwise>
                <c:set var="formAction"
                       value="${pageContext.request.contextPath}/pincode/add"/>
            </c:otherwise>
        </c:choose>

        <form action="${formAction}" method="post" enctype="multipart/form-data">

            <input type="hidden" name="id" value="${pin.id}" />

            <div class="form-group">
                <label>Pincode</label>
                <input type="text" name="pincode" value="${pin.pincode}" required/>
            </div>

            <div class="form-group">
                <label>Area Name</label>
                <input type="text" name="areaName" value="${pin.areaName}" required/>
            </div>

            <div class="form-group">
                <label>City</label>
                <input type="text" name="city" value="${pin.city}" required/>
            </div>

            <div class="form-group">
                <label>State</label>
                <select name="state" required>
                    <option value="">-- Select State --</option>
                    <option value="Andhra Pradesh" ${pin.state == 'Andhra Pradesh' ? 'selected' : ''}>Andhra Pradesh</option>
                    <option value="Telangana"       ${pin.state == 'Telangana'       ? 'selected' : ''}>Telangana</option>
                    <option value="Tamil Nadu"      ${pin.state == 'Tamil Nadu'      ? 'selected' : ''}>Tamil Nadu</option>
                    <option value="Karnataka"       ${pin.state == 'Karnataka'       ? 'selected' : ''}>Karnataka</option>
                    <option value="Kerala"          ${pin.state == 'Kerala'          ? 'selected' : ''}>Kerala</option>
                </select>
            </div>

            <div class="form-group">
                <label>Upload Image</label>
                <%-- FIX 7: required only on add mode, not edit (edit keeps existing image) --%>
                <input type="file" name="image" accept="image/*"
                       <c:if test="${mode != 'edit'}">required</c:if> />
            </div>

            <c:if test="${mode == 'edit' and not empty pin.image}">
                <div class="form-group">
                    <label>Current Image</label>
                    <img src="${pageContext.request.contextPath}/pincode/image/${pin.id}"
                         width="250" height="250"
                         style="border-radius:5px; border:1px solid #ccc; display:block;"/>
                </div>
            </c:if>

            <input type="submit"
                   value="${mode == 'edit' ? 'Update Pincode' : 'Save Pincode'}"
                   class="btn"/>

        </form>

        <div class="back-link">
            <a href="${pageContext.request.contextPath}/pincode/list">← Back to List</a>
        </div>

    </div>

    <%-- FIX 5: Single correct script tag with contextPath --%>
    <script src="${pageContext.request.contextPath}/js/validation.js"></script>

    <script>
        var errorMsg = "${errorMessage}";
        if (errorMsg !== "" && errorMsg !== "null") {
            document.getElementById("errorMessage").textContent = errorMsg;
            document.getElementById("errorOverlay").style.display = "flex";
        }
    </script>

</body>
</html>