<%@ Page Title="Error" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Error.aspx.cs" Inherits="pokedex_web.Error" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="container py-5">
        <div class="row justify-content-center">
            <div class="col-md-8 col-lg-6 text-center">

                <!-- Tarjeta de Error -->
                <div class="card shadow-lg border-0 rounded-4 overflow-hidden">

                    <!-- Franja superior de advertencia -->
                    <div class="bg-danger text-white py-4">
                        <div class="display-1 fw-bold mb-0">⚠️</div>
                        <h2 class="fw-bold mb-0">¡Hubo un problema!</h2>
                    </div>

                    <!-- Cuerpo con el detalle del mensaje -->
                    <div class="card-body p-4 p-md-5 bg-light">
                        <p class="text-secondary fs-5 mb-4">
                            Ocurrió un error inesperado al procesar tu solicitud.
                        </p>

                        <!-- Contenedor del mensaje dinamico -->
                        <div class="alert alert-danger border-0 shadow-sm text-start rounded-3 mb-4">
                            <strong class="d-block mb-1 text-danger">Detalle del error:</strong>
                            <asp:Label ID="lblMensaje" runat="server" CssClass="text-break font-monospace small" Text="Ocurrió un error general."></asp:Label>
                        </div>

                        <!-- Botones de navegación para volver -->
                        <div class="d-grid gap-2 d-sm-flex justify-content-sm-center">
                            <a href="Default.aspx" class="btn btn-primary btn-lg px-4 fw-semibold shadow-sm">🏠 Volver al Inicio</a>

                            <!-- este 'a' regresa con javascript a la ultima paguina -->
                            <a href="javascript:history.back()" class="btn btn-outline-secondary btn-lg px-4">⬅ Regresar</a>

                            <!-- Botones para Logearse -->
                            <div class="d-grid gap-2 d-sm-flex justify-content-sm-center">
                                <a href="PracticaLog.aspx" class="btn btn-primary btn-lg px-4 fw-semibold shadow-sm">Ingresa</a>
                            </div>
                        </div>
                </div>

            </div>
        </div>
    </div>

</asp:Content>
