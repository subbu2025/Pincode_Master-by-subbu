<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Pincode</title>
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
            box-sizing: border-box;
        }

        input[type=file] {
            margin-top: 5px;
        }

        .current-image {
            margin-top: 8px;
        }

        .current-image img {
            width: 120px;
            height: 120px;
            object-fit: cover;
            border-radius: 6px;
            border: 1px solid #ccc;
            display: block;
        }

        .btn-submit {
            width: 100%;
            background-color: #28a745;
            color: white;
            border: none;
            padding: 11px;
            font-size: 15px;
            border-radius: 6px;
            cursor: pointer;
            margin-top: 15px;
        }

        .btn-submit:hover {
            background-color: #1e7e34;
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
    </style>
</head>

<body>

<div class="container">

    <h2>Edit Pincode</h2>

    <%--
        FIX 1: Removed _method=put hidden field.
        Controller uses @PostMapping("/update/{id}") — plain POST is correct.
        No HiddenHttpMethodFilter is configured, so PUT override caused 405.
    --%>
    <form action="${pageContext.request.contextPath}/pincode/update/${pin.id}"
          method="post"
          enctype="multipart/form-data">

        <%-- ID is sent so the controller knows which record to update --%>
        <input type="hidden" name="id" value="${pin.id}" />

        <div class="form-group">
            <label>Pincode</label>
            <input type="text" name="pincode"
                   value="${pin.pincode}" required/>
        </div>

        <div class="form-group">
            <label>Area Name</label>
            <input type="text" name="areaName"
                   value="${pin.areaName}" required/>
        </div>

        <div class="form-group">
            <label>City</label>
            <input type="text" name="city"
                   value="${pin.city}" required/>
        </div>

        <%--
            FIX 2: Replaced free-text <input> with <select> dropdown.
            Original used <input type="text" name="state"> which allowed
            any invalid value and was inconsistent with form.jsp.
            Now pre-selects the saved state using EL ternary.
        --%>
        <div class="form-group">
            <label>State</label>
            <select name="state" required>
                <option value="">-- Select State --</option>
                <option value="Andhra Pradesh"
                    ${pin.state == 'Andhra Pradesh' ? 'selected' : ''}>
                    Andhra Pradesh
                </option>
                <option value="Telangana"
                    ${pin.state == 'Telangana' ? 'selected' : ''}>
                    Telangana
                </option>
                <option value="Tamil Nadu"
                    ${pin.state == 'Tamil Nadu' ? 'selected' : ''}>
                    Tamil Nadu
                </option>
                <option value="Karnataka"
                    ${pin.state == 'Karnataka' ? 'selected' : ''}>
                    Karnataka
                </option>
                <option value="Kerala"
                    ${pin.state == 'Kerala' ? 'selected' : ''}>
                    Kerala
                </option>
            </select>
        </div>

        <div class="form-group">
            <label>Upload New Image</label>
            <input type="file" name="image" accept="image/*"/>
            <small style="color:#888;">Leave blank to keep the current image.</small>
        </div>

        <%--
            FIX 3: Added missing JSTL taglib at top of file.
            Original had no taglib declaration but used <c:if> — JSP would crash.
            Now safely shows current image preview only when image exists.
        --%>
        <c:if test="${not empty pin.image}">
            <div class="form-group current-image">
                <label>Current Image</label>
                <img src="${pageContext.request.contextPath}/pincode/image/${pin.id}"
                     alt="Current image"/>
            </div>
        </c:if>

        <button type="submit" class="btn-submit">Update Pincode</button>

    </form>

    <div class="back-link">
        <a href="${pageContext.request.contextPath}/pincode/list">
            ← Back to List
        </a>
    </div>

</div>

</body>
</html>