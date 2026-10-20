<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="NEmails.aspx.cs" Inherits="pokedex_web.NEmails" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
      <div class="container py-5">
          <div class="row justify-content-center">
              <div class="col-md-10 col-lg-8 text-center">

                  <!-- Tarjeta Principal -->
                  <div class="card shadow-lg border-0 rounded-4 overflow-hidden bg-white">
                      
                      <!-- Titulo con Estilo Moderno -->
                      <header class="card-header bg-primary text-white py-4 border-0">
                          <h1 class="h3 fw-bold mb-0">✉️ Enviar Email</h1>
                      </header>

                      <!-- Cuerpo del Formulario -->
                      <section class="card-body p-4 p-md-5 text-start">
                          
                          <!-- Campo Email -->
                          <div class="mb-3">
                              <asp:Label ID="lblEmail" runat="server" Text="Email" CssClass="form-label fw-semibold text-secondary"></asp:Label>
                              <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control form-control-lg shadow-sm" placeholder="correo@ejemplo.com" TextMode="Email"></asp:TextBox>
                          </div>

                          <!-- Campo Usuario -->
                          <div class="mb-3">
                              <asp:Label ID="lblAsunto" runat="server" Text="Asunto" CssClass="form-label fw-semibold text-secondary"></asp:Label>
                              <asp:TextBox ID="txtAsunto" runat="server" CssClass="form-control form-control-lg shadow-sm" placeholder="Asunto"></asp:TextBox>
                          </div>

                          <!-- Campo Mensaje -->
                          <div class="mb-4">
                              <asp:Label ID="lblMensaje" runat="server" Text="Mensaje" CssClass="form-label fw-semibold text-secondary"></asp:Label>
                              <asp:TextBox ID="txtMensaje" runat="server" CssClass="form-control shadow-sm" TextMode="MultiLine" Rows="4" placeholder="Escribe tu mensaje aquí..."></asp:TextBox>
                          </div>

                          <!-- Botón de Envío (Opcional pero necesario para que el form sea funcional) -->
                          <div class="d-grid mt-4">
                              <asp:Button ID="btnEnviar" runat="server" Text="Enviar Mensaje" CssClass="btn btn-primary btn-lg fw-semibold shadow-sm" 
                                  OnClick="btnEnviar_Click"/>
                          </div>
                      </section>

                  </div>
              </div>
          </div>
      </div>
</asp:Content>
