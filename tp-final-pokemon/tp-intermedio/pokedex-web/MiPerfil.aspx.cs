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
         

        }
        protected void btnContadorDemorado_Click(object sender, EventArgs e)
        {
       
        }
    }
}