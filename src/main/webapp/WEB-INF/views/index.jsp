<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>

<head>

    <title>Movie Management System</title>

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
            width:50%;
            margin:auto;
        }

        .title{
            text-align:center;
            margin-bottom:30px;
            color:#333;
        }

        .card{
            background:white;
            padding:30px;
            border-radius:10px;
            box-shadow:0px 2px 10px rgba(0,0,0,0.1);
        }

        .form-group{
            margin-bottom:20px;
        }

        label{
            display:block;
            margin-bottom:5px;
            font-weight:bold;
        }

        input{
            width:100%;
            padding:10px;
            border:1px solid #ccc;
            border-radius:5px;
        }

        .btn{
            background:#007bff;
            color:white;
            padding:10px 20px;
            border:none;
            border-radius:5px;
            cursor:pointer;
            margin-right:10px;
            text-decoration:none;
        }

        .btn:hover{
            background:#0056b3;
        }

    </style>

</head>

<body>

<div class="container">

    <h1 class="title">
        🎬 Movie Management System
    </h1>

    <div class="card">

        <form action="/saveMovie" method="post">

            <div class="form-group">

                <label>Movie Name</label>

                <input type="text"
                       name="movieName"
                       required>

            </div>

            <div class="form-group">

                <label>Movie Cast</label>

                <input type="text"
                       name="movieCast"
                       required>

            </div>

            <div class="form-group">

                <label>Release Date</label>

                <input type="date"
                       name="releaseDate"
                       required>

            </div>

            <div class="form-group">

                <label>Director</label>

                <input type="text"
                       name="director"
                       required>

            </div>

            <div class="form-group">

                <label>Producer</label>

                <input type="text"
                       name="producer"
                       required>

            </div>

            <button type="submit" class="btn">
                Save Movie
            </button>

            <a href="/movies" class="btn">
                View Movies
            </a>

        </form>

    </div>

</div>

</body>

</html>