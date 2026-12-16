using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.SessionState;
using System.Web.UI;

namespace pokedex_web
{
    public class Global : System.Web.HttpApplication
    {
        protected void Application_Start(object sender, EventArgs e)
        {

            //ponemos un script para poder validar facilmente algunos campos, es mas practico que hacer validaciones en el back
            //string JQueryVer = "1.11.3";
            //ScriptManager.ScriptResourceMapping.AddDefinition("jquery", new ScriptResourceDefinition
            //{
            //    Path = "~/js/jquery-" + JQueryVer + ".min.js",
            //    DebugPath = "~/js/jquery-" + JQueryVer + ".js",
            //    CdnPath = "http://ajax.aspnetcdn.com/ajax/jQuery/jquery-" + JQueryVer + ".min.js",
            //    CdnDebugPath = "http://ajax.aspnetcdn.com/ajax/jQuery/jquery-" + JQueryVer + ".js",
            //    CdnSupportsSecureConnection = true,
            //    LoadSuccessExpression = "window.jQuery"
            //});  // no estaria funcionando correctamente
        }

        //cualquier erro dentro de la aplicacion, se redirigue a la paguina de error.
        void Applicatio_Error(object sender, EventArgs e)
        { 
            Exception exc = Server.GetLastError();
            Session.Add("Error", exc.ToString());
            //Response.Redirect("Error.aspx",false); // esto conlleva a fallos aveces , por eso se usa Server.Transfer
            Server.Transfer("Error.aspx",true);
        }


    }
}