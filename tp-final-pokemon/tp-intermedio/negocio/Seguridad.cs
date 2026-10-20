using dominio;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace negocio
{
    public static  class Seguridad
    {
        public static bool SesionActiva (object user)
            {
            trainee trainee = user != null ? (trainee) user : null;
            if (trainee != null && trainee.Id != 0)
            {
                return true;
            }
            return false;
        }

        public static bool EsAdmin (object user)
        {
            trainee trainee = user != null ? (trainee)user : null;

            //como trainee.Admin es bool puedo usarlo para retornar su propio valor y verificar si es true o false  -->
            //parece que no y por ahora me da error
            if ( (trainee == null)   || (trainee.Admin == false) )
            {
                return false;
            }
            return true ;
        }
    }
}
