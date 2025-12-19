using Microsoft.AspNetCore.Mvc.ModelBinding;

namespace POOII_ES_ESCOBEDO.Models
{
    public class Producto
    {
        public int IdProducto { get; set; }
        public string Nombre { get; set; }
        public decimal Precio { get; set; }
        public int Stock { get; set; }
        public int IdCategoria { get; set; }
        [BindNever]
        public string? nomCate { get; set; }
    }
}
