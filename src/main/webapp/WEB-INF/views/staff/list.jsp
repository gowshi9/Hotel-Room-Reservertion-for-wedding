<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="title" value="Staff List" />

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
    table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 20px;
    }
    th, td {
        padding: 10px;
        text-align: left;
        border-bottom: 1px solid #ddd;
    }
    th {
        background-color: #28a745;
        color: white;
    }
    .form-group {
        margin: 15px 0;
    }
    label {
        display: block;
        margin-bottom: 5px;
    }
    input, select {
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
        <h2>Staff Management Panel</h2>

        <!-- Staff Table -->
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Role</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${staffMembers}" var="staff">
                    <tr>
                        <td>${staff.id}</td>
                        <td>${staff.fullName}</td>
                        <td>${staff.role}</td>
                        <td>
                            <a href="<c:url value='/staff/${staff.id}'/>" class="btn" style="margin-right: 5px;">View</a>
                            <a href="<c:url value='/staff/${staff.id}/edit'/>" class="btn" style="margin-right: 5px;">Edit</a>
                            <a href="<c:url value='/staff/${staff.id}/delete'/>" class="btn" style="background-color: #dc3545;" onclick="return confirm('Are you sure you want to delete this staff member?')">Delete</a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>

        <!-- Add Staff Button -->
        <div style="margin-top: 20px; text-align: center;">
            <a href="<c:url value='/staff/new'/>" class="btn">Add New Staff</a>
        </div>
    </div>
</div>
