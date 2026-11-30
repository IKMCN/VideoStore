using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.Text;

namespace VideoStore.ClassLibrary.Models
{
    public class FilmModel : IFilmModel
    {
        public int Id { get; set; }

        [StringLength(200)]
        public required string Title { get; set; }

        [StringLength(50)]
        public required string Genre { get; set; }

        [StringLength(10)]
        public required string Rating { get; set; }

        [Range(1888, 2100)]
        public int ReleaseYear { get; set; }

        [Range(1, 1000)]
        public int RunningTimeMins { get; set; }

        [Range(0.00, 999.99)]
        public decimal RentalPrice { get; set; }
    }
}
