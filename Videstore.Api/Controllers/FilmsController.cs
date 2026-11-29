using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using VideoStore.ClassLibrary.Data;
using VideoStore.ClassLibrary.Models;

namespace Videstore.Api.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class FilmsController : ControllerBase
    {

        private readonly IFilmData _filmData;

        public FilmsController(IFilmData filmData)
        {
            _filmData = filmData;   // handed in by ASP.NET from Program.cs
        }

        // GET /api/films
        [HttpGet]
        public ActionResult<List<FilmModel>> GetAll()
        {
            var films = _filmData.GetAll();
            return Ok(films);       // 200 + JSON list
        }

        // POST /api/films
        [HttpPost]
        public IActionResult Insert([FromBody] FilmModel film)
        {
            _filmData.CreateFilm(film);
            //to be implemented
            //CreatedAtAction(nameof(GetById), new { id }, film);
            return StatusCode(201); // 201 Created
        }
    }
}
