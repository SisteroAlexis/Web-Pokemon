<%@ Page Title="Lista de Pokemons" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ListaP.aspx.cs" Inherits="pokedex_web.ListaP" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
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
                                                CommandArgument='<%# Eval("Id") %>'/>
                                            <asp:Label ID="lblModificar" runat="server" Text="✍" onclick="" />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:CommandField HeaderText="Modificar" ShowSelectButton="true" SelectText="☻♥☻" />
                                </Columns>
                            </asp:GridView>
                        </div>
                    </div>
                    <asp:Button ID="btnAgregar" CssClass="btn btn-primary" runat="server" Text="Agregar Pokemon" OnClick="btnAgregar_Click" />
                </div>

            </div>
        </div>
    </main>
    <%--no usar comentarios en un dgv se buggea y genera errores--%>
</asp:Content>
