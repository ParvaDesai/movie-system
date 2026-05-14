package com.finlogic.moviesystem.service;

import com.finlogic.moviesystem.model.Movie;
import com.finlogic.moviesystem.repository.MovieRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class MovieService {

    private final MovieRepository movieRepository;

    public MovieService(MovieRepository movieRepository) {
        this.movieRepository = movieRepository;
    }

    public void saveMovie(Movie movie) {
        movieRepository.saveMovie(movie);
    }

    public List<Movie> getAllMovies() {
        return movieRepository.getAllMovies();
    }

    public void deleteMovie(Long id) {
        movieRepository.deleteMovie(id);
    }
}