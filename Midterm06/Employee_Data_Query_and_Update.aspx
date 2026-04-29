<%@ Page Title="員工資料管理系統" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Employee_Data_Query_and_Update.aspx.cs" Inherits="Midterm06.Employee_Data_Query_and_Update" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <link href="https://fonts.googleapis.com/css2?family=ZCOOL+KuaiLe&display=swap" rel="stylesheet">

    <style>
        /* 核心 Minecraft 主題樣式 (與首頁保持一致) */
        :root {
            --mc-green: #55FF55;
            --mc-dirt: #866043;
            --mc-grass: #4AA33B;
            --mc-gui-bg: #C6C6C6; /* 經典選單灰 */
            --mc-border: #000000;
            --mc-btn-hover: #3c8527;
        }

        body {
            background-color: #313131;
            font-family: 'ZCOOL KuaiLe', 'Courier New', cursive;
            color: white;
        }

        .mc-container {
            padding: 30px 15px;
        }

        .mc-title {
            text-shadow: 3px 3px 0px #000;
            color: var(--mc-green);
            text-align: center;
            margin-bottom: 30px;
        }

        /* 查詢區塊樣式 */
        .search-panel {
            background-color: var(--mc-gui-bg);
            border: 4px solid var(--mc-border);
            padding: 20px;
            box-shadow: inset -4px -4px 0px #8B8B8B, inset 4px 4px 0px #FFF;
            margin-bottom: 25px;
            display: flex;
            align-items: center;
            gap: 15px;
            color: #333;
        }

        /* 仿遊戲內輸入框 */
        .mc-textbox {
            background-color: #000;
            border: 3px solid #8B8B8B;
            color: #FFF;
            padding: 8px 12px;
            font-family: 'Courier New', monospace;
        }

        /* 像素風格按鈕 */
        .mc-btn {
            background-color: #707070;
            border: 3px solid var(--mc-border);
            color: white;
            padding: 8px 20px;
            text-shadow: 2px 2px 0px #000;
            transition: all 0.1s;
            cursor: pointer;
            box-shadow: inset -3px -3px 0px #404040, inset 3px 3px 0px #BEBEBE;
        }
        .mc-btn:hover {
            background-color: var(--mc-grass);
            box-shadow: inset -3px -3px 0px #2d6123, inset 3px 3px 0px #8ee07d;
        }

        /* GridView 像素化樣式 */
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
        }
        .mc-table th {
            background-color: #555 !important;
            color: #FFF !important;
            border: 2px solid var(--mc-border) !important;
            padding: 10px;
            text-align: center;
        }
        .mc-table td {
            border: 2px solid #8B8B8B !important;
            padding: 8px;
            background-color: #DEDEDE;
        }
        .mc-table tr:hover td {
            background-color: #FFF;
        }

        /* 分頁樣式 */
        .mc-pager table {
            margin: 10px auto;
        }
        .mc-pager td {
            border: none !important;
            background: none !important;
        }
        .mc-pager a, .mc-pager span {
            background: #707070;
            color: white;
            padding: 5px 10px;
            border: 2px solid #000;
            margin: 0 3px;
        }

        /* 下拉選單 */
        .mc-dropdown {
            background-color: #FFF;
            border: 2px solid #000;
            padding: 4px;
        }
    </style>

    <div class="container mc-container">
        <h2 class="mc-title">⛏ 員工基本資料查詢/修改</h2>

        <div class="search-panel">
            <asp:Label ID="Label1" runat="server" CssClass="fw-bold">查詢員工 ID：</asp:Label>
            <asp:TextBox ID="TextBox1" runat="server" CssClass="mc-textbox" placeholder="輸入編號..."></asp:TextBox>
            <asp:Button ID="Button1" runat="server" Text="開始查詢" CssClass="mc-btn" />
        </div>

        <div class="mc-grid-container">
    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
        DataKeyNames="EmployeeID" DataSourceID="SqlDataSource1" AllowPaging="True" 
        CssClass="mc-table table table-bordered" PagerStyle-CssClass="mc-pager">
        
        <Columns>
            <asp:CommandField ShowEditButton="True" ButtonType="Button" ControlStyle-CssClass="mc-btn" EditText="編輯" UpdateText="更新" CancelText="取消" >
            
<ControlStyle CssClass="mc-btn"></ControlStyle>
            </asp:CommandField>
            
            <asp:BoundField DataField="EmployeeID" HeaderText="編號" InsertVisible="False" ReadOnly="True" SortExpression="EmployeeID" />
            <asp:BoundField DataField="LastName" HeaderText="姓" SortExpression="LastName" />
            <asp:BoundField DataField="FirstName" HeaderText="名" SortExpression="FirstName" />
            <asp:TemplateField HeaderText="職稱" SortExpression="Title">
                <EditItemTemplate>
                    <asp:DropDownList ID="DropDownList3" runat="server" DataSourceID="SqlDataSource3" DataTextField="Title" DataValueField="Title" SelectedValue='<%# Bind("Title") %>'>
                    </asp:DropDownList>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label1" runat="server" Text='<%# Bind("Title") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:BoundField DataField="TitleOfCourtesy" HeaderText="尊稱" SortExpression="TitleOfCourtesy" />
            <asp:BoundField DataField="BirthDate" HeaderText="生日" SortExpression="BirthDate" DataFormatString="{0:yyyy/MM/dd}" />
            <asp:BoundField DataField="HireDate" HeaderText="雇用日期" SortExpression="HireDate" DataFormatString="{0:yyyy/MM/dd}" />
            <asp:BoundField DataField="Address" HeaderText="地址" SortExpression="Address" />
            <asp:BoundField DataField="City" HeaderText="城市" SortExpression="City" />
            <asp:BoundField DataField="Region" HeaderText="區域" SortExpression="Region" />
            <asp:BoundField DataField="PostalCode" HeaderText="郵遞區號" SortExpression="PostalCode" />
            <asp:BoundField DataField="Country" HeaderText="國家" SortExpression="Country" />
            <asp:BoundField DataField="HomePhone" HeaderText="家用電話" SortExpression="HomePhone" />
            <asp:BoundField DataField="Extension" HeaderText="分機" SortExpression="Extension" />
            
            <asp:TemplateField HeaderText="報告對象" SortExpression="ReportsTo">
                <EditItemTemplate>
                    <asp:DropDownList ID="DropDownList2" runat="server" CssClass="mc-dropdown" DataSourceID="SqlDataSource2" DataTextField="LastName" DataValueField="EmployeeID" SelectedValue='<%# Bind("ReportsTo") %>'>
                    </asp:DropDownList>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:DropDownList ID="DropDownList1" runat="server" CssClass="mc-dropdown" DataSourceID="SqlDataSource2" DataTextField="LastName" DataValueField="EmployeeID" Enabled="False" SelectedValue='<%# Bind("ReportsTo") %>'>
                    </asp:DropDownList>
                </ItemTemplate>
            </asp:TemplateField>

            <asp:BoundField DataField="PhotoPath" HeaderText="照片路徑" SortExpression="PhotoPath" />
            <asp:BoundField DataField="Notes" HeaderText="備註" SortExpression="Notes" />
        </Columns>

<PagerStyle CssClass="mc-pager"></PagerStyle>
    </asp:GridView>
</div>

   <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:NorthwindConnectionString %>" SelectCommand="SELECT [EmployeeID], [LastName], [FirstName], [Title], [TitleOfCourtesy], [BirthDate], [Address], [HireDate], [Extension], [HomePhone], [Country], [PostalCode], [Region], [City], [ReportsTo], [PhotoPath], [Notes] FROM [Employees] WHERE ([EmployeeID] = @EmployeeID)" DeleteCommand="DELETE FROM [Employees] WHERE [EmployeeID] = @EmployeeID" InsertCommand="INSERT INTO [Employees] ([LastName], [FirstName], [Title], [TitleOfCourtesy], [BirthDate], [Address], [HireDate], [Extension], [HomePhone], [Country], [PostalCode], [Region], [City], [ReportsTo], [PhotoPath], [Notes]) VALUES (@LastName, @FirstName, @Title, @TitleOfCourtesy, @BirthDate, @Address, @HireDate, @Extension, @HomePhone, @Country, @PostalCode, @Region, @City, @ReportsTo, @PhotoPath, @Notes)" UpdateCommand="UPDATE [Employees] SET [LastName] = @LastName, [FirstName] = @FirstName, [Title] = @Title, [TitleOfCourtesy] = @TitleOfCourtesy, [BirthDate] = @BirthDate, [Address] = @Address, [HireDate] = @HireDate, [Extension] = @Extension, [HomePhone] = @HomePhone, [Country] = @Country, [PostalCode] = @PostalCode, [Region] = @Region, [City] = @City, [ReportsTo] = @ReportsTo, [PhotoPath] = @PhotoPath, [Notes] = @Notes WHERE [EmployeeID] = @EmployeeID">
    <DeleteParameters>
        <asp:Parameter Name="EmployeeID" Type="Int32" />
    </DeleteParameters>
    <InsertParameters>
        <asp:Parameter Name="LastName" Type="String" />
        <asp:Parameter Name="FirstName" Type="String" />
        <asp:Parameter Name="Title" Type="String" />
        <asp:Parameter Name="TitleOfCourtesy" Type="String" />
        <asp:Parameter Name="BirthDate" Type="DateTime" />
        <asp:Parameter Name="Address" Type="String" />
        <asp:Parameter Name="HireDate" Type="DateTime" />
        <asp:Parameter Name="Extension" Type="String" />
        <asp:Parameter Name="HomePhone" Type="String" />
        <asp:Parameter Name="Country" Type="String" />
        <asp:Parameter Name="PostalCode" Type="String" />
        <asp:Parameter Name="Region" Type="String" />
        <asp:Parameter Name="City" Type="String" />
        <asp:Parameter Name="ReportsTo" Type="Int32" />
        <asp:Parameter Name="PhotoPath" Type="String" />
        <asp:Parameter Name="Notes" Type="String" />
    </InsertParameters>
    <SelectParameters>
        <asp:ControlParameter ControlID="TextBox1" Name="EmployeeID" PropertyName="Text" Type="Int32" />
    </SelectParameters>
    <UpdateParameters>
        <asp:Parameter Name="LastName" Type="String" />
        <asp:Parameter Name="FirstName" Type="String" />
        <asp:Parameter Name="Title" Type="String" />
        <asp:Parameter Name="TitleOfCourtesy" Type="String" />
        <asp:Parameter Name="BirthDate" Type="DateTime" />
        <asp:Parameter Name="Address" Type="String" />
        <asp:Parameter Name="HireDate" Type="DateTime" />
        <asp:Parameter Name="Extension" Type="String" />
        <asp:Parameter Name="HomePhone" Type="String" />
        <asp:Parameter Name="Country" Type="String" />
        <asp:Parameter Name="PostalCode" Type="String" />
        <asp:Parameter Name="Region" Type="String" />
        <asp:Parameter Name="City" Type="String" />
        <asp:Parameter Name="ReportsTo" Type="Int32" />
        <asp:Parameter Name="PhotoPath" Type="String" />
        <asp:Parameter Name="Notes" Type="String" />
        <asp:Parameter Name="EmployeeID" Type="Int32" />
    </UpdateParameters>
</asp:SqlDataSource>
        <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:NorthwindConnectionString4 %>" SelectCommand="SELECT Title FROM Employees GROUP BY Title"></asp:SqlDataSource>
<asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:NorthwindConnectionString2 %>" ProviderName="<%$ ConnectionStrings:NorthwindConnectionString2.ProviderName %>" SelectCommand="SELECT [EmployeeID], [LastName], [FirstName] FROM [Employees]"></asp:SqlDataSource>
</div>
</asp:Content>