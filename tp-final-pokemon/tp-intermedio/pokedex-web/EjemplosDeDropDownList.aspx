<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="EjemplosDeDropDownList.aspx.cs" Inherits="pokedex_web.EjemplosDeDropDownList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="row">
        <div class="col">
            <h4 class="">DropDownList Estatico</h4>
            <div class="">
                <asp:DropDownList ID="ddlColores" CssClass="btn btn-outline-dark dropdown-toggle" runat="server" Width="181px">
                    <asp:ListItem Text="Rojo" />
                    <asp:ListItem Text="Azul" />
                    <asp:ListItem Text="Amarillo" />
                </asp:DropDownList>
            </div>

        </div>
        <%--Desde base de datos--%>
        <div class="col">
            <h4 class="">DropDownList BD</h4>

            <div class="align-content-center">
                <asp:DropDownList ID="ddlPokemons" CssClass="btn btn-outline-dark dropdown-toggle" runat="server" Width="182px">
                </asp:DropDownList>
            </div>
        </div>
    </div>
    <hr />
    <hr />
    <div class="row">
        <div class="col">
            <p>
                <a href="DDLEnlazados.aspx">DrowDownList Enlazado</a>
            </p>
            <p>
                Sirve para crear desplegables. en donde eleguis un dato del primero y el segundo se precarga con los datos correspondiente.
                Por ejemplo seleccionas una provincia y el segundo viene con las ciudades exclusivas de esa provincia.
            </p>
        </div>
        <div class="col">
            <p>
                <a href="#">DrowDownList Enlazado</a>
            </p>
            <p>
                Lorem, ipsum dolor sit amet consectetur adipisicing elit. Ea atque et minus earum 
                ipsum blanditiis tempora cum expedita cupiditate libero quas, temporibus doloremque
                eligendi labore laudantium sunt beatae hic itaque.
            </p>
        </div>
        <div class="col">
            <p>
                <a href="#">DrowDownList</a>
            </p>
            <p>
                Lorem, ipsum dolor sit amet consectetur adipisicing elit. Ea atque et minus earum 
                ipsum blanditiis tempora cum expedita cupiditate libero quas, temporibus doloremque
                eligendi labore laudantium sunt beatae hic itaque.
            </p>
        </div>
    </div>
</asp:Content>
