<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ListaP.aspx.cs" Inherits="pokedex_web.ListaP" %>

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
                                Style="background-color: coral"
                                AutoGenerateColumns="false"
                                runat="server">
                                <Columns>
                                    <asp:BoundField HeaderText="Numero" DataField="Numero" />
                                    <asp:BoundField HeaderText="Nombre" DataField="Nombre" />
                                    <asp:BoundField HeaderText="Descripcion" DataField="Descripcion" />
                                    <asp:BoundField HeaderText="Tipo" DataField="Tipo.Descripcion" />
                                    <asp:BoundField HeaderText="Debilidad" DataField="Debilidad.Descripcion" />
                                </Columns>
                            </asp:GridView>
                        </div>
                    </div>
                </div>

            </div>
        </div>
    </main>


</asp:Content>
