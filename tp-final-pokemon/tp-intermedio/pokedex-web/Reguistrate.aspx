<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Reguistrate.aspx.cs" Inherits="pokedex_web.Reguistrate" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="container py-5">
        <div class="row justify-content-center">
            <div class="col-md-6 col-lg-4">

                <!-- Tarjeta del Login -->
                <div class="card shadow-lg border-0 rounded-4">
                    <div class="card-body p-4 p-sm-5">

                        <!-- Encabezado  -->
                        <div class="text-center mb-4">
                            <h2 class="fw-bold text-primary mb-1">Reguistrate</h2>
                            <p class="text-muted small">Reguistrate para acceder</p>
                        </div>

                        <!-- Campo Email -->
                        <div class="mb-3">
                            <label class="form-label fw-semibold text-secondary">Email</label>
                            <asp:TextBox ID="txtEmail" placeholder="correo@ejemplo.com" TextMode="Email" runat="server" CssClass="form-control form-control-lg fs-6"></asp:TextBox>
                        </div>

                        <!-- Campo Contraseña -->
                        <div class="mb-4">
                            <label class="form-label fw-semibold text-secondary">Contraseña</label>
                            <asp:TextBox ID="txtPass" TextMode="Password" placeholder="••••••••" runat="server" CssClass="form-control form-control-lg fs-6"></asp:TextBox>
                        </div>

                        <%-- lbl de contraseña incorrecta --%>
                        <div class="mb-3">
                            <asp:Label ID="lblIncorrecta" Visible="false" CssClass="alert alert-danger" runat="server" Text="Label"></asp:Label>
                        </div>
                
                        <!-- Campo RepetirContraseña -->
                        <div class="mb-4">
                            <label class="form-label fw-semibold text-secondary">Repetir contraseña</label>
                            <asp:TextBox ID="txtPass2" TextMode="Password" placeholder="••••••••" runat="server" CssClass="form-control form-control-lg fs-6"></asp:TextBox>
                        </div>

                        <!-- Boton Reguistrase -->
                        <div class="d-grid gap-2">
                            <asp:Button ID="btnAceptar" runat="server" Text="Aceptar" CssClass="btn btn-primary btn-lg fw-semibold shadow-sm" OnClick="btnAceptar_Click" />
                        </div>
                        <br />
                        <!-- Botón Cancelar -->
                        <div class="d-grid gap-2">
                            <asp:Button ID="btnCancelar" runat="server" Text="Cancelar" CssClass="btn btn-warning btn-lg fw-semibold shadow-sm" OnClick="btnCancelar_Click" />
                        </div>
                    </div>
                </div>

            </div>
        </div>
    </div>

</asp:Content>
