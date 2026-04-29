<%@ Page Title="員工責任區新增" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="EMPTADD.aspx.cs" Inherits="Midterm06.EMPTADD" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <!-- 引用像素字體 -->
    <link href="https://fonts.googleapis.com/css2?family=ZCOOL+KuaiLe&display=swap" rel="stylesheet">

    <style>
        /* 核心 Minecraft 主題樣式 */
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
        }

        /* 小型分配面板 (類似遊戲中的箱子或工作台介面) */
        .mc-add-card {
            background-color: var(--mc-gui-bg);
            border: 4px solid var(--mc-border);
            box-shadow: inset -4px -4px 0px #8B8B8B, inset 4px 4px 0px #FFF;
            padding: 25px;
            color: #333;
            max-width: 500px;
            margin: 0 auto;
        }

        .form-label-mc {
            font-weight: bold;
            margin-bottom: 5px;
            display: block;
            color: #404040;
        }

        /* 像素風格下拉選單 */
        .mc-dropdown {
            background-color: #FFF;
            border: 3px solid var(--mc-border);
            padding: 8px;
            width: 100%;
            margin-bottom: 20px;
            font-family: 'Courier New', monospace;
            cursor: pointer;
        }

        /* 按鈕設計 */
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
            transition: 0.1s;
        }

        .mc-btn-action:hover {
            background-color: var(--mc-grass);
            color: white;
            box-shadow: inset -3px -3px 0px #2d6123, inset 3px 3px 0px #8ee07d;
        }

        .mc-btn-cancel {
            background-color: #A0A0A0;
            box-shadow: inset -3px -3px 0px #606060, inset 3px 3px 0px #D0D0D0;
        }

        .mc-divider {
            height: 4px;
            background: #8B8B8B;
            margin: 15px 0;
            border-bottom: 2px solid #FFF;
        }
    </style>

    <div class="container py-5">
        <h2 class="mc-title">⚔️ 員工責任區新增 (Add Territory)</h2>

        <div class="mc-add-card">
            <asp:FormView ID="FormView1" runat="server" DataKeyNames="EmployeeID,TerritoryID" DataSourceID="SqlDataSource1" DefaultMode="Insert" Width="100%">
                
                <InsertItemTemplate>
                    <label class="form-label-mc">選擇員工 (Employee ID)</label>
                    <asp:DropDownList ID="DropDownList3" runat="server" DataSourceID="SqlDataSource3" 
                        DataTextField="EmployeeID" DataValueField="EmployeeID" 
                        SelectedValue='<%# Bind("EmployeeID") %>' CssClass="mc-dropdown">
                    </asp:DropDownList>

                    <label class="form-label-mc">責任區編號 (Territory ID)</label>
                    <asp:DropDownList ID="DropDownList4" runat="server" DataSourceID="SqlDataSource2" 
                        DataTextField="TerritoryID" DataValueField="TerritoryID" 
                        SelectedValue='<%# Bind("TerritoryID") %>' CssClass="mc-dropdown">
                    </asp:DropDownList>

                    <div class="mc-divider"></div>

                    <div class="text-center mt-3">
                        <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" 
                            Text="確認新增" CssClass="mc-btn-action" />
                        &nbsp;
                        <asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" 
                            Text="取消" CssClass="mc-btn-action mc-btn-cancel" />
                    </div>
                </InsertItemTemplate>

                <ItemTemplate>
                    <div class="text-center">
                        <p class="form-label-mc">當前選中資料：</p>
                        <div class="mb-3">
                            員工: <span class="badge bg-dark"><%# Eval("EmployeeID") %></span> <br />
                            責任區: <span class="badge bg-secondary"><%# Eval("TerritoryID") %></span>
                        </div>
                        <asp:LinkButton ID="NewButton" runat="server" CausesValidation="False" CommandName="New" 
                            Text="新增下一筆" CssClass="mc-btn-action" />
                        &nbsp;
                        <asp:LinkButton ID="DeleteButton" runat="server" CausesValidation="False" CommandName="Delete" 
                            Text="刪除此筆" CssClass="mc-btn-action mc-btn-cancel" />
                    </div>
                </ItemTemplate>

                <EditItemTemplate>
                    <!-- 編輯模式樣式一致化 -->
                    員工 ID: <asp:Label ID="EmployeeIDLabel1" runat="server" Text='<%# Eval("EmployeeID") %>' CssClass="fw-bold" /><br />
                    責任區 ID: <asp:Label ID="TerritoryIDLabel1" runat="server" Text='<%# Eval("TerritoryID") %>' CssClass="fw-bold" /><br />
                    <div class="mt-3">
                        <asp:LinkButton ID="UpdateButton" runat="server" CommandName="Update" Text="更新" CssClass="mc-btn-action" />
                        <asp:LinkButton ID="UpdateCancelButton" runat="server" CommandName="Cancel" Text="返回" CssClass="mc-btn-action mc-btn-cancel" />
                    </div>
                </EditItemTemplate>
            </asp:FormView>
        </div>
    </div>

    <!-- 原始資料來源定義 (保持不變) -->
    <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:NorthwindConnectionString %>" SelectCommand="SELECT TerritoryID FROM Territories GROUP BY TerritoryID ORDER BY TerritoryID DESC;"></asp:SqlDataSource>
    <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:NorthwindConnectionString %>" SelectCommand="SELECT EmployeeID FROM Employees GROUP BY EmployeeID ORDER BY EmployeeID ASC;"></asp:SqlDataSource>
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:NorthwindConnectionString %>" DeleteCommand="DELETE FROM [EmployeeTerritories] WHERE [EmployeeID] = @EmployeeID AND [TerritoryID] = @TerritoryID" InsertCommand="INSERT INTO [EmployeeTerritories] ([EmployeeID], [TerritoryID]) VALUES (@EmployeeID, @TerritoryID)" SelectCommand="SELECT [EmployeeID], [TerritoryID] FROM [EmployeeTerritories]">
        <DeleteParameters>
            <asp:Parameter Name="EmployeeID" Type="Int32" />
            <asp:Parameter Name="TerritoryID" Type="String" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="EmployeeID" Type="Int32" />
            <asp:Parameter Name="TerritoryID" Type="String" />
        </InsertParameters>
    </asp:SqlDataSource>

</asp:Content>