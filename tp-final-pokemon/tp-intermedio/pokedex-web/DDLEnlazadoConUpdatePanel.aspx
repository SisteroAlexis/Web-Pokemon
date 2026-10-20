<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="DDLEnlazadoConUpdatePanel.aspx.cs" Inherits="pokedex_web.DDLEnlazadoConUpdatePanel" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <%-- ¡El ScriptManager es obligatorio y debe ir antes del UpdatePanel! --%>
    <asp:ScriptManager runat="server" />

    <div class="row text-center">
        <h4 class="display-5">DrowDownList Enlazados</h4>
    </div>

    <%--Update panel--%>
    <asp:UpdatePanel runat="server">
        <ContentTemplate>
            <div class="row">
                <div class="col">
                    <label>Tipos</label>
                    <asp:DropDownList ID="ddltipos" runat="server" AutoPostBack="true"
                        OnSelectedIndexChanged="ddltipos_SelectedIndexChanged">
                    </asp:DropDownList>
                </div>
                <%--  OnSelectedIndexChanged="ddltipos_SelectedIndexChanged" creamos un evento de seleccion de items--%>
                <div class="col">
                    <label>pokemons</label>
                    <asp:DropDownList ID="ddlpokemons" runat="server">
                    </asp:DropDownList>
                </div>
            </div>
        </ContentTemplate>
    </asp:UpdatePanel>
</asp:Content>
