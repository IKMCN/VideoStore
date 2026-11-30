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
        public async Task<ActionResult<List<FilmModel>>> GetAll()
        {
            var films = await _filmData.GetAll();
            return Ok(films);
        }

        // POST /api/films
        [HttpPost]
        public async Task<IActionResult> Insert([FromBody] FilmModel film)
        {
            var created = await _filmData.CreateFilm(film);

            if (created is null)
            {
                return Problem("The film could not be created.");
            }

            return StatusCode(201, created);   // 201 + the new film, with its Id
        }


        [HttpPut("{id}")]
        public async Task<IActionResult> Update(int id, [FromBody] FilmModel film)
        {
            if (id != film.Id)
            {
                return BadRequest("The id in the URL doesn't match the id in the body.");
            }

            var updated = await _filmData.UpdateFilm(film);

            if (updated is null)
            {
                return NotFound();
            }

            return Ok(updated);
        }
    }
}
