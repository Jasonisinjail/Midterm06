<%@ Page Title="員工責任區管理" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="EmpTQU.aspx.cs" Inherits="Midterm06.EmpTQU" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <!-- 引入 Minecraft 像素字體 -->
    <link href="https://fonts.googleapis.com/css2?family=ZCOOL+KuaiLe&display=swap" rel="stylesheet">

    <style>
        /* Minecraft 核心樣式變數 (一致性確保) */
        :root {
            --mc-green: #55FF55;
            --mc-gui-bg: #C6C6C6;
            --mc-border: #000000;
            --mc-grass: #4AA33B;
            --mc-dirt: #866043;
        }

        body {
            background-color: #313131;
            font-family: 'ZCOOL KuaiLe', cursive;
            color: white;
        }

        .mc-title {
            text-shadow: 3px 3px 0px #000;
            color: var(--mc-green);
            text-align: center;
            margin: 30px 0;
            font-size: 2.2rem;
        }

        /* 查詢面板 - 仿遊戲選單 */
        .mc-query-panel {
            background-color: var(--mc-gui-bg);
            border: 4px solid var(--mc-border);
            box-shadow: inset -4px -4px 0px #8B8B8B, inset 4px 4px 0px #FFF;
            padding: 25px;
            color: #333;
            margin-bottom: 30px;
            display: flex;
            align-items: center;
            gap: 15px;
            flex-wrap: wrap;
        }

        /* 像素風格輸入框 */
        .mc-input {
            background-color: #000;
            border: 3px solid #8B8B8B;
            color: #FFF;
            padding: 8px 12px;
            font-family: 'Courier New', monospace;
            border-radius: 0;
        }

        /* 像素風格按鈕 */
        .mc-btn {
            background-color: #707070;
            border: 3px solid var(--mc-border);
            color: white;
            padding: 8px 20px;
            text-shadow: 2px 2px 0px #000;
            cursor: pointer;
            box-shadow: inset -3px -3px 0px #404040, inset 3px 3px 0px #BEBEBE;
            text-decoration: none;
            transition: 0.1s;
        }
        .mc-btn:hover {
            background-color: var(--mc-grass);
            color: white;
            box-shadow: inset -3px -3px 0px #2d6123, inset 3px 3px 0px #8ee07d;
        }

        /* GridView 容器 - 模擬物品欄 */
        .mc-grid-container {
            background-color: var(--mc-gui-bg);
            border: 4px solid var(--mc-border);
            box-shadow: inset -4px -4px 0px #8B8B8B, inset 4px 4px 0px #FFF;
            padding: 10px;
            overflow-x: auto;
        }

        .mc-table {
            color: #333;
            width: 100%;
            border-collapse: collapse !important;
            margin-bottom: 0;
        }

        .mc-table th {
            background-color: #555 !important;
            color: #FFF !important;
            border: 2px solid var(--mc-border) !important;
            padding: 12px;
            text-align: center;
            text-transform: uppercase;
        }

        .mc-table td {
            border: 2px solid #8B8B8B !important;
            padding: 10px;
            background-color: #DEDEDE;
            vertical-align: middle;
        }

        .mc-table tr:hover td {
            background-color: #FFF;
        }

        /* 分頁器樣式 */
        .mc-pager table {
            margin: 10px auto;
        }
        .mc-pager td {
            background: transparent !important;
            border: none !important;
        }
        .mc-pager a, .mc-pager span {
            background: #707070;
            color: white;
            padding: 5px 12px;
            border: 2px solid #000;
            margin: 0 3px;
            text-decoration: none;
        }

        /* 下拉選單樣式 */
        .mc-dropdown {
            background-color: #FFF;
            border: 2px solid #000;
            padding: 4px;
            width: 100%;
        }

        /* 裝飾性的小草地分隔線 */
        .mc-grass-line {
            height: 12px;
            background: linear-gradient(to bottom, #4AA33B 50%, #866043 50%);
            border-top: 2px solid #000;
            margin-top: 20px;
        }
    </style>

    <div class="container py-4">
        <h2 class="mc-title">🗺️ 員工責任區查詢/修改 (Territories)</h2>

        <!-- 查詢區域 -->
        <div class="mc-query-panel">
            <asp:Label ID="Label1" runat="server" CssClass="fw-bold fs-5">請輸入員工編號：</asp:Label>
            <asp:TextBox ID="TextBox2" runat="server" CssClass="mc-input" placeholder="例如: 1"></asp:TextBox>
            <asp:Button ID="Button1" runat="server" Text="開始查詢" CssClass="mc-btn" />
        </div>

        <!-- 資料表格 -->
        <div class="mc-grid-container">
            <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True" 
                AutoGenerateColumns="False" DataKeyNames="EmployeeID,TerritoryID" 
                DataSourceID="SqlDataSource1" CssClass="mc-table table table-bordered" 
                PagerStyle-CssClass="mc-pager">
                <Columns>
                    <asp:CommandField ShowDeleteButton="True" 
                        ControlStyle-CssClass="mc-btn px-2 py-1 fs-6" SelectText="選取" DeleteText="移除" >
                    
<ControlStyle CssClass="mc-btn px-2 py-1 fs-6"></ControlStyle>
                    </asp:CommandField>
                    
                    <asp:BoundField DataField="EmployeeID" HeaderText="員工 ID" ReadOnly="True" SortExpression="EmployeeID" />
                    
                    <asp:TemplateField HeaderText="區域ID(TerritoryID)">
                        <EditItemTemplate>
                            <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
                        </EditItemTemplate>
                        <ItemTemplate>
                            <asp:Label ID="Label1" runat="server" Text='<%# Bind("TerritoryID") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    
                    <asp:TemplateField HeaderText="責任區域描述 (Territory)" SortExpression="TerritoryID">
                        <EditItemTemplate>
                            <asp:Label ID="Label1" runat="server" Text='<%# Eval("TerritoryID") %>' CssClass="badge bg-dark"></asp:Label>
                        </EditItemTemplate>
                        <ItemTemplate>
                            <asp:DropDownList ID="DropDownList1" runat="server" DataSourceID="SqlDataSource2" DataTextField="TerritoryDescription" DataValueField="TerritoryID" Enabled="False" SelectedValue='<%# Bind("TerritoryID") %>'>
                            </asp:DropDownList>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>

<PagerStyle CssClass="mc-pager"></PagerStyle>
            </asp:GridView>
        </div>

        <div class="mc-grass-line"></div>
    </div>

    <!-- 原始資料來源保留 -->
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:NorthwindConnectionString4 %>" 
        DeleteCommand="DELETE FROM [EmployeeTerritories] WHERE [EmployeeID] = @EmployeeID AND [TerritoryID] = @TerritoryID" 
        InsertCommand="INSERT INTO [EmployeeTerritories] ([EmployeeID], [TerritoryID]) VALUES (@EmployeeID, @TerritoryID)" 
        SelectCommand="SELECT [EmployeeID], [TerritoryID] FROM [EmployeeTerritories] WHERE ([EmployeeID] = @EmployeeID)">
        <DeleteParameters>
            <asp:Parameter Name="EmployeeID" Type="Int32" />
            <asp:Parameter Name="TerritoryID" Type="String" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="EmployeeID" Type="Int32" />
            <asp:Parameter Name="TerritoryID" Type="String" />
        </InsertParameters>
        <SelectParameters>
            <asp:ControlParameter ControlID="TextBox2" Name="EmployeeID" PropertyName="Text" Type="Int32" />
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:NorthwindConnectionString %>" 
        SelectCommand="SELECT [TerritoryID], [TerritoryDescription], [RegionID] FROM [Territories]">
    </asp:SqlDataSource>

</asp:Content>