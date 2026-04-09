<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="title" value="Staff Details" />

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
    .info-group {
        margin: 15px 0;
        border-bottom: 1px solid #eee;
        padding-bottom: 10px;
    }
    .info-label {
        font-weight: bold;
        color: #555;
    }
    .btn {
        padding: 10px;
        background: #007bff;
        color: white;
        border: none;
        border-radius: 4px;
        cursor: pointer;
        text-decoration: none;
        display: inline-block;
    }
    .btn:hover {
        background: #0056b3;
    }
    .btn-danger {
        background: #dc3545;
    }
    .btn-danger:hover {
        background: #c82333;
    }
    .actions {
        margin-top: 20px;
        text-align: center;
    }
</style>

<%@ include file="../fragments/sidebarStyle.jsp" %>
<%@ include file="../fragments/sidebar.jsp" %>

<div class="main-content">
    <div class="container">
        <h2>Staff Details</h2>

        <div class="info-group">
            <div class="info-label">ID</div>
            <div>${staff.id}</div>
        </div>

        <div class="info-group">
            <div class="info-label">Full Name</div>
            <div>${staff.fullName}</div>
        </div>

        <div class="info-group">
            <div class="info-label">Role</div>
            <div>${staff.role}</div>
        </div>

        <div class="info-group">
            <div class="info-label">Email</div>
            <div><a href="mailto:${staff.email}">${staff.email}</a></div>
        </div>

        <div class="info-group">
            <div class="info-label">Phone Number</div>
            <div>${staff.phoneNumber}</div>
        </div>

        <div class="info-group">
            <div class="info-label">Address</div>
            <div>${staff.address}</div>
        </div>

        <div class="actions">
            <a href="<c:url value='/staff'/>" class="btn" style="margin-right: 10px;">Back to List</a>
            <a href="<c:url value='/staff/${staff.id}/edit'/>" class="btn" style="margin-right: 10px;">Edit</a>
            <a href="<c:url value='/staff/${staff.id}/delete'/>" class="btn btn-danger" onclick="return confirm('Are you sure you want to delete this staff member?');">Delete</a>
        </div>
    </div>
</div>
