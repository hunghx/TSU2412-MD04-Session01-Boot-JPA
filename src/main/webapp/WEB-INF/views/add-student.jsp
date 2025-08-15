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
    <title>Thêm Sinh viên mới</title>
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
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .container {
            max-width: 600px;
            width: 100%;
            background: white;
            border-radius: 20px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.1);
            overflow: hidden;
        }

        .header {
            background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
            color: white;
            padding: 30px;
            text-align: center;
        }

        .header h1 {
            font-size: 2.2rem;
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        .header p {
            font-size: 1.1rem;
            opacity: 0.9;
        }

        .form-container {
            padding: 40px;
        }

        .form-group {
            margin-bottom: 25px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #333;
            font-size: 14px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .form-control {
            width: 100%;
            padding: 15px 20px;
            border: 2px solid #e9ecef;
            border-radius: 10px;
            font-size: 16px;
            transition: all 0.3s ease;
            background: #f8f9fa;
        }

        .form-control:focus {
            outline: none;
            border-color: #4facfe;
            background: white;
            box-shadow: 0 0 0 4px rgba(79, 172, 254, 0.1);
            transform: translateY(-2px);
        }

        .form-control::placeholder {
            color: #adb5bd;
            font-style: italic;
        }

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        .btn-container {
            display: flex;
            gap: 15px;
            justify-content: center;
            margin-top: 30px;
        }

        .btn {
            padding: 15px 30px;
            border: none;
            border-radius: 25px;
            font-size: 16px;
            font-weight: 600;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            cursor: pointer;
            transition: all 0.3s ease;
            text-align: center;
            min-width: 140px;
            justify-content: center;
        }

        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }

        .btn-primary:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(102, 126, 234, 0.3);
        }

        .btn-secondary {
            background: #6c757d;
            color: white;
        }

        .btn-secondary:hover {
            background: #5a6268;
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(108, 117, 125, 0.3);
        }

        .input-icon {
            position: relative;
        }

        .input-icon::before {
            content: attr(data-icon);
            position: absolute;
            left: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: #adb5bd;
            font-size: 16px;
            z-index: 1;
        }

        .input-icon .form-control {
            padding-left: 45px;
        }

        .form-info {
            background: linear-gradient(135deg, #e3f2fd 0%, #f3e5f5 100%);
            padding: 20px;
            border-radius: 10px;
            margin-bottom: 25px;
            border-left: 4px solid #4facfe;
        }

        .form-info h3 {
            color: #1976d2;
            margin-bottom: 10px;
            font-size: 16px;
        }

        .form-info p {
            color: #555;
            font-size: 14px;
            line-height: 1.5;
        }

        @media (max-width: 768px) {
            body {
                padding: 10px;
            }

            .container {
                margin: 0;
            }

            .form-container {
                padding: 25px;
            }

            .form-row {
                grid-template-columns: 1fr;
                gap: 0;
            }

            .btn-container {
                flex-direction: column;
            }

            .btn {
                width: 100%;
            }

            .header h1 {
                font-size: 1.8rem;
            }
        }

        .success-message {
            display: none;
            background: linear-gradient(135deg, #d4edda 0%, #c3e6cb 100%);
            color: #155724;
            padding: 15px;
            border-radius: 10px;
            margin-bottom: 20px;
            border: 1px solid #c3e6cb;
        }
    </style>
</head>
<body>
<div class="container">
    <div class="header">
        <h1>
            <span>➕</span>
            Thêm Sinh viên mới
        </h1>
        <p>Nhập thông tin chi tiết để thêm sinh viên vào hệ thống</p>
    </div>

    <div class="form-container">
        <div class="form-info">
            <h3>📋 Hướng dẫn</h3>
            <p>Vui lòng điền đầy đủ thông tin bắt buộc. Tất cả các trường đều cần thiết để tạo hồ sơ sinh viên hoàn chỉnh.</p>
        </div>

        <div class="success-message" id="successMessage">
            ✅ Thêm sinh viên thành công!
        </div>

        <form action="/students/add" method="POST">
            <div class="form-row">
                <div class="form-group">
                    <label for="firstName">Họ *</label>
                    <div class="input-icon" data-icon="👤">
                        <input type="text" id="firstName" name="firstName" class="form-control"
                               placeholder="Nhập họ..." required>
                    </div>
                </div>

                <div class="form-group">
                    <label for="lastName">Tên *</label>
                    <div class="input-icon" data-icon="📝">
                        <input type="text" id="lastName" name="lastName" class="form-control"
                               placeholder="Nhập tên..." required>
                    </div>
                </div>
            </div>

            <div class="form-group">
                <label for="email">Email *</label>
                <div class="input-icon" data-icon="📧">
                    <input type="email" id="email" name="email" class="form-control"
                           placeholder="example@email.com" required>
                </div>
            </div>

            <div class="form-group">
                <label for="phoneNumber">Số điện thoại *</label>
                <div class="input-icon" data-icon="📱">
                    <input type="tel" id="phoneNumber" name="phoneNumber" class="form-control"
                           placeholder="0901234567" pattern="[0-9]{10}" required>
                </div>
            </div>

            <div class="btn-container">
                <button type="submit" class="btn btn-primary">
                    💾 Lưu sinh viên
                </button>
                <a href="student-list.html" class="btn btn-secondary">
                    ↩️ Quay lại
                </a>
            </div>
        </form>
    </div>
</div>
</body>
</html>