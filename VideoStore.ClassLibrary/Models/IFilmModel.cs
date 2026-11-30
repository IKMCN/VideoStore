namespace VideoStore.ClassLibrary.Models
{
    public interface IFilmModel
    {
        string Genre { get; set; }
        int Id { get; set; }
        string Rating { get; set; }
        int ReleaseYear { get; set; }
        decimal RentalPrice { get; set; }
        int RunningTimeMins { get; set; }
        string Title { get; set; }
    }
}