<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.finlogic.moviesystem.model.Movie" %>

<!DOCTYPE html>
<html>

<head>

    <title>Movie List</title>

    <style>

        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
            font-family:Arial,sans-serif;
        }

        body{
            background:#f4f6f9;
            padding:40px;
        }

        .container{
            width:90%;
            margin:auto;
        }

        .title{
            text-align:center;
            margin-bottom:30px;
            color:#333;
        }

        .card{
            background:white;
            padding:25px;
            border-radius:10px;
            box-shadow:0px 2px 10px rgba(0,0,0,0.1);
        }

        table{
            width:100%;
            border-collapse:collapse;
        }

        table thead{
            background:#007bff;
            color:white;
        }

        table th,
        table td{
            padding:12px;
            text-align:center;
            border-bottom:1px solid #ddd;
        }

        table tr:hover{
            background:#f1f1f1;
        }

        .delete-btn{
            background:#dc3545;
            color:white;
            padding:7px 12px;
            border-radius:5px;
            text-decoration:none;
        }

        .delete-btn:hover{
            background:#b02a37;
        }

        .back-btn{
            display:inline-block;
            margin-bottom:20px;
            background:#28a745;
            color:white;
            padding:10px 15px;
            border-radius:5px;
            text-decoration:none;
        }

        .back-btn:hover{
            background:#1e7e34;
        }

    </style>

</head>

<body>

<div class="container">

    <a href="/" class="back-btn">
        ← Add New Movie
    </a>

    <h1 class="title">
        🎬 Movie List
    </h1>

    <div class="card">

        <table>

            <thead>

            <tr>

                <th>ID</th>
                <th>Movie Name</th>
                <th>Movie Cast</th>
                <th>Release Date</th>
                <th>Director</th>
                <th>Producer</th>
                <th>Action</th>

            </tr>

            </thead>

            <tbody>

            <%

                List<Movie> movies =
                        (List<Movie>) request.getAttribute("movies");

                if(movies != null){

                    for(Movie movie : movies){

            %>

            <tr>

                <td><%= movie.getId() %></td>

                <td><%= movie.getMovieName() %></td>

                <td><%= movie.getMovieCast() %></td>

                <td><%= movie.getReleaseDate() %></td>

                <td><%= movie.getDirector() %></td>

                <td><%= movie.getProducer() %></td>

                <td>

                    <a class="delete-btn"
                       href="/delete/<%= movie.getId() %>">

                        Delete

                    </a>

                </td>

            </tr>

            <%
                    }
                }
            %>

            </tbody>

        </table>

    </div>

</div>

</body>

</html>