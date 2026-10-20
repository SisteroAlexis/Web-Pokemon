<%@ Page Title="Lista de Pokemons" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ListaP.aspx.cs" Inherits="pokedex_web.ListaP" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server"></asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <header class="bg-primary text-white py-4 mb-4 shadow-sm rounded-bottom">
        <div class="container text-center">
            <h1 class="display-5 fw-bold mb-0">Pokédex</h1>
            <p class="lead mb-0 text-white-50">Lista general de Pokémon registrados</p>
        </div>
    </header>

    <main class="container mb-5">
        <div class="row justify-content-center">
            <div class="col-lg-12">

                <asp:UpdatePanel runat="server">
                    <ContentTemplate>
                        <div class="card shadow-sm border-2 rounded-3">
                            <div class="card-body p-0">
                                <div class="table-responsive bg-primary">
                                    <asp:GridView
                                        ID="dgvPokemon"
                                        CssClass="table table-dark table-hover align-middle mb-0"
                                        DataKeyNames="Id"
                                        Style="background-color: coral"
                                        AutoGenerateColumns="false"
                                        AllowPaging="True" PageSize="7"
                                        OnPageIndexChanging="dgvPokemon_PageIndexChanging"
                                        OnSelectedIndexChanged="dgvPokemon_SelectedIndexChanged"
                                        runat="server">
                                        <Columns>
                                            <asp:BoundField HeaderText="ID" DataField="Id" />
                                            <asp:BoundField HeaderText="Numero" DataField="Numero" />
                                            <asp:BoundField HeaderText="Nombre" DataField="Nombre" />
                                            <asp:BoundField HeaderText="Descripcion" DataField="Descripcion" />
                                            <asp:BoundField HeaderText="Tipo" DataField="Tipo.Descripcion" />
                                            <asp:BoundField HeaderText="Debilidad" DataField="Debilidad.Descripcion" />
                                            <asp:TemplateField HeaderText="Modificar">
                                                <ItemTemplate>
                                                    <asp:Button ID="btnEdit" runat="server" Text="Edit" OnClick="Button1_Click"
                                                        CommandArgument='<%# Eval("Id") %>' />
                                                    <asp:Label ID="lblModificar" runat="server" Text="✍" />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:CheckBoxField HeaderText="Estado" DataField="Activo" />
                                        </Columns>
                                    </asp:GridView>
                                </div>
                            </div>
                            <asp:Button ID="btnAgregar" CssClass="btn btn-primary" runat="server" Text="Agregar Pokemon" OnClick="btnAgregar_Click" />
                        </div>
                    </ContentTemplate>
                </asp:UpdatePanel>

                <br />

                <%--Filtros--%>
                <div class="card shadow-sm border-0 rounded-3 my-4 bg-light">
                    <div class="card-body p-4">

                        <%--Filtro rápido--%>
                        <div class="row align-items-center mb-4">
                            <div class="col-md-3 col-lg-2">
                                <asp:Label ID="FiltroRapido" CssClass="col-form-label fw-bold text-dark fs-5" runat="server">Filtro rápido</asp:Label>
                            </div>
                            <div class="col-md-6 col-lg-6">
                                <asp:TextBox
                                    AutoPostBack="true"
                                    OnTextChanged="txtFiltroRapido_TextChanged"
                                    ID="txtFiltroRapido"
                                    CssClass="form-control form-control-lg shadow-sm"
                                    placeholder="Buscar por nombre..."
                                    TextMode="SingleLine"
                                    runat="server">
                                </asp:TextBox>
                            </div>

                            <div class="col-md-3 col-lg-4 d-flex align-items-center">
                                <%-- UPDATE PANEL DEL CHECKBOX DE FILTRO AVANZADO --%>
                                <asp:UpdatePanel runat="server" ID="updCheckAvanzado">
                                    <ContentTemplate>
                                        <div class="form-check form-switch pt-2">
                                            <asp:CheckBox ID="ccb"

                                                Text="Filtro Avanzado"
                                                runat="server"
                                                AutoPostBack="true"
                                                OnCheckedChanged="ccb_CheckedChanged" />
                                        </div>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                            </div>
                        </div>

                        <hr class="text-muted my-4" />

                        <%-- UPDATE PANEL DE LOS CAMPOS DEL FILTRO AVANZADO --%>
                        <asp:UpdatePanel runat="server" ID="updFiltroAvanzado">
                            <ContentTemplate>
                                <%-- Usamos la propiedad FiltroAvanzado para evaluar visibilidad --%>
                                <%--Aca lo mejor es usar directamende el check es mucho lio el resto ejemplo:
                                if(updCheckAvanzado.Checked)--%>
                                <% if (FiltroAvanzado)
                                    { %>
                                <%--Filtro avanzado--%>
                                <div class="mb-3">
                                    <h5 class="fw-semibold text-secondary mb-3">Búsqueda Avanzada</h5>
                                    <div class="row g-3">
                                        <div class="col-md-6 col-lg-3">
                                            <asp:Label ID="Campo" CssClass="form-label fw-semibold text-dark" runat="server" Text="Campo"></asp:Label>
                                            <asp:DropDownList ID="ddlCampo" CssClass="form-control" runat="server"
                                                OnSelectedIndexChanged="ddlCampo_SelectedIndexChanged" AutoPostBack="true">
                                                <asp:ListItem Text="Seleccione campo..." Value="" />
                                                <asp:ListItem Text="Nombre" />
                                                <asp:ListItem Text="Tipo" />
                                                <asp:ListItem Text="Numero" />
                                            </asp:DropDownList>
                                        </div>
                                        <div class="col-md-6 col-lg-3">
                                            <asp:Label ID="Criterio" CssClass="form-label fw-semibold text-dark" runat="server" Text="Criterio"></asp:Label>
                                            <asp:DropDownList ID="ddlCriterio" CssClass="form-control" runat="server">
                                            </asp:DropDownList>
                                        </div>
                                        <div class="col-md-6 col-lg-3">
                                            <asp:Label ID="Filtro" CssClass="form-label fw-semibold text-dark" runat="server" Text="Filtro"></asp:Label>
                                            <asp:TextBox ID="txtFiltro" CssClass="form-control" placeholder="Texto a buscar..." runat="server"></asp:TextBox>
                                        </div>
                                        <div class="col-md-6 col-lg-3">
                                            <asp:Label ID="Estado" CssClass="form-label fw-semibold text-dark" runat="server" Text="Estado"></asp:Label>
                                            <asp:DropDownList ID="ddlEstado" CssClass="form-control" runat="server">
                                                <asp:ListItem Text="Activo" />
                                                <asp:ListItem Text="Inactivo" />
                                            </asp:DropDownList>
                                        </div>
                                    </div>
                                </div>

                                <div class="text-end mt-4">
                                    <asp:Button OnClick="btnBuscar_Click"
                                        ID="btnBuscar" runat="server" CssClass="btn btn-primary px-4 shadow-sm fw-semibold" Text="Búsqueda Avanzada" />
                                </div>
                                <% } %>
                            </ContentTemplate>
                        </asp:UpdatePanel>

                    </div>
                </div>
            </div>
        </div>
    </main>
</asp:Content>
