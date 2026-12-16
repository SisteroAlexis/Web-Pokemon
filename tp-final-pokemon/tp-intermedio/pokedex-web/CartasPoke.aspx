<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="CartasPoke.aspx.cs" Inherits="pokedex_web.CartasPoke" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <%-- 
    <header class="row">
        <div class="card-header bg-primary text-white text-center">
            <h1 class="display-3">Pokedex</h1>
            <p class="lead">Llegaste a al mundo pokemon</p>
        </div>
    </header>
    <main class="m-4">
        <div class="row row-cols-1 row-cols-md-3 g-4">
            <%--dentro de <% %> podemos meter todo el C# que queramos--%>

    <%--
            <% foreach (var poke in ListaPokemon)
                { %>




            <div class="col">
                <div class="card h-100"
                    style="background-color: #c1f3f4;">
                    <img src="<%: poke.UrlImagen %>" class="card-img-top" alt="...">
                    <div class="card-body">
                        <h5 class="card-title"><%: poke.Nombre %></h5>
                        <p class="card-text"><%:poke.Descripcion %></p>
                        <hr />
                        <a href="ListaP.aspx?id=<%: poke.Id %>">detalles</a>
                    </div>

                </div>
            </div>

            <%  } %>
        </div>
    </main>
    

   <%-- Lo mismo pero con un repeater--%>
    <%--Es un poco mejor en C# podemos agregar mas botones y mas cconfiguraciones especificas de C#--%>

    <header class="row">
        <div class="card-header bg-primary text-white text-center">
            <h1 class="display-3">Pokedex</h1>
            <p class="lead">Llegaste a al mundo pokemon</p>
        </div>
    </header>

    <section class="m-4">
        <div class="row row-cols-1 row-cols-md-3 g-4">
            <asp:Repeater ID="repRepetidor" runat="server">
                <ItemTemplate>
                    <div class="col">
                        <div class="card h-100"
                            style="background-color: #c1f3f4;">
                            <img src="<%#Eval("UrlImagen") %>" class="card-img-top" alt="...">
                            <div class="card-body">
                                <h5 class="card-title"><%#Eval("Nombre") %></h5>
                                <p class="card-text"><%#Eval("Descripcion") %></p>
                                <hr />
                                <a href="ListaP.aspx?id=<%#Eval("Id") %>">detalles</a>
                          <%--      <asp:Button CssClass="btn btn-primary text-center" Text="ejemplo" runat="server" id="btnEjemplo" 
                                    CommandArgument='<%#Eval("Id")%>' CommandName="PokemonId" OnClick="btnEjemplo_Click" />--%>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </section>
</asp:Content>
