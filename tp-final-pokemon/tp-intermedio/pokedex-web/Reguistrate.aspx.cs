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
    public partial class Reguistrate : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnAceptar_Click(object sender, EventArgs e)
        {
            trainee trainee = new trainee();
            TraineeNegocio negocioTrainee = new TraineeNegocio();
            EmailService email = new EmailService();
            try
            {
                
                
                if (txtPass.Text != txtPass2.Text || (string.IsNullOrWhiteSpace(txtPass.Text)) )
                {
                    throw new Exception("Ingresaste mal tu contraseña");
                }

                trainee.Email = txtEmail.Text;
                trainee.Pass = txtPass.Text;
               
                //negocioTrainee.agregar(trainee);  //este es el que cree yo pero usaremos el creado con maxi
                int id = negocioTrainee.insertarNuevo(trainee);

                email.armarCorreo(trainee.Email.ToString(),"Confirmar la creacion de cuenta","Bienvenid@ a la aplicacion de pokemons");
                email.enviarMail();
                Response.Redirect("~/",false);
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