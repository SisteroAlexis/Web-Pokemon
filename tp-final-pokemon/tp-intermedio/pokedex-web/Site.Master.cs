using dominio;
using negocio;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace pokedex_web
{
    public partial class Site : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            //valido las paguinas que si se pueden cargar aunque no estes loggeado.
            if (!(this.Page is PracticaLog) && !(this.Page is CartasPoke) && !(this.Page is Default) && !(this.Page is Reguistrate) && !(this.Page is Error))
            //4 por ahora agregar && + page para mas. Agrege la pag de Error

            {   //Validamos que hay un usuario logeado
                if (!(Seguridad.SesionActiva(Session["trainee"])))
                {
                    Response.Redirect("PracticaLog.aspx", false);
                }
            }

            //si hay un usuario logeado, cargo la imagen de perfil
            trainee usuario = (trainee)Session["trainee"];
            if (usuario != null && !string.IsNullOrWhiteSpace(usuario.ImagenPerfil))
            {
                if (!usuario.ImagenPerfil.StartsWith("perfil", StringComparison.OrdinalIgnoreCase))
                {
                    imgPerfil.ImageUrl = usuario.ImagenPerfil;
                }
                else
                {
                    imgPerfil.ImageUrl = "~/Imagenes/" + usuario.ImagenPerfil;
                }

            }
        }

        protected void btnSalir_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Response.Redirect("PracticaLog.aspx");
        }
    }
}