package com.finlogic.moviesystem.repository;

import com.finlogic.moviesystem.model.Movie;
import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class MovieRepository {

    private final JdbcTemplate jdbcTemplate;

    public MovieRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    // INSERT
    public void saveMovie(Movie movie) {

        String sql =
                "INSERT INTO movie(movie_name, movie_cast, release_date, director, producer) VALUES(?,?,?,?,?)";

        jdbcTemplate.update(
                sql,
                movie.getMovieName(),
                movie.getMovieCast(),
                movie.getReleaseDate(),
                movie.getDirector(),
                movie.getProducer()
        );
    }

    // FETCH
    public List<Movie> getAllMovies() {

        String sql = """
                SELECT
                id,
                movie_name AS movieName,
                movie_cast AS movieCast,
                release_date AS releaseDate,
                director,
                producer
                FROM movie
                """;

        return jdbcTemplate.query(
                sql,
                new BeanPropertyRowMapper<>(Movie.class)
        );
    }

    // DELETE
    public void deleteMovie(Long id) {

        String sql =
                "DELETE FROM movie WHERE id=?";

        jdbcTemplate.update(sql, id);
    }
}