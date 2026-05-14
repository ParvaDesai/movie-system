package com.finlogic.moviesystem.controller;

import com.finlogic.moviesystem.model.Movie;
import com.finlogic.moviesystem.service.MovieService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class MovieController {

    private final MovieService movieService;

    public MovieController(MovieService movieService) {
        this.movieService = movieService;
    }

    // HOME PAGE
    @GetMapping("/")
    public String home(Model model) {

        model.addAttribute(
                "movies",
                movieService.getAllMovies()
        );

        return "index";
    }

    // SAVE MOVIE
    @PostMapping("/saveMovie")
    public String saveMovie(@ModelAttribute Movie movie) {

        movieService.saveMovie(movie);

        return "redirect:/movies";
    }

    @GetMapping("/movies")
    public String movieList(Model model) {

        model.addAttribute(
                "movies",
                movieService.getAllMovies()
        );

        return "movie-list";
    }
    // DELETE MOVIE
    @GetMapping("/delete/{id}")
    public String deleteMovie(@PathVariable Long id) {

        movieService.deleteMovie(id);

        return "redirect:/movies";
    }
}