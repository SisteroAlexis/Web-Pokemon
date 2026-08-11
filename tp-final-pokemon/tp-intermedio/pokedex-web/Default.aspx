<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="pokedex_web.Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="p-5 mb-4 bg-primary text-white rounded-3 shadow">
        <div class="container-fluid py-3">
            <h1 class="display-4 fw-bold">¡Bienvenido al Mundo Pokémon!</h1>
            <p class="col-md-8 fs-4">
                Explora el fascinante universo habitado por criaturas con habilidades extraordinarias. Conoce más sobre las regiones, los tipos y prepárate para tu viaje como entrenador.
           
            </p>
        </div>
    </div>

    <div class="row g-4 mb-5">

        <div class="col-md-4">
            <div class="card h-100 shadow-sm border-0">
                <div class="card-body"
                    style="background-color: #0f172a; color: #ffffff;">
                    <h2 class="h4 card-title text-primary">¿Qué es un Pokémon?</h2>
                    <p class="card-text">
                        Los Pokémon son criaturas singulares que conviven con los humanos. Poseen diversos atributos, tamaños y personalidades. Algunos habitan en la naturaleza salvaje, mientras que otros forman lazos indestructibles con sus Entrenadores.
                   
                    </p>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card h-100 shadow-sm border-0">
                <div class="card-body"
                    style="background-color: #ffffffd9;  color: #0f172a">
                    <h2 class="h4 card-title text-success">Tipos y Naturalezas</h2>
                    <p class="card-text">
                        Cada Pokémon pertenece a uno o dos tipos elementales (Fuego, Agua, Planta, Eléctrico, entre otros). Estas afinidades definen sus fortalezas y debilidades durante los combates estratégicos.
                   
                    </p>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card h-100 shadow-sm border-0">
                <div class="card-body"
                    style="background-color: #0f172a; color: #ffffff;">
                    <h2 class="h4 card-title text-danger">Regiones y Desafíos</h2>
                    <p class="card-text">
                        Desde Kanto hasta Paldea, el mundo Pokémon se divide en vastas regiones. En cada una encontrarás Gimnasios, la Liga Pokémon y ecosistemas únicos por descubrir.
                   
                    </p>
                </div>
            </div>
        </div>

    </div>

    <div class="row">
        <div class="col-12">
            <div class="card bg-danger-subtle border-light p-4 text-center shadow-sm">
                <h3 class="mb-3">¿Listo para comenzar tu PokéDex?</h3>
                <p class="text-muted">
                    <a href="ListaP.aspx">lista completa de Pokémon registrados en nuestra base de datos.</a>
               
                </p>
            </div>
        </div>
    </div>
</asp:Content>
