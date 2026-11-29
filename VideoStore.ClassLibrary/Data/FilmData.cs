using System;
using System.Collections.Generic;
using System.Text;
using VideoStore.ClassLibrary.Databases;
using VideoStore.ClassLibrary.Models;

namespace VideoStore.ClassLibrary.Data
{
    public class FilmData : IFilmData
    {
        private readonly ISqlDataAccess _db;
        private const string connectionStringName = "SqlDb";

        public FilmData(ISqlDataAccess db)
        {
            _db = db;
        }

        public void CreateFilm(FilmModel film)
        //public void CreateFilm(string Title, string Genre, string Rating, int ReleaseYear, int RunningTimeMins, decimal RentalPrice)
        {
            _db.SaveData("dbo.spFilm_Insert",
                             new
                             {
                                 film.Title,
                                 film.Genre,
                                 film.Rating,
                                 film.ReleaseYear,
                                 film.RunningTimeMins,
                                 film.RentalPrice
                             },
                             connectionStringName,
                             true);
        }

        public FilmModel GetFilm(int id)
        {
            var results = _db.LoadData<FilmModel, dynamic>("dbo.spFilms_GetById",
                                                           new { Id = id },
                                                           connectionStringName,
                                                           true);
            return results.FirstOrDefault();
        }

        public FilmModel GetFilm(string title)
        {
            var results = _db.LoadData<FilmModel, dynamic>("dbo.spFilms_GetByTitle",
                                                           new { Title = title },
                                                           connectionStringName,
                                                           true);
            return results.FirstOrDefault();
        }

        public List<FilmModel> GetAll()
        {
            return _db.LoadData<FilmModel, dynamic>("dbo.spFilm_GetAll",
                                                           new { },
                                                           connectionStringName,
                                                           true);

        }

    }
}
