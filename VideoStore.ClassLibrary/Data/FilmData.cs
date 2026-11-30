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

        public async Task<FilmModel?> CreateFilm(FilmModel film)
        {
            var results = await _db.LoadData<FilmModel, dynamic>(
                "dbo.spFilm_Insert",
                new
                {
                    film.Title,
                    film.Genre,
                    film.Rating,
                    film.ReleaseYear,
                    film.RunningTimeMins,
                    film.RentalPrice
                },
                connectionStringName);

            return results.FirstOrDefault();
        }

        public Task<List<FilmModel>> GetAll() =>
            _db.LoadData<FilmModel, dynamic>("dbo.spFilm_GetAll", new { }, connectionStringName);


        public async Task<FilmModel?> UpdateFilm(FilmModel film)
        {
            var results = await _db.LoadData<FilmModel, dynamic>(
                "dbo.spFilm_Update",
                new
                {
                    film.Id,
                    film.Title,
                    film.Genre,
                    film.Rating,
                    film.ReleaseYear,
                    film.RunningTimeMins,
                    film.RentalPrice
                },
                connectionStringName);

            return results.FirstOrDefault();   // null = no film with that Id
        }

        public async Task<int> DeleteFilm(int filmId)
        {
            var results = await _db.LoadData<int, dynamic>(
                "dbo.spFilm_Delete",
                new { Id = filmId },
                connectionStringName);

            return results.FirstOrDefault();   // 1 deleted, 0 not found, -1 has copies
        }

        public async Task<FilmModel?> GetFilmById(int filmId)
        {
            var results = await _db.LoadData<FilmModel, dynamic>(
                "dbo.spFilm_GetById",
                new { Id = filmId },
                connectionStringName);

            return results.FirstOrDefault();   // null = no film with that Id
        }
    }
}
