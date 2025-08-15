<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%--
  Created by IntelliJ IDEA.
  User: a
  Date: 15/08/2025
  Time: 8:46 CH
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Giao diện Quiz</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }
        .quiz-container {
            background-color: #fff;
            padding: 20px 40px;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            width: 90%;
            max-width: 600px;
        }
        .question {
            font-size: 1.5em;
            margin-bottom: 20px;
            color: #333;
        }
        .options {
            list-style-type: none;
            padding: 0;
            margin: 0;
        }
        .option-item {
            margin-bottom: 15px;
        }
        .option-item label {
            display: block;
            background-color: #e9e9e9;
            padding: 15px;
            border-radius: 8px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }
        .option-item label:hover {
            background-color: #dcdcdc;
        }
        .option-item input[type="radio"] {
            margin-right: 10px;
        }
    </style>
</head>
<body>
<form method="post" action="/exam/checkAnswer" >
    <div class="quiz-container">
        <h2 class="question" id="question-text">${questionIndex.content}</h2>

        <ul class="options">
            <c:forEach items="${questionIndex.answers}" var="ans">
                <li class="option-item">
                    <input type="radio" id="option1" name="answer" value="${ans.id}">
                    <label for="option1">${ans.content}</label>
                </li>
            </c:forEach>
        </ul>
    </div>
    <button type="submit">Submit</button>
</form>


</body>
</html>