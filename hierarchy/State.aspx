<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="State.aspx.cs" Inherits="hierarchy.State" %>

<!DOCTYPE html>


<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">

    <title>State List</title>

    <style>
        body {
            font-family: Arial;
            margin: 30px;
        }

        .grid {
            border-collapse: collapse;
            width: 500px;
        }

        .grid th {
            background-color: #333;
            color: white;
            padding: 10px;
        }

        .grid td {
            padding: 8px;
            border: 1px solid #ccc;
        }
    </style>

</head>

<body>

    <form id="form1" runat="server">

        <h2>State List order by Name</h2>

        <asp:GridView ID="gvState"
            runat="server"
            AutoGenerateColumns="false"
            CssClass="grid">

            <Columns>

                <asp:BoundField
                    DataField="StateID"
                    HeaderText="State ID" />

                <asp:BoundField
                    DataField="Name_E"
                    HeaderText="State Name" />

            </Columns>

        </asp:GridView>

    </form>

</body>
</html>