using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using negocio;

namespace pokedex_web
{
    public partial class NEmails : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnEnviar_Click(object sender, EventArgs e)
        {
            //nuevo dato de tipo poo
            EmailService emailService = new EmailService();
            //cargo los datos para enviar el correo
            emailService.armarCorreo(txtEmail.Text,txtAsunto.Text,txtMensaje.Text);
            try
            {
                emailService.enviarMail();
          
            }
            catch (Exception )
            {

                Session.Add("Error","Fallo en el envio del mensaje");
                Response.Redirect("Error.aspx",false);
            }
        }
    }
}