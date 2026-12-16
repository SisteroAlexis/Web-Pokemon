<%@ Page Title="Iniciar Sesión" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="PracticaLog.aspx.cs" Inherits="pokedex_web.PracticaLog" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="container py-5">
        <div class="row justify-content-center">
            <div class="col-md-6 col-lg-4">

                <!-- Tarjeta del Login -->
                <div class="card shadow-lg border-0 rounded-4">
                    <div class="card-body p-4 p-sm-5">

                        <!-- Encabezado / Ícono -->
                        <div class="text-center mb-4">
                            <h2 class="fw-bold text-primary mb-1">Bienvenido</h2>
                            <p class="text-muted small">Ingresa tus credenciales para acceder</p>
                        </div>

                        <!-- Campo Usuario -->
                        <div class="mb-3">
                            <label class="form-label fw-semibold text-secondary">Usuario</label>
                            <asp:TextBox ID="txtUser" REQUIRED="" placeholder="Nombre de usuario" runat="server" CssClass="form-control form-control-lg fs-6"></asp:TextBox>
                            <asp:Label ID="lblEUser" runat="server" Text="No deje el campo vacio" CssClass="alert" Style="color: red;" Visible="false"></asp:Label>
                        </div>

                        <!-- Campo Contraseña -->
                        <div class="mb-4">
                            <label class="form-label fw-semibold text-secondary">Contraseña</label>
                            <asp:TextBox ID="txtPass" REQUIRED="" TextMode="Password" placeholder="••••••••" runat="server" CssClass="form-control form-control-lg fs-6"></asp:TextBox>
                            <asp:Label ID="lblEPass" runat="server" Text="no deje el campo vacio" CssClass="alert" Style="color: red;" Visible="false"></asp:Label>
                        </div>

                        <!-- Botón Ingresar -->
                        <div class="d-grid gap-2">
                            <asp:Button ID="btnIngresar" runat="server" Text="Ingresar" CssClass="btn btn-primary btn-lg fw-semibold shadow-sm" OnClick="btnIngresar_Click" />
                        </div>

                        <!-- lbl invisible para tirar erroresde practica -->
                        <div class="mb-4">
                            <asp:Label ID="lblError" runat="server" Text="pepepe" CssClass="alert alert-danger d-block mt-3" Visible="false"></asp:Label>
                        </div>

                        <div class="mb-4">
                            <asp:TextBox ID="txt1" TextMode="Email"
                                CssClass="form-control form-control-lg fs-6"
                                placeholder="Correo@gmail.com" runat="server" REQUIRED=""></asp:TextBox>
                        </div>
                    </div>
                </div>

            </div>
        </div>
    </div>

</asp:Content>
