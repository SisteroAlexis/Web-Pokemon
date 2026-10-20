<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="UpdatePanel.aspx.cs" Inherits="pokedex_web.UpdatePanel" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="text-center">
        <h1>Update Panel</h1>
    </div>

   

    <%--(Nota mental para futuros formularios: Si en tu Site.Master general ya pusiste un ScriptManager dentro del
    <form runat="server">, las páginas hijas no lo necesitan repetir. Pero si tu Master Page no lo trae, tenés que incluirlo
        obligatoriamente en cada página hija que use UpdatePanel).--%>

    <asp:UpdatePanel runat="server">
        <ContentTemplate>
            <div class="row">
                
                    <div class="col">
                        <asp:Label Text="text un poco mas largo" runat="server" ID="lblTexto" />
                    </div>
                    <div class="col">
                        <asp:TextBox AutoPostBack="true" runat="server" CssClass="form-control" ID="txtNombre" OnTextChanged="txtNombre_TextChanged" />
                    </div>
                    <div class="col">
                        <asp:Button ID="btnAceptar" CssClass="form-control" runat="server" Text="Aceptar" OnClick="btnAceptar_Click" />
                    </div>
                
            </div>
        </ContentTemplate>
    </asp:UpdatePanel>


    <div class="row g-4 mb-5">
        <div class="col-lg-4">
            <div class="card h-100 border-0"
                style="background-color: cornsilk">
                <div class="card-body">
                    <h2 style="text-align: center">Hola</h2>
                    <p>pepepe</p>
                </div>
            </div>
        </div>
        <div class="col-lg-4">
            <div class="card h-100 border-0"
                style="background-color: cornsilk">
                <div class="card-body">
                    <h2 style="text-align: center">Hola</h2>
                    <p>pepepe</p>
                </div>
            </div>
        </div>
        <div class="col-lg-4">
            <div class="card h-100 border-0"
                style="background-color: cornsilk">
                <div class="card-body">
                    <h2 style="text-align: center">Hola</h2>
                    <p>pepepe</p>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
