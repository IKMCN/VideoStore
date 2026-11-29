using System;
using System.Collections.Generic;
using System.Text;

namespace VideoStore.ClassLibrary.Models
{
    public class FilmModel
    {
        public int Id { get; set; }
        public required string Title { get; set; }
        public required string Genre { get; set; }
        public required string Rating { get; set; }
        public int ReleaseYear { get; set; }
        public int RunningTimeMins { get; set; }
        public decimal RentalPrice { get; set; }

    }
}
