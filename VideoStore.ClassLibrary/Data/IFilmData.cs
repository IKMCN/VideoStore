using VideoStore.ClassLibrary.Models;

namespace VideoStore.ClassLibrary.Data
{
    public interface IFilmData
    {
        void CreateFilm(FilmModel film);
        List<FilmModel> GetAll();
        FilmModel GetFilm(int id);
        FilmModel GetFilm(string title);
    }
}