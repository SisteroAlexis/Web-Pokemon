using System;
using System.Collections.Generic;
using System.Linq;
using System.IO;
using System.Drawing.Imaging;
using System.Globalization;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using dominio;
using negocio;

namespace pokedex_web
{
    public partial class MiPerfil : System.Web.UI.Page
    {
        // Experimento con un contador y con un interuptor de tiempo
        /*
        internal int cont
        {
            get
            {
                // Si ya existe en el ViewState lo devuelve, sino arranca en 0
                return ViewState["cont"] != null ? (int)ViewState["cont"] : 0;
            }
            set
            {
                // Cada vez que le asignes un valor, lo guarda en el ViewState
                ViewState["cont"] = value;
            }
        }
        protected void Page_Load(object sender, EventArgs e)
        {
            //experimento de tiempo
            int p = 0;
            do
            {
                p++;
                // Pausa de 1 segundo (1000 ms) en cada iteración
                System.Threading.Thread.Sleep(1000);
            } while (p != 5);
            lblExperimento.Text = p.ToString();
        }

        protected void btnContadorDemorado_Click(object sender, EventArgs e)
        {
            //Pausa el tiempo 2 seg y despues se usal el contador y reescribe el label
            System.Threading.Thread.Sleep(2000);
            cont++;
            lblExperimento.Text = cont.ToString();
        } */

        protected void Page_Load(object sender, EventArgs e)
        {
            trainee usuarioSesion = Session["trainee"] as trainee;
            if (usuarioSesion == null || usuarioSesion.Id <= 0)
            {
                Response.Redirect("~/PracticaLog.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
                return;
            }

            if (!IsPostBack)
            {
                trainee usuario = new TraineeNegocio().ObtenerPorId(usuarioSesion.Id);
                if (usuario == null)
                {
                    //todo esto es un metodo de seguridad, si el usuario no existe en BD
                    //lo saca de la session y lo redirigue a la paguina log
                    Session.Remove("trainee"); //primero remueve el usuario para evitar datos fantasmas
                    Response.Redirect("~/PracticaLog.aspx", false); // redirigue y el false evita una excepcion de ThreadAbortException
                    Context.ApplicationInstance.CompleteRequest(); //completa la solicitud y evita que se ejecute el resto.
                    return; //sale definitivamente del metodo Page_load
                }

                Session["trainee"] = usuario;
                txtId.Text = usuario.Id.ToString();
                txtEmail.Text = usuario.Email ?? string.Empty;
                txtNombre.Text = usuario.Nombre ?? string.Empty;
                txtApellido.Text = usuario.Apellido ?? string.Empty;

                if (usuario.FechaNacimiento.HasValue)
                {
                    txtFechaNacimiento.Text = usuario.FechaNacimiento.Value.ToString("yyyy-MM-dd", CultureInfo.InvariantCulture);
                }

                lblPreNombre.Text = string.IsNullOrWhiteSpace(usuario.Nombre) ? "Entrenador" : usuario.Nombre;
                CargarImagenPerfil(usuario.ImagenPerfil);
            }
        }

        private void CargarImagenPerfil(string imagenPerfil)
        {
            if (string.IsNullOrWhiteSpace(imagenPerfil))
            {
                rblImagen.SelectedValue = "local";
                return;
            }

            Uri url;
            if (EsUrlHttp(imagenPerfil, out url))
            {
                rblImagen.SelectedValue = "url";
                txtImagen.Text = imagenPerfil;
                imgPre.ImageUrl = imagenPerfil;
            }
            else
            {
                string nombreArchivo = Path.GetFileName(imagenPerfil.Replace('\\', '/'));
                if (string.IsNullOrWhiteSpace(nombreArchivo))
                {
                    rblImagen.SelectedValue = "local";
                    return;
                }

                rblImagen.SelectedValue = "local";
                imgPre.ImageUrl = ResolveUrl("~/imagenes/" + nombreArchivo);
            }

            imgPre.CssClass = "pokemon-preview-image";
            panel.CssClass = "preview-placeholder d-none";
        }

        private static bool EsUrlHttp(string valor, out Uri url)
        {
            return Uri.TryCreate(valor, UriKind.Absolute, out url) &&
                (url.Scheme == Uri.UriSchemeHttp || url.Scheme == Uri.UriSchemeHttps);
        }

        private string GuardarImagenSubida(trainee usuario)
        {
            HttpPostedFile archivo = btn.PostedFile;
            if (archivo == null || archivo.ContentLength == 0)
                return null;

            const int tamanoMaximo = 3 * 1024 * 1024;
            if (archivo.ContentLength > tamanoMaximo)
                throw new InvalidOperationException("La imagen no puede superar los 3 MB.");

            string extension = Path.GetExtension(archivo.FileName).ToLowerInvariant();
            Guid formatoEsperado;
            if (extension == ".jpg" || extension == ".jpeg")
                formatoEsperado = ImageFormat.Jpeg.Guid;
            else if (extension == ".png")
                formatoEsperado = ImageFormat.Png.Guid;
            else if (extension == ".gif")
                formatoEsperado = ImageFormat.Gif.Guid;
            else
                throw new InvalidOperationException("Solo se admiten imágenes JPG, PNG o GIF.");

            byte[] contenido;
            using (MemoryStream memoria = new MemoryStream())
            {
                archivo.InputStream.CopyTo(memoria);
                contenido = memoria.ToArray();
            }

            using (MemoryStream flujoImagen = new MemoryStream(contenido))
            using (System.Drawing.Image imagen = System.Drawing.Image.FromStream(flujoImagen, true, true))
            {
                if (imagen.RawFormat.Guid != formatoEsperado || imagen.Width > 8000 || imagen.Height > 8000)
                    throw new InvalidOperationException("El archivo no es una imagen válida o sus dimensiones son demasiado grandes.");
            }

            string nombreArchivo = "perfil-" + usuario.Id + "-" + Guid.NewGuid().ToString("N") + extension;
            string directorio = Server.MapPath("~/imagenes/");
            Directory.CreateDirectory(directorio);
            File.WriteAllBytes(Path.Combine(directorio, nombreArchivo), contenido);
            return nombreArchivo;
        }

        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            Page.Validate(); if (!Page.IsValid) return;
            try
            {
                trainee usuarioSesion = Session["trainee"] as trainee;
                if (usuarioSesion == null || usuarioSesion.Id <= 0)
                    throw new InvalidOperationException("La sesión ha caducado. Vuelve a iniciar sesión.");

                TraineeNegocio negocio = new TraineeNegocio();
                trainee usuario = negocio.ObtenerPorId(usuarioSesion.Id);
                if (usuario == null)
                    throw new InvalidOperationException("No se encontró el perfil que intentas modificar.");

                usuario.Nombre = txtNombre.Text.Trim();
                usuario.Apellido = txtApellido.Text.Trim();

                string fechaIngresada = txtFechaNacimiento.Text.Trim();
                if (string.IsNullOrWhiteSpace(fechaIngresada))
                {
                    usuario.FechaNacimiento = null;
                }
                else
                {
                    DateTime fechaNacimiento;
                    if (!DateTime.TryParseExact(fechaIngresada, "yyyy-MM-dd", CultureInfo.InvariantCulture,
                        DateTimeStyles.None, out fechaNacimiento))
                        throw new InvalidOperationException("Introduce una fecha de nacimiento válida.");

                    if (fechaNacimiento.Date > DateTime.Today || fechaNacimiento < new DateTime(1900, 1, 1) ||
                        fechaNacimiento > new DateTime(2079, 6, 6))
                        throw new InvalidOperationException("La fecha debe estar entre el 01/01/1900 y hoy.");

                    usuario.FechaNacimiento = fechaNacimiento;
                }

                if (rblImagen.SelectedValue == "url")
                {
                    string urlIngresada = txtImagen.Text.Trim();
                    Uri url;
                    if (urlIngresada.Length > 2048 || !EsUrlHttp(urlIngresada, out url))
                        throw new InvalidOperationException("Introduce una URL de imagen válida que use HTTP o HTTPS (máximo 2048 caracteres).");

                    usuario.ImagenPerfil = urlIngresada;
                }
                else if (rblImagen.SelectedValue == "local")
                {
                    string nombreImagen = GuardarImagenSubida(usuario);
                    if (!string.IsNullOrEmpty(nombreImagen))
                        usuario.ImagenPerfil = nombreImagen;
                }
                else
                {
                    throw new InvalidOperationException("Selecciona cómo quieres añadir la imagen.");
                }

                negocio.modificar(usuario);
                Session["trainee"] = usuario;
                Response.Redirect("~/MiPerfil.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
            }
            catch (Exception ex)
            {
                Session["Error"] = "Llena bien todo los campos gil" + ex.ToString();
                Response.Redirect("~/Error.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
            }
        }

        protected void btnPrue_Click(object sender, EventArgs e)
        {
            
        }


        //void page_Error(object sender, EventArgs e)
        //{
        //    Exception exc = Server.GetLastError();
        //    lblError.Text = "Ocurrió un error al guardar el perfil: " + exc.Message;
        //}

        //no esta funcionando muy bien tengo que resincribir esto entendiendolo

    }
}