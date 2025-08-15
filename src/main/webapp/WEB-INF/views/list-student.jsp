<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%--
  Created by IntelliJ IDEA.
  User: a
  Date: 15/08/2025
  Time: 7:31 CH
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Danh sách Sinh viên</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px;
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
            background: white;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            overflow: hidden;
        }

        .header {
            background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
            color: white;
            padding: 30px;
            text-align: center;
        }

        .header h1 {
            font-size: 2.5rem;
            margin-bottom: 10px;
        }

        .header p {
            font-size: 1.1rem;
            opacity: 0.9;
        }

        .toolbar {
            padding: 20px 30px;
            background: #f8f9fa;
            border-bottom: 1px solid #e9ecef;
            display: flex;
            justify-content: between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
        }

        .search-box {
            flex: 1;
            min-width: 250px;
        }

        .search-box input {
            width: 100%;
            padding: 12px 20px;
            border: 2px solid #e9ecef;
            border-radius: 25px;
            font-size: 14px;
            transition: all 0.3s ease;
        }

        .search-box input:focus {
            outline: none;
            border-color: #4facfe;
            box-shadow: 0 0 0 3px rgba(79, 172, 254, 0.1);
        }

        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 12px 25px;
            border: none;
            border-radius: 25px;
            text-decoration: none;
            font-weight: 500;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }

        .table-container {
            padding: 30px;
            overflow-x: auto;
        }

        .table {
            width: 100%;
            border-collapse: collapse;
            background: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0,0,0,0.08);
        }

        .table th {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 15px;
            text-align: left;
            font-weight: 600;
            text-transform: uppercase;
            font-size: 12px;
            letter-spacing: 1px;
        }

        .table td {
            padding: 15px;
            border-bottom: 1px solid #f1f3f4;
            vertical-align: middle;
        }

        .table tbody tr {
            transition: all 0.3s ease;
        }

        .table tbody tr:hover {
            background: #f8f9ff;
            transform: scale(1.01);
        }

        .btn-sm {
            padding: 6px 12px;
            font-size: 12px;
            border-radius: 15px;
            text-decoration: none;
            font-weight: 500;
            margin-right: 5px;
            transition: all 0.3s ease;
            display: inline-block;
        }

        .btn-edit {
            background: #ffc107;
            color: #212529;
        }

        .btn-edit:hover {
            background: #e0a800;
            transform: translateY(-1px);
        }

        .btn-delete {
            background: #dc3545;
            color: white;
        }

        .btn-delete:hover {
            background: #c82333;
            transform: translateY(-1px);
        }

        .stats {
            padding: 20px 30px;
            background: #f8f9fa;
            border-top: 1px solid #e9ecef;
            text-align: center;
            color: #6c757d;
        }

        .avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: bold;
            font-size: 16px;
        }

        @media (max-width: 768px) {
            .toolbar {
                flex-direction: column;
                align-items: stretch;
            }

            .search-box {
                order: 2;
            }

            .table-container {
                padding: 15px;
            }

            .table th,
            .table td {
                padding: 10px 8px;
                font-size: 14px;
            }

            .header h1 {
                font-size: 2rem;
            }
        }
        /* Pagination Footer Styles */
        .pagination-footer {
            background: #f8f9fa;
            padding: 20px 30px;
            border-top: 1px solid #e9ecef;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .pagination-info {
            display: flex;
            align-items: center;
            gap: 15px;
            font-size: 14px;
            color: #6c757d;
        }

        .stats-icon {
            width: 20px;
            height: 20px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 4px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 12px;
            font-weight: bold;
        }

        .total-count {
            font-weight: 600;
            color: #495057;
        }

        .pagination-controls {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .pagination-btn {
            width: 40px;
            height: 40px;
            border: 1px solid #dee2e6;
            background: white;
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            font-size: 14px;
            font-weight: 500;
            color: #495057;
            transition: all 0.3s ease;
            text-decoration: none;
        }

        .pagination-btn:hover {
            background: #f8f9fa;
            border-color: #adb5bd;
            transform: translateY(-1px);
        }

        .pagination-btn.active {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-color: transparent;
            color: white;
            font-weight: 600;
        }

        .pagination-btn.disabled {
            background: #f8f9fa;
            color: #adb5bd;
            cursor: not-allowed;
            border-color: #e9ecef;
        }

        .pagination-btn.disabled:hover {
            transform: none;
            background: #f8f9fa;
        }

        .pagination-nav {
            font-size: 16px;
            font-weight: 600;
        }

        .pagination-dots {
            color: #adb5bd;
            font-weight: bold;
            display: flex;
            align-items: center;
            padding: 0 5px;
        }

        .page-size-selector {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 14px;
            color: #6c757d;
        }

        .page-size-selector select {
            border: 1px solid #dee2e6;
            border-radius: 6px;
            padding: 6px 10px;
            background: white;
            color: #495057;
            font-size: 14px;
            cursor: pointer;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .pagination-footer {
                flex-direction: column;
                gap: 15px;
            }

            .pagination-info {
                order: 2;
            }

            .pagination-controls {
                order: 1;
                flex-wrap: wrap;
                justify-content: center;
            }

            .page-size-selector {
                order: 3;
            }
        }

        @media (max-width: 480px) {
            .pagination-btn {
                width: 36px;
                height: 36px;
                font-size: 13px;
            }

            .pagination-controls {
                gap: 6px;
            }
        }

        /* Animation */
        .pagination-footer {
            animation: slideUp 0.5s ease-out;
        }

        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
    </style>
</head>
<body>
<div class="container">
    <div class="header">
        <h1>🎓 Quản lý Sinh viên</h1>
        <p>Hệ thống quản lý thông tin sinh viên hiện đại</p>
    </div>

    <div class="toolbar">
        <div class="search-box">
            <input type="text" placeholder="🔍 Tìm kiếm sinh viên...">
        </div>
        <a href="add-student.html" class="btn-primary">
            ➕ Thêm sinh viên mới
        </a>
    </div>

    <div class="table-container">
        <table class="table">
            <thead>
            <tr>
                <th>Avatar</th>
                <th>ID</th>
                <th>Họ</th>
                <th>Tên</th>
                <th>Email</th>
                <th>Số điện thoại</th>
                <th>Thao tác</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach items="${page.content}" var="stu" varStatus="loop">
                <tr>
                    <td><div class="avatar">NA</div></td>
                    <td>${stu.id}</td>
                    <td>${stu.firstName}</td>
                    <td>${stu.lastName}</td>
                    <td>${stu.email}</td>
                    <td>${stu.phoneNumber}</td>
                    <td>
                        <a href="edit-student.html?id=1" class="btn-sm btn-edit">✏️ Sửa</a>
                        <a href="#" class="btn-sm btn-delete">🗑️ Xóa</a>
                    </td>
                </tr>
            </c:forEach>


            </tbody>
        </table>
    </div>
    <div class="pagination-controls">
        <a class="pagination-btn pagination-nav ${page.hasPrevious()?'':'disabled'}" id="prevBtn" href="/students?page=${page.number+-1}&size=${page.size}">
            ‹
        </a>

        <button class="pagination-btn active">1</button>
        <button class="pagination-btn" >2</button>
        <button class="pagination-btn" >3</button>


        <a class="pagination-btn pagination-nav  ${page.hasNext()?'':'disabled'}" id="nextBtn"  href="/students?page=${page.number+1}&size=${page.size}">
            ›
        </a>
    </div>

    <div class="stats">
        <p>📊 Tổng cộng: <strong>5 sinh viên</strong> | Cập nhật lần cuối: <strong>15/08/2025</strong></p>
    </div>
</div>
</body>
</html>