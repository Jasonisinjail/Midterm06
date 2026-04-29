<%@ Page Title="新增員工資料庫" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AppendEmp.aspx.cs" Inherits="Midterm06.AppendEmp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <!-- 引入 Minecraft 風格像素字體 -->
    <link href="https://fonts.googleapis.com/css2?family=ZCOOL+KuaiLe&display=swap" rel="stylesheet">

    <style>
        /* Minecraft 核心 UI 主題 */
        :root {
            --mc-green: #55FF55;
            --mc-gui-bg: #C6C6C6; /* 經典選單灰色 */
            --mc-border: #000000;
            --mc-grass: #4AA33B;
            --mc-dirt: #866043;
        }

        body {
            background-color: #313131; /* 深灰色背景 */
            font-family: 'ZCOOL KuaiLe', 'Courier New', cursive;
            color: white;
        }

        .mc-title {
            text-shadow: 4px 4px 0px #000;
            color: var(--mc-green);
            text-align: center;
            margin: 30px 0;
            font-size: 2.5rem;
        }

        /* 仿合成表/箱子的主面板 */
        .mc-form-card {
            background-color: var(--mc-gui-bg);
            border: 4px solid var(--mc-border);
            box-shadow: inset -4px -4px 0px #8B8B8B, inset 4px 4px 0px #FFF;
            padding: 30px;
            color: #333;
            margin-bottom: 50px;
        }

        /* 欄位標籤樣式 */
        .form-label-mc {
            font-weight: bold;
            margin-bottom: 4px;
            display: block;
            color: #404040;
            font-size: 0.95rem;
        }

        /* 仿遊戲輸入框樣式 */
        .mc-input {
            background-color: #000;
            border: 3px solid #8B8B8B;
            color: #FFF;
            padding: 8px 12px;
            width: 100%;
            margin-bottom: 15px;
            font-family: 'Courier New', monospace;
            border-radius: 0;
        }

        .mc-input:focus {
            outline: 2px solid var(--mc-green);
            background-color: #1a1a1a;
        }

        /* 下拉選單樣式 */
        .mc-dropdown {
            background-color: #FFF;
            border: 3px solid var(--mc-border);
            padding: 7px;
            width: 100%;
            margin-bottom: 15px;
            border-radius: 0;
        }

        /* 像素風格按鈕 */
        .mc-btn-action {
            background-color: #707070;
            border: 4px solid var(--mc-border);
            color: white;
            padding: 10px 30px;
            text-shadow: 2px 2px 0px #000;
            cursor: pointer;
            box-shadow: inset -4px -4px 0px #404040, inset 4px 4px 0px #BEBEBE;
            text-decoration: none;
            display: inline-block;
            transition: all 0.1s;
        }

        .mc-btn-action:hover {
            background-color: var(--mc-grass);
            color: white;
            box-shadow: inset -4px -4px 0px #2d6123, inset 4px 4px 0px #8ee07d;
            transform: scale(1.02);
        }

        .mc-btn-cancel {
            background-color: #A0A0A0;
            box-shadow: inset -4px -4px 0px #606060, inset 4px 4px 0px #D0D0D0;
        }

        /* 裝飾性分隔線 */
        .mc-divider {
            height: 8px;
            background: #555;
            border: 2px solid #000;
            margin: 25px 0;
        }
    </style>

    <div class="container py-4">
        <h2 class="mc-title">⚒️ 員工基本資料新增</h2>

        <div class="row justify-content-center">
            <div class="col-lg-11">
                <div class="mc-form-card">
                    <asp:FormView ID="FormView1" runat="server" DataKeyNames="EmployeeID" DataSourceID="SqlDataSource1" DefaultMode="Insert" Width="100%">
                        
                        <InsertItemTemplate>
                            <div class="row">
                                <!-- 第一欄：基本身份 -->
                                <div class="col-md-4">
                                    <label class="form-label-mc">尊稱 (Title of Courtesy)</label>
                                    <asp:TextBox ID="TitleOfCourtesyTextBox" runat="server" Text='<%# Bind("TitleOfCourtesy") %>' CssClass="mc-input" placeholder="Mr. / Ms. / Dr." />
                                    
                                    <label class="form-label-mc">姓氏 (LastName)</label>
                                    <asp:TextBox ID="LastNameTextBox" runat="server" Text='<%# Bind("LastName") %>' CssClass="mc-input" />

                                    <label class="form-label-mc">名字 (FirstName)</label>
                                    <asp:TextBox ID="FirstNameTextBox" runat="server" Text='<%# Bind("FirstName") %>' CssClass="mc-input" />
                                    
                                    <label class="form-label-mc">職稱 (Title)</label>
                                    <asp:DropDownList ID="DropDownList1" runat="server" DataSourceID="SqlDataSource3" DataTextField="Title" DataValueField="Title" SelectedValue='<%# Bind("Title") %>' CssClass="mc-dropdown" />
                                </div>

                                <!-- 第二欄：時間與通訊 -->
                                <div class="col-md-4">
                                    <label class="form-label-mc">出生日期 (BirthDate)</label>
                                    <asp:TextBox ID="BirthDateTextBox" runat="server" Text='<%# Bind("BirthDate") %>' CssClass="mc-input" placeholder="yyyy/mm/dd" />

                                    <label class="form-label-mc">雇用日期 (HireDate)</label>
                                    <asp:TextBox ID="HireDateTextBox" runat="server" Text='<%# Bind("HireDate") %>' CssClass="mc-input" placeholder="yyyy/mm/dd" />

                                    <label class="form-label-mc">家用電話 (HomePhone)</label>
                                    <asp:TextBox ID="HomePhoneTextBox" runat="server" Text='<%# Bind("HomePhone") %>' CssClass="mc-input" />

                                    <label class="form-label-mc">分機 (Extension)</label>
                                    <asp:TextBox ID="ExtensionTextBox" runat="server" Text='<%# Bind("Extension") %>' CssClass="mc-input" />
                                </div>

                                <!-- 第三欄：地理位置與其他 -->
                                <div class="col-md-4">
                                    <label class="form-label-mc">國家 (Country)</label>
                                    <asp:TextBox ID="CountryTextBox" runat="server" Text='<%# Bind("Country") %>' CssClass="mc-input" />

                                    <label class="form-label-mc">區域資訊 (City/Region/Postal)</label>
                                    <div class="d-flex gap-1">
                                        <asp:TextBox ID="CityTextBox" runat="server" Text='<%# Bind("City") %>' CssClass="mc-input" placeholder="城市" />
                                        <asp:TextBox ID="RegionTextBox" runat="server" Text='<%# Bind("Region") %>' CssClass="mc-input" placeholder="區域" />
                                        <asp:TextBox ID="PostalCodeTextBox" runat="server" Text='<%# Bind("PostalCode") %>' CssClass="mc-input" placeholder="郵編" />
                                    </div>

                                    <label class="form-label-mc">詳細地址 (Address)</label>
                                    <asp:TextBox ID="AddressTextBox" runat="server" Text='<%# Bind("Address") %>' CssClass="mc-input" />

                                    <label class="form-label-mc">主管 ID (ReportsTo)</label>
                                    <asp:TextBox ID="ReportsToTextBox" runat="server" Text='<%# Bind("ReportsTo") %>' CssClass="mc-input" />
                                </div>
                            </div>

                            <div class="row">
                                <div class="col-12">
                                    <label class="form-label-mc">相片路徑 (PhotoPath)</label>
                                    <asp:TextBox ID="PhotoPathTextBox" runat="server" Text='<%# Bind("PhotoPath") %>' CssClass="mc-input" />

                                    <label class="form-label-mc">備註 (Notes)</label>
                                    <asp:TextBox ID="NotesTextBox" runat="server" Text='<%# Bind("Notes") %>' CssClass="mc-input" TextMode="MultiLine" Rows="3" />
                                </div>
                            </div>

                            <div class="mc-divider"></div>

                            <div class="text-center">
                                <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" Text="✔ 確認 (Confirm)" CssClass="mc-btn-action" />
                                &nbsp;
                                <asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="✖ 取消 (Cancel)" CssClass="mc-btn-action mc-btn-cancel" />
                            </div>
                        </InsertItemTemplate>
                    </asp:FormView>
                </div>
            </div>
        </div>
    </div>

    <!-- 原始資料庫定義 -->
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:NorthwindConnectionString3 %>" 
        SelectCommand="SELECT * FROM [Employees]" 
        InsertCommand="INSERT INTO [Employees] ([LastName], [FirstName], [Title], [TitleOfCourtesy], [Address], [HireDate], [BirthDate], [ReportsTo], [Notes], [Extension], [HomePhone], [Country], [PostalCode], [Region], [City], [PhotoPath]) VALUES (@LastName, @FirstName, @Title, @TitleOfCourtesy, @Address, @HireDate, @BirthDate, @ReportsTo, @Notes, @Extension, @HomePhone, @Country, @PostalCode, @Region, @City, @PhotoPath)">
        <InsertParameters>
            <asp:Parameter Name="LastName" Type="String" />
            <asp:Parameter Name="FirstName" Type="String" />
            <asp:Parameter Name="Title" Type="String" />
            <asp:Parameter Name="TitleOfCourtesy" Type="String" />
            <asp:Parameter Name="Address" Type="String" />
            <asp:Parameter Name="HireDate" Type="DateTime" />
            <asp:Parameter Name="BirthDate" Type="DateTime" />
            <asp:Parameter Name="ReportsTo" Type="Int32" />
            <asp:Parameter Name="Notes" Type="String" />
            <asp:Parameter Name="Extension" Type="String" />
            <asp:Parameter Name="HomePhone" Type="String" />
            <asp:Parameter Name="Country" Type="String" />
            <asp:Parameter Name="PostalCode" Type="String" />
            <asp:Parameter Name="Region" Type="String" />
            <asp:Parameter Name="City" Type="String" />
            <asp:Parameter Name="PhotoPath" Type="String" />
        </InsertParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:NorthwindConnectionString4 %>" 
        SelectCommand="SELECT Title FROM Employees GROUP BY Title">
    </asp:SqlDataSource>
</asp:Content>