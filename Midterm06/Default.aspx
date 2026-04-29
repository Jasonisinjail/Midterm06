<%@ Page Title="小組成員名單" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="Midterm06._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <!-- 引入 Google 字體以模擬像素感 -->
    <link href="https://fonts.googleapis.com/css2?family=ZCOOL+KuaiLe&display=swap" rel="stylesheet">
    
    <style>
        /* Minecraft 主題核心樣式 */
        :root {
            --mc-green: #55FF55;
            --mc-dark-green: #388E3C;
            --mc-dirt: #866043;
            --mc-grass: #4AA33B;
            --mc-border: #000000;
        }

        body {
            background-color: #313131; /* 背景深灰色 */
            font-family: 'ZCOOL+KuaiLe', 'Courier New', cursive;
            color: white;
        }

        .mc-container {
            padding-top: 50px;
        }

        /* 像素風格標題 */
        .mc-title {
            text-shadow: 4px 4px 0px #000;
            color: var(--mc-green);
            font-size: 3rem;
            margin-bottom: 30px;
            text-align: center;
        }

        /* 仿 Minecraft 按鈕/方塊面板 */
        .mc-card {
            background-color: #C6C6C6;
            border: 4px solid var(--mc-border);
            border-bottom: 8px solid #555;
            border-right: 8px solid #555;
            box-shadow: inset -4px -4px 0px #8B8B8B, inset 4px 4px 0px #FFF;
            padding: 20px;
            color: #333;
            margin-bottom: 20px;
        }

        .mc-header-box {
            background: var(--mc-grass);
            border: 4px solid var(--mc-border);
            padding: 10px;
            margin-top: -40px;
            text-align: center;
            color: white;
            image-rendering: pixelated;
        }

        .mc-list-item {
            background: #E0E0E0;
            border: 2px solid #555;
            margin: 10px 0;
            padding: 15px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .badge-id {
            background-color: var(--mc-dirt);
            color: #FFD700;
            padding: 5px 10px;
            border: 2px solid #000;
        }

        /* 裝飾性的小草塊 */
        .mc-dirt-row {
            height: 20px;
            background: repeating-linear-gradient(90deg, #866043, #866043 20px, #4AA33B 20px, #4AA33B 40px);
            border-top: 4px solid #000;
        }
    </style>

    <div class="container mc-container">

        <div class="row justify-content-center">
            <div class="col-md-8">
                <div class="mc-card">
                    <div class="mc-header-box">
                        <h3 class="m-0">小組成員名單</h3>
                    </div>
                    
                    <div class="mt-4">
                        <!-- 組長 -->
                        <div class="mc-list-item">
                            <div>
                                <span class="fw-bold">組長：</span>
                                <span>辜懷居</span>
                            </div>
                            <span class="badge-id">學號：1111410010</span>
                        </div>

                        <!-- 組員 1 -->
                        <div class="mc-list-item">
                            <div>
                                <span class="fw-bold">組員：</span>
                                <span>蔡嘉成</span>
                            </div>
                            <span class="badge-id">學號:1112410001</span>
                        </div>

                        <!-- 組員 2 -->
                        <div class="mc-list-item">
                            <div>
                                <span class="fw-bold">組員：</span>
                                <span>許倢瑜</span>
                            </div>
                            <span class="badge-id">學號：未提供</span>
                        </div>
                    </div>
                </div>
                <div class="mc-dirt-row"></div>
            </div>
        </div>
    </div>
</asp:Content>