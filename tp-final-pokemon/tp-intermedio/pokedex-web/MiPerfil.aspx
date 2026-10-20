<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MiPerfil.aspx.cs" Inherits="pokedex_web.MiPerfil" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h1>Mi perfil</h1>
    <asp:Label ID="lblExperimento" runat="server" Text="Label"></asp:Label>
    <br />
    <asp:Button ID="btnContadorDemorado" OnClick="btnContadorDemorado_Click" runat="server" Text="Button" />
</asp:Content>
