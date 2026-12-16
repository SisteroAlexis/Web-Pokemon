<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MiPerfil.aspx.cs" Inherits="pokedex_web.MiPerfil" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .imagen-opciones {
            list-style: none;
            margin-bottom: 0;
            padding-left: 0;
        }

            .imagen-opciones li {
                display: flex;
                align-items: center;
                min-height: 5rem;
            }

            .imagen-opciones input[type="radio"] {
                flex: 0 0 auto;
                margin-right: .5rem;
            }

            .imagen-opciones label {
                margin-bottom: 0;
            }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- Titulo -->
    <header class="pokemon-header shadow-sm mb-4">
        <div class="text-center">
            <h1 class="display-5 fw-bold mb-1">Mi perfil</h1>
            <p class="lead mb-0">Editar tu perfil</p>
        </div>
    </header>


    <!-- Main Contenedor -->
    <main class="container pb-5">
        <asp:UpdatePanel runat="server">
            <ContentTemplate>
                <div class="pokemon-card shadow-lg">

                    <!-- SubTitulo -->
                    <div class="pokemon-card-header">
                        <h2 class="h4 mb-1 fw-bold">Mis datos
                        </h2>

                        <p class="mb-0 text-muted">
                            Completá los campos obligatorios marcados con
                    <span class="campo-obligatorio">*</span>
                        </p>
                    </div>


                    <!-- Body -->
                    <div class="pokemon-card-body">

                        <div class="row g-4">


                            <!-- Coluna formulario -->


                            <div class="col-lg-7">

                                <!-- Id del entrenador -->
                                <div class="mb-3">
                                    <label for="txtId" class="form-label fw-semibold">
                                        Id
                                    </label>
                                    <asp:TextBox
                                        ID="txtId"
                                        CssClass="form-control form-control-lg"
                                        runat="server"
                                        Enabled="false">
                                    </asp:TextBox>
                                </div>

                                <!-- Email -->
                                <div class="mb-3">
                                    <label for="lblEmail" class="form-label fw-semibold">
                                        Email
                            <span class="campo-obligatorio">*</span>
                                    </label>

                                    <asp:TextBox
                                        ID="txtEmail"
                                        CssClass="form-control form-control-lg"
                                        TextMode="Email"
                                        runat="server" Enabled="False">
                                    </asp:TextBox>

                                </div>


                                <!-- Nombre -->
                                <div class="mb-3">
                                    <label for="lblNombre" class="form-label fw-semibold">
                                        Nombre
                                    </label>

                                    <asp:TextBox
                                        ID="txtNombre"
                                        CssClass="form-control form-control-lg"
                                        TextMode="SingleLine"
                                        runat="server">
                                    </asp:TextBox>
                                    <asp:RequiredFieldValidator ErrorMessage="Ingrese un nombre" CssClass="alert" Style="-moz-border-radius-bottomleft: 4px; color: red;" ControlToValidate="txtNombre" runat="server" />
                                </div>

                                <!-- Apellido -->
                                <div class="mb-3">
                                    <label for="lblApellido" class="form-label fw-semibold">
                                        Apellido
                                    </label>

                                    <asp:TextBox
                                        ID="txtApellido"
                                        CssClass="form-control form-control-lg"
                                        TextMode="SingleLine"
                                        runat="server">
                                    </asp:TextBox>


                                    <%--esta bueno para un rango de numeros, creo xD--%>
                                    <%--<asp:RangeValidator ErrorMessage="Fuera de rango" ControlToValidate="txtApellido" runat="server" 
                                        CssClass="alert" Style="-moz-border-radius-bottomleft :4px; color:red;"
                                      type="Double" MinimumValue="0" MaximumValue="256"/>   --%>
                                    <!-- La ultima linea es donde agrego los campos necesarios para que funcione el Range -->
                                    <!-- Range solo permite cargar numeros -->
                                </div>

                                <!-- Fecha de nacimiento -->
                                <div class="mb-3">
                                    <label for="<%= txtFechaNacimiento.ClientID %>" class="form-label fw-semibold">
                                        Fecha de nacimiento
                                    </label>

                                    <asp:TextBox ID="txtFechaNacimiento"
                                        runat="server"
                                        TextMode="Date"
                                        CssClass="form-control form-control-lg">
                                    </asp:TextBox>
                                </div>


                                <%-- Imagen de perfil --%>

                                <div class="mb-4">
                                    <h3 class="h5 fw-bold mb-3">Imagen de perfil</h3>
                                    <div class="row g-3">
                                        <div class="col-md-4">
                                            <asp:RadioButtonList ID="rblImagen" runat="server"
                                                RepeatDirection="Vertical"
                                                RepeatLayout="UnorderedList"
                                                CssClass="imagen-opciones">
                                                <asp:ListItem Text="Subir desde mi equipo" Value="local" Selected="True" />
                                                <asp:ListItem Text="Usar una URL" Value="url" />
                                            </asp:RadioButtonList>
                                        </div>
                                        <div class="col-md-8">
                                            <div class="mb-4">
                                                <%--Imagen local--%>
                                                <asp:Label ID="Label1" runat="server" AssociatedControlID="btn"
                                                    CssClass="form-label fw-semibold" Text="Seleccionar archivo" />
                                                <input class="form-control" runat="server" id="btn" type="file" />
                                            </div>
                                            <div class="mb-3">
                                                <%--Imagen url--%>
                                                <label for="<%= txtImagen.ClientID %>" class="form-label fw-semibold">
                                                    URL de la imagen
                                                </label>
                                                <asp:TextBox ID="txtImagen" CssClass="form-control" runat="server" />
                                                <div class="form-text">Elige una de las dos formas para añadir tu imagen.</div>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <!-- Boton -->
                                <div class="d-flex flex-wrap gap-2">

                                    <asp:Button
                                        ID="btnGuardar"
                                        runat="server"
                                        CssClass="btn btn-pokemon btn-lg px-4"
                                        Text="✓ Guardar"
                                        OnClick="btnGuardar_Click" />

                                    <asp:Button ID="Vista_previa"
                                        runat="server"
                                        Text="Vista previa" CssClass="btn btn-pokemon btn-lg px-4"
                                        OnClientClick="return vistaPreviaPerfil();" />
                                </div>
                                <asp:Label ID="lblError" runat="server" CssClass="text-danger mt-3 d-block" />


                                <%-- btn de prueba con js--%>

                                <asp:Button ID="btnPrue"
                                    runat="server"
                                    Text="Guardar"
                                    CssClass="btn btn-primary"
                                    OnClientClick="return validarFormulario();"
                                    OnClick="btnPrue_Click" />

                                <script>
                                  function validarFormulario() {
                                   var campo = document.getElementById('<%= txtApellido.ClientID %>').value;
                                   if (campo.trim() === "") {
                                    alert("Debes validar");
                                    return false; // Cancela el PostBack y NO entra a btnPrue_Click
                                                                                                     }
                                    return true; // Permite que viaje al servidor y ejecute C#
                                                                                                      }
                               </script>
                            </div>




                            <%--Vistra previa--%>

                            <div class="col-lg-5">

                                <div class="pokemon-preview">

                                    <h3 class="h5 fw-bold text-center mb-3">Vista previa
                                    </h3>
                                    <div class="pokemon-image-container">
                                        <asp:Image ID="imgPre" runat="server"
                                            CssClass="pokemon-preview-image d-none"
                                            AlternateText="Vista previa de la imagen de perfil" />
                                        <asp:Panel ID="panel" runat="server" CssClass="preview-placeholder">
                                            <div class="preview-icon">?</div>
                                            <p class="mb-1 fw-semibold">Sin imagen</p>
                                            <small>La imagen aparecerá acá</small>
                                        </asp:Panel>
                                    </div>

                                    <div class="preview-info">

                                        <span class="badge bg-secondary">Entrenador
                                        </span>
                                        <br />
                                        <asp:Label ID="lblPreNombre" class="mt-3 mb-1" runat="server" Text="Label">
                                    Nombre
                                        </asp:Label>


                                    </div>

                                </div>

                            </div>
                            <%--fin vista previa--%>
                        </div>

                    </div>

                </div>
            </ContentTemplate>
            <Triggers>
                <asp:PostBackTrigger ControlID="btnGuardar" />
            </Triggers>
        </asp:UpdatePanel>
    </main>

    <script type="text/javascript">
        (function () {
            var opcionesImagen = document.getElementById('<%= rblImagen.ClientID %>');
            var archivoImagen = document.getElementById('<%= btn.ClientID %>');
            var urlImagen = document.getElementById('<%= txtImagen.ClientID %>');
            var imagenPreview = document.getElementById('<%= imgPre.ClientID %>');
            var placeholder = document.getElementById('<%= panel.ClientID %>');
            var nombre = document.getElementById('<%= txtNombre.ClientID %>');
    var nombrePreview = document.getElementById('<%= lblPreNombre.ClientID %>');
    var urlImagenLocal = null;

    function actualizarCamposImagen() {
        var seleccionada = opcionesImagen.querySelector('input[type="radio"]:checked');
        archivoImagen.disabled = !seleccionada || seleccionada.value !== "local";
        urlImagen.disabled = !seleccionada || seleccionada.value !== "url";
    }

    function mostrarPlaceholder() {
        imagenPreview.classList.add("d-none");
        placeholder.classList.remove("d-none");
    }

    function mostrarImagen(src) {
        imagenPreview.onerror = mostrarPlaceholder;
        imagenPreview.onload = function () {
            imagenPreview.classList.remove("d-none");
            placeholder.classList.add("d-none");
        };
        imagenPreview.src = src;
    }

    window.vistaPreviaPerfil = function () {
        var seleccionada = opcionesImagen.querySelector('input[type="radio"]:checked');

        if (seleccionada && seleccionada.value === "local") {
            var archivo = archivoImagen.files && archivoImagen.files[0];
            if (archivo) {
                if (archivo.type && archivo.type.indexOf("image/") !== 0) {
                    mostrarPlaceholder();
                    return false;
                }

                if (urlImagenLocal) {
                    URL.revokeObjectURL(urlImagenLocal);
                }
                urlImagenLocal = URL.createObjectURL(archivo);
                mostrarImagen(urlImagenLocal);
            }
        } else if (seleccionada && seleccionada.value === "url") {
            var url = urlImagen.value.trim();
            if (urlImagenLocal) {
                URL.revokeObjectURL(urlImagenLocal);
                urlImagenLocal = null;
            }

            if (url) {
                try {
                    var urlAbsoluta = new URL(url);
                    if (urlAbsoluta.protocol !== "http:" && urlAbsoluta.protocol !== "https:") {
                        mostrarPlaceholder();
                        return false;
                    }
                    mostrarImagen(urlAbsoluta.href);
                } catch (error) {
                    mostrarPlaceholder();
                    return false;
                }
            } else {
                mostrarPlaceholder();
            }
        }

        nombrePreview.textContent = nombre.value.trim() || "Entrenador";
        return false;
    };

    opcionesImagen.addEventListener("change", actualizarCamposImagen);
    actualizarCamposImagen();
})();
</script>

</asp:Content>
