using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using dominio;
using negocio;

namespace pokedex_web
{
    public partial class Reguistrate : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnAceptar_Click(object sender, EventArgs e)
        {
            trainee trainee = new trainee();
            TraineeNegocio negocioTrainee = new TraineeNegocio();
            /*EmailService email = new EmailService();*/ //no disponible por ahora
            try
            {

                if ((string.IsNullOrWhiteSpace(txtPass.Text)))
                {
                    throw new ConfigurationErrorsException();
                }
                if (txtPass.Text != txtPass2.Text)
                {
                    throw new InvalidOperationException("Ingrese 2 contraseñas iguales");
                }
                trainee.Email = txtEmail.Text;
                trainee.Pass = txtPass.Text;
               
                //negocioTrainee.agregar(trainee);  //este es el que cree yo pero usaremos el creado con maxi

                //nos regresa el ID del trainee
                int id = negocioTrainee.insertarNuevo(trainee);
                trainee.Id = id;
                Session["trainee"] = trainee;

                /*email.armarCorreo(trainee.Email.ToString(),"Confirmar la creacion de cuenta","Bienvenid@ a la aplicacion de pokemons");
                email.enviarMail();*/ //no disponible por ahora
                Response.Redirect("MiPerfil.aspx",false);
            }
            catch (ConfigurationErrorsException)
            {
                lblIncorrecta.Visible = true;
                lblIncorrecta.Text = "No deje la contaseña en blanco";
            }
            catch (InvalidOperationException)
            {
                lblIncorrecta.Visible = true;
                lblIncorrecta.Text = "Las 2 contraseñas tienen que ser iguales";
            }
            catch (Exception ex)
            {

                Session.Add("Error", "Error, los datos Ingresados estan mal. Vuelva a intentar." + "<br /><br />" + "Detales del error: " + "<br />" + ex.ToString());
                Response.Redirect("Error.aspx");
            }
        }

        protected void btnCancelar_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/");
        }
    }
}