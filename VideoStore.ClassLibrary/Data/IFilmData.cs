using VideoStore.ClassLibrary.Models;

namespace VideoStore.ClassLibrary.Data
{
    public interface IFilmData
    {
        Task<FilmModel?> CreateFilm(FilmModel film);
        Task<List<FilmModel>> GetAll();
        Task<FilmModel?> UpdateFilm(FilmModel film);
        Task<int> DeleteFilm(int filmId);
        Task<FilmModel?> GetFilmById(int filmId);
    }
}