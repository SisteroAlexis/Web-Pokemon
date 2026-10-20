<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Imagen.aspx.cs" Inherits="pokedex_web.Imagen" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<%--  Si agrego la linea de scriptManager da error ya que solo puede existir una linea como esta y esta en la master --%>
  <%--  <asp:ScriptManager runat="server" />--%>
    <asp:UpdatePanel runat="server">
        <ContentTemplate>
            <hr />
            <h3>Imagen rapida</h3>

            <div class="mb-3 row">

                <div class="col-sm-5">
                    <asp:TextBox ID="txtTipo" CssClass="form-control" runat="server" AutoPostBack="true"
                        OnTextChanged="txtTipo_TextChanged" />
                </div>
                <div class="col">
                    <asp:Button ID="btnAceptar" runat="server" Text="Aceptar" CssClass="" OnClick="btnAceptar_Click" />
                </div>
            </div>
            <hr />
            <div class="mb-3 row">
                <asp:Image ID="precarga" ImageUrl="imageurl" runat="server" />
            </div>
        </ContentTemplate>
    </asp:UpdatePanel>


</asp:Content>
