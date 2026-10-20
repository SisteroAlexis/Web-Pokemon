<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="DesplegablePreSelec.aspx.cs" Inherits="pokedex_web.DesplegablePreSelec" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <hr />
    <h3>Desplegable pre seleccion</h3>

    <div class="mb-3 row">
        <asp:Label Text="ID" CssClass="col-sm-1 col-form-label" runat="server" />
        <div class="col-sm-5">
            <asp:TextBox ID="txtTipo" CssClass="form-control" runat="server" />
        </div>
        <div class="col">
            <asp:Label  runat="server" Text="Tipo pre Seleccion" CssClass="form-label"></asp:Label>
            <asp:DropDownList runat="server" ID="ddlTipo" CssClass="btn btn-outline-danger dropdown-toggle">
            </asp:DropDownList>
        </div>
        <hr />
        <div class="mb-3 row">
            <div class="col">
                <asp:Button ID="btnAceptar" runat="server" Text="Aceptar" CssClass="" OnClick="btnAceptar_Click"  />
            </div>
        </div>
    </div>
</asp:Content>
