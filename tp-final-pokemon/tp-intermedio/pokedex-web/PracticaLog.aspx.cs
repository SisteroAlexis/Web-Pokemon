using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using dominio;
using negocio;

namespace pokedex_web
{
    public partial class PracticaLog : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            
            if(Session["usuario"] == null)
            {

            }
        }

        protected void btnIngresar_Click(object sender, EventArgs e)
        {
            Usuario usuario = new Usuario(txtUser.Text, txtPass.Text);
            UsuarioNegocio negocio = new UsuarioNegocio();
            //este try fue de practica por mi cuenta "funciona" pero le falta logica.
           /* try
            {

                if (negocio.Loguear(usuario))
                {
                    Session.Add("usuario", usuario);
                    Response.Redirect("Logeate.aspx", false);
                    Session.Add("Error", "Te Logeaste bien peroesto esta mal pensado");
                }
                else
                {
                    Session.Add("Error", "user o pass incorrecto");
                    Response.Redirect("Error.aspx", false);
                }
                //throw new Exception("Ocurrio un error forzado por mi"); esto es para probar el manejo de execciones

            }
            catch (Exception ex)
            {

                Session.Add("Error", ex);
                lblError.Text = "⚠️" + ex.Message;
                lblError.Visible = true;
                Response.Redirect("Error.aspx", false);

            } */


            TraineeNegocio TNegocio = new TraineeNegocio();
            trainee trainee = new trainee();
      
            //este try es de maxi y es mejor.
            try
            {
                trainee.Email = txtUser.Text;
                trainee.Pass = txtPass.Text;
                if (TNegocio.Logeo(trainee))
                {
                    Session.Add("trainee", trainee);
                    //si te logeaste correctamente te redirigue a:
                    Response.Redirect("MiPerfil.aspx",false);
                }
                else
                {
                    Session.Add("Error","User o pass incorrecto");
                    Response.Redirect("Error.aspx", false);
                }
                
            }
            catch (Exception ex)
            {

                Session.Add("Error",ex.ToString());
                Response.Redirect("Error.aspx", false);
            }

        }
    }
}