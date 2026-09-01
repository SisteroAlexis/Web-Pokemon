
//Prevista js


document.addEventListener("DOMContentLoaded", function () {

    const inputImagen = document.getElementById("<%= txtImagen.ClientID %>");

    const inputNumero = document.getElementById("<%= txtNumero.ClientID %>");

    const imagen = document.getElementById("imgPreview");
    const placeholder = document.getElementById("previewPlaceholder");

    const previewNombre = document.getElementById("previewNombre");
    const previewNumero = document.getElementById("previewNumero");


    // Previsualizacion imagen
    inputImagen.addEventListener("input", function () {

        const url = inputImagen.value.trim();

        if (url === "") {

            imagen.classList.add("d-none");
            placeholder.classList.remove("d-none");

            return;
        }

        imagen.src = url;

    });


    // Fuincion para ver si carga bien
    imagen.addEventListener("load", function () {

        imagen.classList.remove("d-none");
        placeholder.classList.add("d-none");

    });


    // Si carga mal
    imagen.addEventListener("error", function () {

        imagen.classList.add("d-none");
        placeholder.classList.remove("d-none");

    });


    // Previsualizavcion nombre
    inputNombre.addEventListener("input", function () {

        if (inputNombre.value.trim() === "") {
            previewNombre.textContent = "Nuevo Pokémon";
        }
        else {
            previewNombre.textContent = inputNombre.value;
        }

    });


    // pre del numero
    inputNumero.addEventListener("input", function () {

        if (inputNumero.value.trim() === "") {
            previewNumero.textContent = "Número: —";
        }
        else {
            previewNumero.textContent = "Número: #" + inputNumero.value;
        }

    });

});

