using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace negocio
{
    public static class Validacion
    {
        public static bool textoVacio(object control) //no esta mal, pero me da problemas 
        {
            if (control is TextBox texto)
            {
                if (string.IsNullOrWhiteSpace(texto.Text)) { return true; }
                else { return false; }
            }
            return false;
        }


        //esta es mi validacion y me gusta mucho mas
        public static bool texto(string tex)
        {
            if (string.IsNullOrWhiteSpace(tex)) return true;
            else return false;
        }

    }
}