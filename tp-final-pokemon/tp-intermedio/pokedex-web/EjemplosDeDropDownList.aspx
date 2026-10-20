<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="EjemplosDeDropDownList.aspx.cs" Inherits="pokedex_web.EjemplosDeDropDownList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<!-- Header Principal -->
<header class="p-5 mb-5 bg-dark text-white rounded-4 shadow-lg border border-secondary">
    <div class="container py-3 text-center">
        <h1 class="display-4 fw-bold text-warning mb-3">DropDownList & UpdatePanel</h1>
        <p class="lead text-light col-md-8 mx-auto">
            Laboratorio de pruebas para dominar la carga de elementos dinámicos, filtros en cascada y actualización asincrónica sin recargar la página.
        </p>
    </div>
</header>

<div class="container my-4">
    
    <!-- Sección de Pruebas / Selectores -->
    <div class="row g-4 mb-5 justify-content-center">
        
        <!-- Tarjeta 1: Estático -->
        <div class="col-md-5">
            <div class="card shadow-sm border-0 h-100 rounded-4 bg-light">
                <div class="card-body p-4 text-center">
                    <h4 class="card-title fw-bold text-primary mb-3">DropDownList Estático</h4>
                    <p class="text-muted small mb-4">Carga valores fijos hardcodeados directamente desde el marcado HTML.</p>
                    
                    <div class="mb-3">
                        <asp:DropDownList ID="ddlColores" CssClass="form-select form-select-lg shadow-sm w-75 mx-auto" runat="server">
                            <asp:ListItem Text="Seleccione un color..." Value="" />
                            <asp:ListItem Text="Rojo" />
                            <asp:ListItem Text="Azul" />
                            <asp:ListItem Text="Amarillo" />
                        </asp:DropDownList>
                    </div>
                </div>

            </div>
        </div>

        <!-- Tarjeta 2: Base de Datos -->
        <div class="col-md-5">
            <div class="card shadow-sm border-0 h-100 rounded-4 bg-light">
                <div class="card-body p-4 text-center">
                    <h4 class="card-title fw-bold text-success mb-3">DropDownList desde Base de Datos</h4>
                    <p class="text-muted small mb-4">Pobla sus elementos dinámicamente consultando registros del servidor.</p>
                    
                    <div class="mb-3">
                        <asp:DropDownList ID="ddlPokemons" CssClass="form-select form-select-lg shadow-sm w-75 mx-auto" runat="server">
                        </asp:DropDownList>
                    </div>
                </div>
            </div>
        </div>

    </div>

    <hr class="text-muted my-5" />

    <!-- Sección de Navegación de Ejemplos -->
    <div class="text-center mb-4">
        <h3 class="fw-bold text-dark">Módulos de Práctica Disponibles</h3>
        <p class="text-muted">Explora cada uno de los componentes desarrollados en el proyecto:</p>
    </div>

    <div class="row row-cols-1 row-cols-md-3 g-4 mb-5">
        
        <!-- Card 1 -->
        <div class="col">
            <div class="card h-100 shadow-sm border-0 rounded-4 transition-hover">
                <div class="card-body d-flex flex-column p-4">
                    <h5 class="card-title fw-bold text-primary">
                        <a href="DDLEnlazados.aspx" class="text-decoration-none stretched-link">DropDownList Enlazados</a>
                    </h5>
                    <p class="card-text text-secondary small mt-2">
                        Desplegables dependientes en cascada. Seleccionas un elemento padre y el hijo se precarga con datos filtrados (ej. Provincias y Ciudades).
                    </p>
                </div>
            </div>
        </div>

        <!-- Card 2 -->
        <div class="col">
            <div class="card h-100 shadow-sm border-0 rounded-4 transition-hover">
                <div class="card-body d-flex flex-column p-4">
                    <h5 class="card-title fw-bold text-primary">
                        <a href="UpdatePanel.aspx" class="text-decoration-none stretched-link">Update Panel</a>
                    </h5>
                    <p class="card-text text-secondary small mt-2">
                        Evita el parpadeo y la recarga total de la página ejecutando eventos de forma asincrónica mediante AJAX de ASP.NET.
                    </p>
                </div>
            </div>
        </div>

        <!-- Card 3 -->
        <div class="col">
            <div class="card h-100 shadow-sm border-0 rounded-4 transition-hover">
                <div class="card-body d-flex flex-column p-4">
                    <h5 class="card-title fw-bold text-primary">
                        <a href="DDLEnlazadoConUpdatePanel.aspx" class="text-decoration-none stretched-link">Combinados (DDL + UpdatePanel)</a>
                    </h5>
                    <p class="card-text text-secondary small mt-2">
                        La fusión perfecta: listas desde base de datos vinculadas entre sí operando de manera fluida y sin refrescar toda la pantalla.
                    </p>
                </div>
            </div>
        </div>

        <!-- Card 4 -->
        <div class="col">
            <div class="card h-100 shadow-sm border-0 rounded-4 transition-hover">
                <div class="card-body d-flex flex-column p-4">
                    <h5 class="card-title fw-bold text-primary">
                        <a href="DesplegablePreSelec.aspx" class="text-decoration-none stretched-link">Preselección de Elementos</a>
                    </h5>
                    <p class="card-text text-secondary small mt-2">
                        Ingreso por ID para autocompletar y posicionar un desplegable en un valor específico de forma automática.
                    </p>
                </div>
            </div>
        </div>

        <!-- Card 5 -->
        <div class="col">
            <div class="card h-100 shadow-sm border-0 rounded-4 transition-hover">
                <div class="card-body d-flex flex-column p-4">
                    <h5 class="card-title fw-bold text-primary">
                        <a href="Imagen.aspx" class="text-decoration-none stretched-link">Selector de Imágenes por URL</a>
                    </h5>
                    <p class="card-text text-secondary small mt-2">
                        Previsualización y validación dinámica de recursos gráficos en tiempo real utilizando componentes asincrónicos.
                    </p>
                </div>
            </div>
        </div>

    </div>

</div>
</asp:Content>
