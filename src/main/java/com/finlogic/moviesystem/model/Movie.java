package com.finlogic.moviesystem.model;

import lombok.Data;

@Data
public class Movie {

    private Long id;

    private String movieName;

    private String movieCast;

    private String releaseDate;

    private String director;

    private String producer;
}