<%@ Page Title="客戶資料交易中心" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="CustomerQaU.aspx.cs" Inherits="Midterm06.CustomerQaU" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <!-- 引入像素字體 -->
    <link href="https://fonts.googleapis.com/css2?family=ZCOOL+KuaiLe&display=swap" rel="stylesheet">

    <style>
        /* 核心 Minecraft 風格變數 */
        :root {
            --mc-green: #55FF55;
            --mc-gui-bg: #C6C6C6;
            --mc-border: #000000;
            --mc-btn-gray: #707070;
            --mc-grass: #4AA33B;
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
        }

        /* 查詢面板 */
        .search-panel {
            background-color: var(--mc-gui-bg);
            border: 4px solid var(--mc-border);
            box-shadow: inset -4px -4px 0px #8B8B8B, inset 4px 4px 0px #FFF;
            padding: 20px;
            color: #333;
            margin-bottom: 25px;
            display: flex;
            align-items: center;
            gap: 15px;
            justify-content: center;
        }

        .mc-textbox {
            background-color: #000;
            border: 3px solid #8B8B8B;
            color: #FFF;
            padding: 8px 12px;
            font-family: 'Courier New', monospace;
            outline: none;
        }

        .mc-btn {
            background-color: var(--mc-btn-gray);
            border: 3px solid var(--mc-border);
            color: white;
            padding: 8px 20px;
            text-shadow: 2px 2px 0px #000;
            cursor: pointer;
            box-shadow: inset -3px -3px 0px #404040, inset 3px 3px 0px #BEBEBE;
            text-decoration: none;
        }
        .mc-btn:hover {
            background-color: var(--mc-grass);
            box-shadow: inset -3px -3px 0px #2d6123, inset 3px 3px 0px #8ee07d;
        }

        /* GridView 容器 (欄位全開，必須支援橫向捲動) */
        .mc-grid-container {
            overflow-x: auto;
            background-color: var(--mc-gui-bg);
            border: 4px solid var(--mc-border);
            box-shadow: inset -4px -4px 0px #8B8B8B, inset 4px 4px 0px #FFF;
            padding: 10px;
        }

        .mc-table {
            color: #333;
            width: 100%;
            border-collapse: collapse !important;
            background-color: #DEDEDE;
            white-space: nowrap; /* 確保欄位標題不換行 */
        }
        .mc-table th {
            background-color: #555 !important;
            color: #FFF !important;
            border: 2px solid var(--mc-border) !important;
            padding: 12px;
            text-align: center;
        }
        .mc-table td {
            border: 2px solid #8B8B8B !important;
            padding: 10px;
        }
        .mc-table tr:hover td {
            background-color: #FFF;
        }

        .mc-pager a, .mc-pager span {
            background: #707070;
            color: white;
            padding: 5px 10px;
            border: 2px solid #000;
            margin: 0 3px;
            text-decoration: none;
        }
    </style>

    <div class="container py-4">
        <h2 class="mc-title">💼 客戶基本資料查詢/修改</h2>

        <!-- 查詢區 -->
        <div class="search-panel">
            <asp:Label ID="Label1" runat="server" CssClass="fw-bold">查詢 ID：</asp:Label>
            <asp:TextBox ID="TextBox1" runat="server" CssClass="mc-textbox" placeholder="例如: ALFKI"></asp:TextBox>
            <asp:Button ID="Button1" runat="server" Text="開始查詢" CssClass="mc-btn" />
        </div>

        <!-- 顯示/修改區 -->
        <div class="mc-grid-container">
            <asp:GridView ID="GridView1" runat="server" DataSourceID="SqlDataSource1" 
                AutoGenerateColumns="False" DataKeyNames="CustomerID" 
                CssClass="mc-table table table-bordered" 
                PagerStyle-CssClass="mc-pager">
                
                <Columns>
                    <asp:CommandField ShowEditButton="True" ButtonType="Button" 
                        ControlStyle-CssClass="mc-btn" EditText="編輯" UpdateText="儲存" CancelText="取消" />
                    
                    <asp:BoundField DataField="CustomerID" HeaderText="客戶編號" ReadOnly="True" SortExpression="CustomerID" />
                    <asp:BoundField DataField="CompanyName" HeaderText="公司名稱" SortExpression="CompanyName" />
                    <asp:BoundField DataField="ContactName" HeaderText="聯絡人" SortExpression="ContactName" />
                    <asp:BoundField DataField="ContactTitle" HeaderText="職稱" SortExpression="ContactTitle" />
                    <asp:BoundField DataField="Address" HeaderText="地址" SortExpression="Address" />
                    <asp:BoundField DataField="City" HeaderText="城市" SortExpression="City" />
                    <asp:BoundField DataField="Region" HeaderText="行政區 (Region)" SortExpression="Region" />
                    <asp:BoundField DataField="PostalCode" HeaderText="郵遞區號" SortExpression="PostalCode" />
                    <asp:BoundField DataField="Country" HeaderText="國家" SortExpression="Country" />
                    <asp:BoundField DataField="Phone" HeaderText="聯絡電話" SortExpression="Phone" />
                    <asp:BoundField DataField="Fax" HeaderText="傳真號碼" SortExpression="Fax" />
                </Columns>
            </asp:GridView>
        </div>
    </div>

    <!-- SqlDataSource 配置 11 個欄位 -->
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:NorthwindConnectionString %>" 
        DeleteCommand="DELETE FROM [Customers] WHERE [CustomerID] = @CustomerID" 
        InsertCommand="INSERT INTO [Customers] ([CustomerID], [CompanyName], [ContactName], [ContactTitle], [Address], [City], [Region], [PostalCode], [Country], [Phone], [Fax]) VALUES (@CustomerID, @CompanyName, @ContactName, @ContactTitle, @Address, @City, @Region, @PostalCode, @Country, @Phone, @Fax)" 
        SelectCommand="SELECT * FROM [Customers] WHERE ([CustomerID] = @CustomerID)" 
        UpdateCommand="UPDATE [Customers] SET [CompanyName] = @CompanyName, [ContactName] = @ContactName, [ContactTitle] = @ContactTitle, [Address] = @Address, [City] = @City, [Region] = @Region, [PostalCode] = @PostalCode, [Country] = @Country, [Phone] = @Phone, [Fax] = @Fax WHERE [CustomerID] = @CustomerID">
        
        <DeleteParameters>
            <asp:Parameter Name="CustomerID" Type="String" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="CustomerID" Type="String" />
            <asp:Parameter Name="CompanyName" Type="String" />
            <asp:Parameter Name="ContactName" Type="String" />
            <asp:Parameter Name="ContactTitle" Type="String" />
            <asp:Parameter Name="Address" Type="String" />
            <asp:Parameter Name="City" Type="String" />
            <asp:Parameter Name="Region" Type="String" />
            <asp:Parameter Name="PostalCode" Type="String" />
            <asp:Parameter Name="Country" Type="String" />
            <asp:Parameter Name="Phone" Type="String" />
            <asp:Parameter Name="Fax" Type="String" />
        </InsertParameters>
        <SelectParameters>
            <asp:ControlParameter ControlID="TextBox1" Name="CustomerID" PropertyName="Text" Type="String" />
        </SelectParameters>
        <UpdateParameters>
            <asp:Parameter Name="CompanyName" Type="String" />
            <asp:Parameter Name="ContactName" Type="String" />
            <asp:Parameter Name="ContactTitle" Type="String" />
            <asp:Parameter Name="Address" Type="String" />
            <asp:Parameter Name="City" Type="String" />
            <asp:Parameter Name="Region" Type="String" />
            <asp:Parameter Name="PostalCode" Type="String" />
            <asp:Parameter Name="Country" Type="String" />
            <asp:Parameter Name="Phone" Type="String" />
            <asp:Parameter Name="Fax" Type="String" />
            <asp:Parameter Name="CustomerID" Type="String" />
        </UpdateParameters>
    </asp:SqlDataSource>

</asp:Content>