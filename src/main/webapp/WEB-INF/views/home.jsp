<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="title" value="Home" />

<style>
    body {
        font-family: Arial, sans-serif;
        background-image: url(https://i.pinimg.com/originals/66/b2/fd/66b2fd54ca0b48ee62d1f7a65975770a.jpg);
        background-size: cover;
        background-position: center;
        background-repeat: no-repeat;
        display: flex;
    }
    .main-content {
        flex-grow: 1;
        padding: 20px;
    }
    .card {
        background: #ECF0F1;
        padding: 10px;
        margin: 10px 0;
        border-radius: 5px;
    }
</style>

<%@ include file="fragments/sidebarStyle.jsp" %>
<%@ include file="fragments/sidebar.jsp" %>

<div class="main-content">
    <h1>Welcome to Hotel Dashboard!</h1>
    <div class="card">
        <h2>Staff Management</h2>
        <p>Assign duties and update staff information.</p>
    </div>
</div>
