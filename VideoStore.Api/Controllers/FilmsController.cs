using Microsoft.AspNetCore.Mvc;
using VideoStore.ClassLibrary.Data;
using VideoStore.ClassLibrary.Models;

namespace VideoStore.Api.Controllers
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

            return CreatedAtAction(nameof(GetById), new { id = created.Id }, created);   // 201 + Location header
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


        [HttpDelete("{id}")]
        public async Task<IActionResult> Delete(int id)
        {
            int result = await _filmData.DeleteFilm(id);

            return result switch
            {
                1 => NoContent(),                                                      // 204 deleted
                0 => NotFound(),                                                       // 404 no such film
                -1 => Conflict("This film has copies in stock and can't be deleted."),  // 409
                _ => Problem("Unexpected result deleting the film.")
            };
        }

        // GET /api/films/5
        [HttpGet("{id}")]
        public async Task<ActionResult<FilmModel>> GetById(int id)
        {
            var film = await _filmData.GetFilmById(id);

            if (film is null)
            {
                return NotFound();
            }

            return Ok(film);
        }
    }
}
