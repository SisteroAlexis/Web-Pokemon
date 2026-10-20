<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Logeate.aspx.cs" Inherits="pokedex_web.Logeate" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="container py-5">
        <div class="row justify-content-center">
            <div class="col-md-8 col-lg-6 text-center">

                <!-- Tarjeta  -->
                <%-- Titulo --%>
                <div class="card shadow-lg border-0 rounded-4 overflow-hidden">
                    <header class="card-header display-1 fw-bold mb-0">
                        <h1>Te logeaste correctamente</h1>
                    </header>

                    <%-- Botones --%>
                    <main class="card-body mb-1">
                        <div class="row p-2 g-2 m-2 border-1 justify-content-center ">

                            <div class="">
                                <asp:Button ID="btnTest" runat="server" Text="Ingresar como Test"
                                    class="btn btn-primary btn-lg px-4 fw-semibold shadow-sm" />
                            </div>
                            <br />

                            <%--  Verifico que seas un admin y si lo sos te doy un boton de mas --%>
                            <%if (Session["usuario"]!=null && ((dominio.Usuario)Session["usuario"]).TipoUsuario == dominio.TipoUsuario.ADMIN)
                                {

                                %>
                            <div class="">
                                <asp:Button ID="btnAdmin" runat="server" Text="Ingresar como Admin"
                                    class="btn btn-primary btn-lg px-4 fw-semibold shadow-sm"
                                    OnClick="btnAdmin_Click"/>
                            </div>
                            <% } %>
                        </div>
                    </main>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
