<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="FormularioPokemon.aspx.cs" Inherits="pokedex_web.FormularioPokemon" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <header class="bg-primary text-white py-4 mb-4 shadow-sm rounded-bottom">
        <div class="text-center">
            <h1 class="display-5 fw-bold mb-0">Formulario</h1>
            <p class="lead">Datos de los pokemons</p>
        </div>
    </header>

    <main class="row justify-content-center">
        <div class="col-6">
            <div class="mb-3">
                <label for="txtNombre" class="form-label">Id<span style="color:red">*</span></label>
                <asp:TextBox ID="txtNombre" CssClass="form-control"  TextMode="Password" runat="server"></asp:TextBox>
            </div>
            <div class="mb-3">
                <label for="txtNumero" class="form-label">Numero<span style="color:red">*</span></label>
                <asp:TextBox ID="txtNumero" CssClass="form-control" TextMode="Number" runat="server"></asp:TextBox>
            </div>
            <div class="mb-3">
                <label for="txtDescipcion" class="form-label">Descripcion</label>
                <asp:TextBox ID="txtDescipcion" TextMode="MultiLine" CssClass="form-control" runat="server"></asp:TextBox>
            </div>
            <div class="mb-3">
                <label for="ddlTipo" class="form-label">Tipo<span style="color:red">*</span></label>
                <asp:DropDownList ID="ddlTipo" CssClass="form-select" runat="server"></asp:DropDownList>
            </div>
            <div class="mb-3">
                <label for="ddlDebilidad" class="form-label">Debilidad<span style="color:red">*</span></label>
                <asp:DropDownList ID="ddlDebilidad" CssClass="form-select" runat="server"></asp:DropDownList>
            </div>
            <div class="mb-3">
                <label for="txtImagen" class="form-label">Imagen</label>
                <asp:TextBox ID="txtImagen" CssClass="form-control" runat="server"></asp:TextBox>
            </div>
            <div class="mb-3 justify-content-center">
                <asp:Button ID="aceptar" runat="server" CssClass="btn btn-primary" Text="Aceptar" />
                <a href="ListaP.aspx">Cancelar</a>
            </div>
        </div>
    </main>
</asp:Content>
