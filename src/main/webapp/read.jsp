<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${bookName} - 沉浸阅读</title>
    <link href="https://cdn.bootcdn.net/ajax/libs/twitter-bootstrap/5.3.0/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">

    <style>
        :root {
            --reader-bg: #efeee9;
            --page-bg: #fdfcf8;
            --text-color: #3c3c3c;
            --font-size: 18px;
        }

        body {
            background-color: var(--reader-bg);
            transition: all 0.3s ease;
            margin: 0;
        }

        /* 顶部悬浮控制栏 - 解决“空”的问题 */
        .reader-controls {
            position: fixed;
            top: 0; width: 100%;
            background: rgba(255,255,255,0.9);
            backdrop-filter: blur(10px);
            z-index: 1000;
            padding: 10px 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            /*transform: translateY(-100%); !* 默认隐藏，鼠标移动上去显示 *!*/
            /*transition: 0.3s;*/
        }
        body:hover .reader-controls { transform: translateY(0); }

        /* 阅读页面 */
        .reader-container {
            max-width: 900px;
            margin: 60px auto;
            background: var(--page-bg);
            min-height: 100vh;
            padding: 60px 80px;
            box-shadow: 0 0 40px rgba(0,0,0,0.05);
            border-radius: 4px;
        }

        /* 内容性能优化：使用 contain 属性告诉浏览器优化渲染 */
        .book-content {
            font-size: var(--font-size);
            line-height: 2;
            font-family: "Source Han Serif SC", "Noto Serif CJK SC", serif;
            color: var(--text-color);
            white-space: pre-wrap;
            text-align: justify;
            contain: content; /* 关键：提高大文本渲染性能 */
        }

        /* 侧边功能条 */
        .side-toolbar {
            position: fixed;
            right: 30px;
            bottom: 100px;
            display: flex;
            flex-direction: column;
            gap: 15px;
        }
        .tool-btn {
            width: 50px; height: 50px;
            border-radius: 50%;
            background: #fff;
            border: none;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            transition: 0.3s;
        }
        .tool-btn:hover { transform: scale(1.1); background: #3498db; color: #fff; }

        /* 夜间模式样式 */
        body.dark-mode {
            --reader-bg: #1a1a1a;
            --page-bg: #2c2c2c;
            --text-color: #bdc3c7;
        }
    </style>
</head>
<body>

<div class="reader-controls">
    <a href="index" class="btn btn-sm btn-outline-secondary rounded-pill">
        <i class="bi bi-chevron-left"></i> 退出
    </a>
    <span class="fw-bold">${bookName}</span>
<%--    <div class="btn-group">--%>
<%--        <button class="btn btn-sm btn-light" onclick="changeFontSize(1)">A+</button>--%>
<%--        <button class="btn btn-sm btn-light" onclick="changeFontSize(-1)">A-</button>--%>
<%--    </div>--%>
</div>

<div class="reader-container">
    <article class="book-content" id="bookContent">
        ${content}
    </article>
</div>

<div class="side-toolbar">
<%--    <button class="tool-btn" onclick="toggleDarkMode()" title="切换主题">--%>
<%--        <i class="bi bi-moon-stars"></i>--%>
<%--    </button>--%>
    <button class="tool-btn" onclick="window.scrollTo({top: 0, behavior: 'smooth'})" title="回到顶部">
        <i class="bi bi-arrow-up"></i>
    </button>
</div>

<script>
    // 1. 字体缩放逻辑
    // let currentSize = 18;
    // function changeFontSize(delta) {
    //     currentSize += delta;
    //     document.getElementById('bookContent').style.setProperty('--font-size', currentSize + 'px');
    //     document.documentElement.style.setProperty('--font-size', currentSize + 'px');
    // }

    // 2. 夜间模式切换
    // function toggleDarkMode() {
    //     document.body.classList.toggle('dark-mode');
    //     const icon = document.querySelector('.side-toolbar i');
    //     if(document.body.classList.contains('dark-mode')) {
    //         icon.className = 'bi bi-sun';
    //     } else {
    //         icon.className = 'bi bi-moon-stars';
    //     }
    // }

    // 性能优化：分段渲染思想（如果是超大文本，建议后端分章传值）
    console.log("阅读器加载完成，当前文本长度：" + document.getElementById('bookContent').innerText.length);
</script>

</body>
</html>