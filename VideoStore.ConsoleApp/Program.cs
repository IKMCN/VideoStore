using Microsoft.Extensions.Configuration;
using VideoStore.ClassLibrary.Databases;
using VideoStore.ClassLibrary.Data;

// 1. Load appsettings.json
IConfiguration config = new ConfigurationBuilder()
    .SetBasePath(Directory.GetCurrentDirectory())
    .AddJsonFile("appsettings.json")
    .Build();

// 2. General database access, given the config
SqlDataAccess db = new SqlDataAccess(config);

// 3. Film-specific methods, given the database access
FilmData filmData = new FilmData(db);

// 4. Use it
var films = filmData.GetAll();

foreach (var film in films)
{
    Console.WriteLine($"{film.Id}: {film.Title}");
}


filmData.CreateFilm("The Matrix", "Action", "R", 1999, 136, 3.99m);
filmData.GetAll();

foreach (var film in films)
{
    Console.WriteLine($"{film.Id}: {film.Title}");
}