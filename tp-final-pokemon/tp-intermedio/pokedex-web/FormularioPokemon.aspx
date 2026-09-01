<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="FormularioPokemon.aspx.cs" Inherits="pokedex_web.FormularioPokemon" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- Titulo -->
    <header class="pokemon-header shadow-sm mb-4">
        <div class="text-center">
            <h1 class="display-5 fw-bold mb-1">Formulario Pokémon</h1>
            <p class="lead mb-0">Agregá los datos de un nuevo Pokémon</p>
        </div>
    </header>


    <!-- Main Contenedor -->
    <main class="container pb-5">

        <div class="pokemon-card shadow-lg">

            <!-- SubTitulo -->
            <div class="pokemon-card-header">
                <h2 class="h4 mb-1 fw-bold">Datos del Pokémon
                </h2>

                <p class="mb-0 text-muted">
                    Completá los campos obligatorios marcados con
                    <span class="campo-obligatorio">*</span>
                </p>
            </div>


            <!-- Body -->
            <div class="pokemon-card-body">

                <div class="row g-4">


                    <!-- Coluna -formulario -->


                    <div class="col-lg-7">



                        <!-- Numero -->
                        <div class="mb-3">
                            <label for="= txtNumero" class="form-label fw-semibold">
                                Número
                                <span class="campo-obligatorio">*</span>
                            </label>

                            <asp:TextBox
                                ID="txtNumero"
                                CssClass="form-control form-control-lg"
                                TextMode="Number"
                                runat="server">
                            </asp:TextBox>
                        </div>

                        <!-- Nombre -->
                        <div class="mb-3">
                            <label for="txtNombre.ClientID" class="form-label fw-semibold">
                                Número
                                <span class="campo-obligatorio">*</span>
                            </label>

                            <asp:TextBox
                                ID="txtNombre"
                                CssClass="form-control form-control-lg"
                                TextMode="SingleLine"
                                runat="server">
                            </asp:TextBox>
                        </div>


                        <!-- Descripcion -->
                        <div class="mb-3">
                            <label for="txtDescipcion" class="form-label fw-semibold">
                                Descripción
                            </label>

                            <asp:TextBox
                                ID="txtDescipcion"
                                TextMode="MultiLine"
                                CssClass="form-control"
                                Rows="5"
                                runat="server">
                            </asp:TextBox>
                        </div>


                        <!-- Tipo -->
                        <div class="mb-3">
                            <label for="ddlTipo" class="form-label fw-semibold">
                                Tipo
                                <span class="campo-obligatorio">*</span>
                            </label>

                            <asp:DropDownList
                                ID="ddlTipo"
                                CssClass="form-select form-select-lg"
                                runat="server">
                            </asp:DropDownList>
                        </div>


                        <!-- Debilidad -->
                        <div class="mb-3">
                            <label for="ddlDebilidad" class="form-label fw-semibold">
                                Debilidad
                                <span class="campo-obligatorio">*</span>
                            </label>

                            <asp:DropDownList
                                ID="ddlDebilidad"
                                CssClass="form-select form-select-lg"
                                runat="server">
                            </asp:DropDownList>
                        </div>


                        <!-- Imagen -->
                        <div class="mb-4">
                            <label for="txtImagen" class="form-label fw-semibold">
                                URL de la imagen
                            </label>

                            <asp:TextBox
                                ID="txtImagen"
                                CssClass="form-control"
                                runat="server">
                            </asp:TextBox>

                            <div class="form-text">
                                Pegá la URL de una imagen del Pokémon.
                            </div>
                        </div>


                        <!-- Boton -->
                        <div class="d-flex flex-wrap gap-2">

                            <asp:Button
                                ID="aceptar"
                                runat="server"
                                CssClass="btn btn-pokemon btn-lg px-4"
                                Text="✓ Guardar Pokémon" />

                            <a
                                href="ListaP.aspx"
                                class="btn btn-outline-secondary btn-lg px-4">Cancelar
                            </a>

                        </div>

                    </div>


                    <%--Vistra previa--%>

                    <div class="col-lg-5">

                        <div class="pokemon-preview">

                            <h3 class="h5 fw-bold text-center mb-3">Vista previa
                            </h3>

                            <div class="pokemon-image-container">

                                <img
                                    id="imgPreview"
                                    src=""
                                    alt="Vista previa del Pokémon"
                                    class="pokemon-preview-image d-none" />

                                <div id="previewPlaceholder" class="preview-placeholder">

                                    <div class="preview-icon">
                                        ?
                                    </div>

                                    <p class="mb-1 fw-semibold">
                                        Sin imagen
                                    </p>

                                    <small>La imagen aparecerá acá
                                    </small>

                                </div>

                            </div>

                            <div class="preview-info">

                                <span class="badge bg-secondary">Pokémon
                                </span>

                                <h4 id="previewNombre" class="mt-3 mb-1">Nuevo Pokémon
                                </h4>

                                <p id="previewNumero" class="text-muted mb-0">
                                    Número: ___
                                </p>

                            </div>

                        </div>

                    </div>



                    <%--fin vista previa--%>
                </div>

            </div>

        </div>

    </main>
 

</asp:Content>
