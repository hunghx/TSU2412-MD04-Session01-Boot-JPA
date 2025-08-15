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
    <title>Chỉnh sửa thông tin sinh viên</title>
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
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        .container {
            background: white;
            border-radius: 15px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
            padding: 40px;
            width: 100%;
            max-width: 500px;
            position: relative;
            overflow: hidden;
        }

        .container::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 5px;
            background: linear-gradient(90deg, #667eea, #764ba2);
        }

        .header {
            text-align: center;
            margin-bottom: 30px;
        }

        .header h1 {
            color: #333;
            font-size: 28px;
            font-weight: 600;
            margin-bottom: 8px;
        }

        .header p {
            color: #666;
            font-size: 14px;
        }

        .form-group {
            margin-bottom: 25px;
            position: relative;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: #555;
            font-weight: 500;
            font-size: 14px;
        }

        .form-group input {
            width: 100%;
            padding: 15px 18px;
            border: 2px solid #e1e5e9;
            border-radius: 10px;
            font-size: 16px;
            transition: all 0.3s ease;
            background: #fafbfc;
        }

        .form-group input:focus {
            outline: none;
            border-color: #667eea;
            background: white;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }

        .form-group input:hover {
            border-color: #c5c9d1;
        }

        .form-group.readonly input {
            background: #f8f9fa;
            color: #6c757d;
            cursor: not-allowed;
        }

        .button-group {
            display: flex;
            gap: 15px;
            margin-top: 35px;
        }

        .btn {
            flex: 1;
            padding: 15px 25px;
            border: none;
            border-radius: 10px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(102, 126, 234, 0.4);
        }

        .btn-secondary {
            background: #6c757d;
            color: white;
        }

        .btn-secondary:hover {
            background: #545b62;
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(108, 117, 125, 0.3);
        }

        .form-info {
            background: #f8f9ff;
            border: 1px solid #e6e8ff;
            border-radius: 8px;
            padding: 15px;
            margin-bottom: 25px;
        }

        .form-info p {
            color: #5a67d8;
            font-size: 14px;
            margin: 0;
        }

        /* Responsive */
        @media (max-width: 480px) {
            .container {
                padding: 25px;
                margin: 10px;
            }

            .button-group {
                flex-direction: column;
            }

            .header h1 {
                font-size: 24px;
            }
        }

        /* Animation cho form khi load */
        .container {
            animation: slideUp 0.6s ease-out;
        }

        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(30px);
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
        <h1>Chỉnh sửa thông tin sinh viên</h1>
        <p>Cập nhật thông tin chi tiết của sinh viên</p>
    </div>

    <div class="form-info">
        <p>📝 Vui lòng điền đầy đủ thông tin bắt buộc</p>
    </div>

    <form id="studentForm">
        <div class="form-group readonly">
            <label for="id">ID sinh viên</label>
            <input type="text" id="id" name="id" value="SV001" readonly>
        </div>

        <div class="form-group">
            <label for="firstName">Họ và tên đệm <span style="color: red;">*</span></label>
            <input type="text" id="firstName" name="firstName" value="Nguyễn Văn" required>
        </div>

        <div class="form-group">
            <label for="lastName">Tên <span style="color: red;">*</span></label>
            <input type="text" id="lastName" name="lastName" value="An" required>
        </div>

        <div class="form-group">
            <label for="email">Email <span style="color: red;">*</span></label>
            <input type="email" id="email" name="email" value="nguyenvanan@example.com" required>
        </div>

        <div class="form-group">
            <label for="phoneNumber">Số điện thoại</label>
            <input type="tel" id="phoneNumber" name="phoneNumber" value="0123456789" placeholder="VD: 0123456789">
        </div>

        <div class="button-group">
            <button type="button" class="btn btn-secondary" onclick="cancelEdit()">
                Hủy bỏ
            </button>
            <button type="submit" class="btn btn-primary">
                Lưu thay đổi
            </button>
        </div>
    </form>
</div>


</body>
</html>
