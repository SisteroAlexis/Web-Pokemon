using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace dominio
{
   public  class trainee
    {
        public int Id { get; set; }
        private string email;
        public string Email
        { get { return email; }
            set 
            {
                if (value == "pepe@hotmail.com")
                    throw new Exception("No se puede usar ese mail por ser de un genio, tenes que cerrar el estadio");
                else email = value;
            }
        }
        public string Pass { get; set; }
        public string Nombre { get; set; }
        public string Apellido {  get; set; }
        public DateTime? FechaNacimiento { get; set; }
        public string ImagenPerfil {  get; set; }
        public bool Admin {  get; set; }
    }
}
