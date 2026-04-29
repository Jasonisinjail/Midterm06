<%@ Page Title="新增客戶資料" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="CustomerADD.aspx.cs" Inherits="Midterm06.CustomerADD" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <!-- 引入像素字體 -->
    <link href="https://fonts.googleapis.com/css2?family=ZCOOL+KuaiLe&display=swap" rel="stylesheet">

    <style>
        /* Minecraft 核心 UI 主題 */
        :root {
            --mc-green: #55FF55;
            --mc-gui-bg: #C6C6C6;
            --mc-border: #000000;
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
            font-size: 2.5rem;
        }

        /* 仿 GUI 面板 */
        .mc-form-card {
            background-color: var(--mc-gui-bg);
            border: 4px solid var(--mc-border);
            box-shadow: inset -4px -4px 0px #8B8B8B, inset 4px 4px 0px #FFF;
            padding: 25px;
            color: #333;
            margin-bottom: 50px;
        }

        .form-label-mc {
            font-weight: bold;
            margin-bottom: 5px;
            display: block;
            color: #404040;
            font-size: 0.9rem;
        }

        /* 像素輸入框 */
        .mc-input {
            background-color: #000;
            border: 3px solid #8B8B8B;
            color: #FFF;
            padding: 8px;
            width: 100%;
            margin-bottom: 15px;
            font-family: 'Courier New', monospace;
            border-radius: 0;
        }

        /* 下拉選單 */
        .mc-dropdown {
            background-color: #FFF;
            border: 3px solid var(--mc-border);
            padding: 7px;
            width: 100%;
            margin-bottom: 15px;
            border-radius: 0;
        }

        /* 像素按鈕 */
        .mc-btn-action {
            background-color: #707070;
            border: 3px solid var(--mc-border);
            color: white;
            padding: 10px 25px;
            text-shadow: 2px 2px 0px #000;
            cursor: pointer;
            box-shadow: inset -3px -3px 0px #404040, inset 3px 3px 0px #BEBEBE;
            text-decoration: none;
            display: inline-block;
            margin-top: 10px;
        }
        .mc-btn-action:hover {
            background-color: var(--mc-grass);
            color: white;
            box-shadow: inset -3px -3px 0px #2d6123, inset 3px 3px 0px #8ee07d;
        }

        .mc-divider {
            height: 8px;
            background: #555;
            border: 2px solid #000;
            margin: 20px 0;
        }
    </style>

    <div class="container py-4">
        <h2 class="mc-title">⚒️ 客戶基本資料新增</h2>

        <div class="row justify-content-center">
            <div class="col-lg-10">
                <div class="mc-form-card">
                    <asp:FormView ID="FormView1" runat="server" DataKeyNames="CustomerID" DataSourceID="SqlDataSource1" DefaultMode="Insert" Width="100%">
                        
                        <InsertItemTemplate>
                            <div class="row">
                                <!-- 第一欄：基本識別 -->
                                <div class="col-md-6">
                                    <label class="form-label-mc">客戶 ID (CustomerID)</label>
                                    <asp:TextBox ID="CustomerIDTextBox" runat="server" Text='<%# Bind("CustomerID") %>' CssClass="mc-input" MaxLength="5" placeholder="輸入5碼大寫英文" />

                                    <label class="form-label-mc">公司名稱 (CompanyName)</label>
                                    <asp:TextBox ID="CompanyNameTextBox" runat="server" Text='<%# Bind("CompanyName") %>' CssClass="mc-input" />

                                    <label class="form-label-mc">聯絡人 (ContactName)</label>
                                    <asp:TextBox ID="ContactNameTextBox" runat="server" Text='<%# Bind("ContactName") %>' CssClass="mc-input" />

                                    <label class="form-label-mc">聯絡人職稱 (ContactTitle)</label>
                                    <asp:DropDownList ID="DropDownList2" runat="server" DataSourceID="SqlDataSource2" DataTextField="ContactTitle" DataValueField="ContactTitle" SelectedValue='<%# Bind("ContactTitle") %>' CssClass="mc-dropdown" />
                                </div>

                                <!-- 第二欄：地理與聯絡資訊 -->
                                <div class="col-md-6">
                                    <label class="form-label-mc">國家/城市 (Country/City)</label>
                                    <div class="d-flex gap-2">
                                        <asp:TextBox ID="CountryTextBox" runat="server" Text='<%# Bind("Country") %>' CssClass="mc-input" placeholder="國家" />
                                        <asp:TextBox ID="CityTextBox" runat="server" Text='<%# Bind("City") %>' CssClass="mc-input" placeholder="城市" />
                                    </div>

                                    <label class="form-label-mc">行政區/郵編 (Region/Postal)</label>
                                    <div class="d-flex gap-2">
                                        <asp:TextBox ID="RegionTextBox" runat="server" Text='<%# Bind("Region") %>' CssClass="mc-input" placeholder="區域" />
                                        <asp:TextBox ID="PostalCodeTextBox" runat="server" Text='<%# Bind("PostalCode") %>' CssClass="mc-input" placeholder="郵編" />
                                    </div>

                                    <label class="form-label-mc">詳細地址 (Address)</label>
                                    <asp:TextBox ID="AddressTextBox" runat="server" Text='<%# Bind("Address") %>' CssClass="mc-input" />

                                    <label class="form-label-mc">電話/傳真 (Phone/Fax)</label>
                                    <div class="d-flex gap-2">
                                        <asp:TextBox ID="PhoneTextBox" runat="server" Text='<%# Bind("Phone") %>' CssClass="mc-input" placeholder="電話" />
                                        <asp:TextBox ID="FaxTextBox" runat="server" Text='<%# Bind("Fax") %>' CssClass="mc-input" placeholder="傳真" />
                                    </div>
                                </div>
                            </div>

                            <div class="mc-divider"></div>

                            <div class="text-center">
                                <asp:LinkButton ID="InsertButton" runat="server" CommandName="Insert" Text="✔ 新增 (Insert)" CssClass="mc-btn-action" />
                                &nbsp;
                                <asp:LinkButton ID="InsertCancelButton" runat="server" CommandName="Cancel" Text="✖ 取消 (Cancel)" CssClass="mc-btn-action" style="background-color: #A0A0A0;" />
                            </div>
                        </InsertItemTemplate>

                        <ItemTemplate>
                             <!-- 查詢結果的簡化預覽 -->
                            <div class="text-center color-dark">
                                <p>客戶編號: <asp:Label ID="Label2" runat="server" Text='<%# Eval("CustomerID") %>' CssClass="fw-bold" /></p>
                                <p>公司名稱: <asp:Label ID="Label3" runat="server" Text='<%# Bind("CompanyName") %>' /></p>
                                <asp:LinkButton ID="NewButton" runat="server" CommandName="New" Text="繼續新增" CssClass="mc-btn-action" />
                            </div>
                        </ItemTemplate>

                    </asp:FormView>
                </div>
            </div>
        </div>
    </div>

    <!-- SqlDataSource 保留原始邏輯 -->
    <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:NorthwindConnectionString %>" SelectCommand="SELECT ContactTitle FROM Customers GROUP BY ContactTitle"></asp:SqlDataSource>
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:NorthwindConnectionString %>" 
        InsertCommand="INSERT INTO [Customers] ([CustomerID], [CompanyName], [ContactName], [Address], [ContactTitle], [City], [Region], [PostalCode], [Fax], [Phone], [Country]) VALUES (@CustomerID, @CompanyName, @ContactName, @Address, @ContactTitle, @City, @Region, @PostalCode, @Fax, @Phone, @Country)" 
        SelectCommand="SELECT [CustomerID], [CompanyName], [ContactName], [Address], [ContactTitle], [City], [Region], [PostalCode], [Fax], [Phone], [Country] FROM [Customers] WHERE [CustomerID] = @CustomerID">
        <InsertParameters>
            <asp:Parameter Name="CustomerID" Type="String" />
            <asp:Parameter Name="CompanyName" Type="String" />
            <asp:Parameter Name="ContactName" Type="String" />
            <asp:Parameter Name="Address" Type="String" />
            <asp:Parameter Name="ContactTitle" Type="String" />
            <asp:Parameter Name="City" Type="String" />
            <asp:Parameter Name="Region" Type="String" />
            <asp:Parameter Name="PostalCode" Type="String" />
            <asp:Parameter Name="Fax" Type="String" />
            <asp:Parameter Name="Phone" Type="String" />
            <asp:Parameter Name="Country" Type="String" />
        </InsertParameters>
    </asp:SqlDataSource>
</asp:Content>