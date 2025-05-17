<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="title" value="${staff.id == null ? 'Add New Staff Member' : 'Edit Staff Member'}" />

<style>
    body {
        font-family: Arial, sans-serif;
        background:url(https://interiordesignexplained.com/images/full-size/10/communal-spaces-in-hotel-rooms-1.jpeg);
        background-color: #f4f4f4;
        display: flex;
    }
    .main-content {
        flex-grow: 1;
        padding: 20px;
        display: flex;
        flex-direction: column;
        align-items: center;
        justify-content: center;
    }
    .container {
        background: white;
        padding: 20px;
        width: 80%;
        max-width: 800px;
        border-radius: 8px;
        box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
    }
    h2 {
        text-align: center;
    }
    .form-group {
        margin: 15px 0;
    }
    label {
        display: block;
        margin-bottom: 5px;
    }
    input, select, textarea {
        width: 100%;
        padding: 8px;
        border: 1px solid #ccc;
        border-radius: 4px;
    }
    .btn {
        padding: 10px;
        background: #007bff;
        color: white;
        border: none;
        border-radius: 4px;
        cursor: pointer;
    }
    .btn:hover {
        background: #0056b3;
    }
</style>

<%@ include file="../fragments/sidebarStyle.jsp" %>
<%@ include file="../fragments/sidebar.jsp" %>

<div class="main-content">
    <div class="container">
        <h2>${staff.id == null ? 'Add New Staff Member' : 'Edit Staff Member'}</h2>

        <form:form action="${staff.id == null ? '/staff' : '/staff/'.concat(staff.id)}" method="post" modelAttribute="staff">
            <c:if test="${staff.id != null}">
                <form:hidden path="id" />
            </c:if>

            <div class="form-group">
                <label for="firstName">First Name:</label>
                <form:input path="firstName" required="true" />
                <form:errors path="firstName" cssStyle="color: red;" />
            </div>

            <div class="form-group">
                <label for="lastName">Last Name:</label>
                <form:input path="lastName" required="true" />
                <form:errors path="lastName" cssStyle="color: red;" />
            </div>

            <div class="form-group">
                <label for="email">Email:</label>
                <form:input path="email" type="email" required="true" />
                <form:errors path="email" cssStyle="color: red;" />
            </div>

            <div class="form-group">
                <label for="role">Role:</label>
                <form:select path="role" required="true">
                    <form:option value="" label="-- Select Role --" />
                    <form:options items="${staffRoles}" itemLabel="displayName" />
                </form:select>
                <form:errors path="role" cssStyle="color: red;" />
            </div>

            <div class="form-group">
                <label for="phoneNumber">Phone Number:</label>
                <form:input path="phoneNumber" />
                <form:errors path="phoneNumber" cssStyle="color: red;" />
            </div>

            <div class="form-group">
                <label for="address">Address:</label>
                <form:textarea path="address" rows="3" />
                <form:errors path="address" cssStyle="color: red;" />
            </div>

            <div style="margin-top: 20px; text-align: center;">
                <a href="<c:url value='/staff'/>" style="margin-right: 10px; text-decoration: none; color: #333;">Cancel</a>
                <button type="submit" class="btn">${staff.id == null ? 'Add Staff' : 'Update Staff'}</button>
            </div>
        </form:form>
    </div>
</div>
