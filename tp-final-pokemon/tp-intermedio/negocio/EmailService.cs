using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Mail;
using System.Text;
using System.Threading.Tasks;

namespace negocio
{
    public class EmailService
    {
        //atributos privados que usaremos 
        private MailMessage email;  //son tipos de datos que el mismo c# tiene para administrar el envio de mensajes
        private SmtpClient server;  // lo mismo para clientes


        //datos de nuestra cuenta y administracion de coneccion //tambien es un constructor la clase nace con ciertos datos pre cargados

        public EmailService()
        {
            server = new SmtpClient();
            // ⚠️ IMPORTANTE: Usá acá la Contraseña de Aplicación de 16 caracteres de Google
            server.Credentials = new NetworkCredential("salvadormanavella@gmail.com", "suxy pixv zcml gwhx");
            server.EnableSsl = true;
            server.Port = 587;
            server.Host = "smtp.gmail.com";
            // FUERZA EL PROTOCOLO TLS 1.2 (Evita que Gmail cierre la conexión de transporte)
            ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls12;
        }

        //administracion del mensaje ah enviar
        public void armarCorreo (string emailDestino, string asunto, string cuerpo )
        {
            email = new MailMessage();
            email.From = new MailAddress("Noresponder@pokedexweb.com");
            email.To.Add(emailDestino);
            email.Subject = asunto;
            email.IsBodyHtml = true;
            //  email.Body = "<h1>Reporte de materias a las que se a inscripto</h1> <br>hola te inscribiste bla... blaa";
            email.Body = cuerpo;
        }
        public void enviarMail()
        {
            try
            {
                server.Send(email);
            }
            catch (Exception ex)
            {

                throw ex;
            }
        }
    }
}
