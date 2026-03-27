<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.mycompany.movieticketbookingsystem.util.DBConnection" %>
<!DOCTYPE html>
<html>
<head>
    <title>Movies - BookMyMovie</title>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <%
    try {
        Connection con = DBConnection.getConnection();
        Statement stmt = con.createStatement();
        stmt.executeUpdate("INSERT INTO movies (id, movie_name) VALUES (1, 'Dune: Part Two') ON DUPLICATE KEY UPDATE movie_name='Dune: Part Two'");
        stmt.executeUpdate("INSERT INTO movies (id, movie_name) VALUES (2, 'Oppenheimer') ON DUPLICATE KEY UPDATE movie_name='Oppenheimer'");
        stmt.executeUpdate("INSERT INTO movies (id, movie_name) VALUES (3, 'Spider-Man: Across the Spider-Verse') ON DUPLICATE KEY UPDATE movie_name='Spider-Man: Across the Spider-Verse'");
        stmt.executeUpdate("INSERT INTO movies (id, movie_name) VALUES (4, 'Inception') ON DUPLICATE KEY UPDATE movie_name='Inception'");
        stmt.executeUpdate("INSERT INTO movies (id, movie_name) VALUES (5, 'Interstellar') ON DUPLICATE KEY UPDATE movie_name='Interstellar'");
        stmt.executeUpdate("INSERT INTO movies (id, movie_name) VALUES (6, 'John Wick: Chapter 4') ON DUPLICATE KEY UPDATE movie_name='John Wick: Chapter 4'");
        stmt.executeUpdate("INSERT INTO movies (id, movie_name) VALUES (7, 'The Batman') ON DUPLICATE KEY UPDATE movie_name='The Batman'");
        stmt.executeUpdate("INSERT INTO movies (id, movie_name) VALUES (8, 'Avatar: The Way of Water') ON DUPLICATE KEY UPDATE movie_name='Avatar: The Way of Water'");
        stmt.executeUpdate("INSERT INTO movies (id, movie_name) VALUES (9, 'The Dark Knight') ON DUPLICATE KEY UPDATE movie_name='The Dark Knight'");
    } catch(Exception e) {}
    %>
    <div class="navbar">
        <div class="brand">🎬 BookMyMovie</div>
        <div class="nav-links">
            <a href="home.jsp">Home</a>
            <a href="movies.jsp">Movies</a>
            <a href="mybookings.jsp">Bookings</a>
            <a href="profile.jsp">Profile</a>
            <a href="about.jsp">About</a>
        </div>
    </div>

    <div class="container" style="animation: fadeUp 0.8s ease-out; padding-top: 40px;">
        <h2 style="font-size: 42px; font-weight: 800; margin-bottom: 20px;">Now <span class="accent">Showing</span></h2>
        <p style="color: var(--text-secondary); font-size: 18px; margin-bottom: 40px;">Select a movie to reserve your prime seats in IMAX.</p>
        
        <div class="movies">
            <div class="movie-card" onclick="location.href='booking.jsp?movieId=1';">
                <img src="https://m.media-amazon.com/images/M/MV5BN2QyZGU4ZDctOWMzMy00NTc5LThlOGYtNjNhM2Y1ZGU3MGQxXkEyXkFqcGdeQXVyMDM2NDM2MQ@@._V1_FMjpg_UX1000_.jpg" alt="Dune 2">
                <div class="movie-info">
                    <h3 style="font-size: 24px; font-weight: 800; margin-bottom: 5px; color: #fff;">Dune: Part Two</h3>
                    <p style="color: var(--accent-1); font-size: 14px; font-weight: 600; margin-bottom: 20px;">Action, Sci-Fi • 2h 46m</p>
                    <button class="btn" style="width: 100%;">Get Tickets</button>
                </div>
            </div>

            <div class="movie-card" onclick="location.href='booking.jsp?movieId=2';">
                <img src="https://image.tmdb.org/t/p/w500/8Gxv8gSFCU0XGDykEGv7zR1n2ua.jpg" alt="Oppenheimer">
                <div class="movie-info">
                    <h3 style="font-size: 24px; font-weight: 800; margin-bottom: 5px; color: #fff;">Oppenheimer</h3>
                    <p style="color: var(--accent-1); font-size: 14px; font-weight: 600; margin-bottom: 20px;">Biography, Drama • 3h 0m</p>
                    <button class="btn" style="width: 100%;">Get Tickets</button>
                </div>
            </div>

            <div class="movie-card" onclick="location.href='booking.jsp?movieId=3';">
                <img src="https://image.tmdb.org/t/p/w500/8Vt6mWEReuy4Of61Lnj5Xj704m8.jpg" alt="Spider-Man">
                <div class="movie-info">
                    <h3 style="font-size: 24px; font-weight: 800; margin-bottom: 5px; color: #fff;">Spider-Verse</h3>
                    <p style="color: var(--accent-1); font-size: 14px; font-weight: 600; margin-bottom: 20px;">Animation, Action • 2h 20m</p>
                    <button class="btn" style="width: 100%;">Get Tickets</button>
                </div>
            </div>

            <div class="movie-card" onclick="location.href='booking.jsp?movieId=4';">
                <img src="https://image.tmdb.org/t/p/w500/9gk7adHYeDvHkCSEqAvQNLV5Uge.jpg" alt="Inception">
                <div class="movie-info">
                    <h3 style="font-size: 24px; font-weight: 800; margin-bottom: 5px; color: #fff;">Inception</h3>
                    <p style="color: var(--accent-1); font-size: 14px; font-weight: 600; margin-bottom: 20px;">Action, Mystery • 2h 28m</p>
                    <button class="btn" style="width: 100%;">Get Tickets</button>
                </div>
            </div>
            
            <div class="movie-card" onclick="location.href='booking.jsp?movieId=5';">
                <img src="https://m.media-amazon.com/images/M/MV5BZjdkOTU3MDMtYThoMS00YjVjLTgwMWQtMzVmZDk4NWQ1ZjBkXkEyXkFqcGdeQXVyMTMzNDExODE5._V1_FMjpg_UX1000_.jpg" alt="Interstellar">
                <div class="movie-info">
                    <h3 style="font-size: 24px; font-weight: 800; margin-bottom: 5px; color: #fff;">Interstellar</h3>
                    <p style="color: var(--accent-1); font-size: 14px; font-weight: 600; margin-bottom: 20px;">Sci-Fi, Adventure • 2h 49m</p>
                    <button class="btn" style="width: 100%;">Get Tickets</button>
                </div>
            </div>

            <div class="movie-card" onclick="location.href='booking.jsp?movieId=6';">
                <img src="https://m.media-amazon.com/images/M/MV5BMDExZGMyOTMtMDgycedkOC00MjIyLTk5ZGMtOTdkNDcxZmViNzZlXkEyXkFqcGdeQXVyNTA3MTU2MjI@._V1_FMjpg_UX1000_.jpg" alt="John Wick 4">
                <div class="movie-info">
                    <h3 style="font-size: 24px; font-weight: 800; margin-bottom: 5px; color: #fff;">John Wick: Chapter 4</h3>
                    <p style="color: var(--accent-1); font-size: 14px; font-weight: 600; margin-bottom: 20px;">Action, Thriller • 2h 49m</p>
                    <button class="btn" style="width: 100%;">Get Tickets</button>
                </div>
            </div>

            <div class="movie-card" onclick="location.href='booking.jsp?movieId=7';">
                <img src="https://m.media-amazon.com/images/M/MV5BMDdmMTBiNTYtMDIzNi00NGVlLWIzMDYtZTk3MTQ3NGQxZGEwXkEyXkFqcGdeQXVyMzMwOTU5MDk@._V1_FMjpg_UX1000_.jpg" alt="The Batman">
                <div class="movie-info">
                    <h3 style="font-size: 24px; font-weight: 800; margin-bottom: 5px; color: #fff;">The Batman</h3>
                    <p style="color: var(--accent-1); font-size: 14px; font-weight: 600; margin-bottom: 20px;">Action, Crime • 2h 56m</p>
                    <button class="btn" style="width: 100%;">Get Tickets</button>
                </div>
            </div>

            <div class="movie-card" onclick="location.href='booking.jsp?movieId=8';">
                <img src="https://m.media-amazon.com/images/M/MV5BYjhiNjBlODctY2ZiOC00YjVlLWFlNzAtNTVhNzM1YjI1NzMxXkEyXkFqcGdeQXVyMjQxNTE1MDA@._V1_FMjpg_UX1000_.jpg" alt="Avatar The Way of Water">
                <div class="movie-info">
                    <h3 style="font-size: 24px; font-weight: 800; margin-bottom: 5px; color: #fff;">Avatar</h3>
                    <p style="color: var(--accent-1); font-size: 14px; font-weight: 600; margin-bottom: 20px;">Sci-Fi, Adventure • 3h 12m</p>
                    <button class="btn" style="width: 100%;">Get Tickets</button>
                </div>
            </div>

            <div class="movie-card" onclick="location.href='booking.jsp?movieId=9';">
                <img src="https://m.media-amazon.com/images/M/MV5BMTMxNTMwODM0NF5BMl5BanBnXkFtZTcwODAyMTk2Mw@@._V1_FMjpg_UX1000_.jpg" alt="The Dark Knight">
                <div class="movie-info">
                    <h3 style="font-size: 24px; font-weight: 800; margin-bottom: 5px; color: #fff;">The Dark Knight</h3>
                    <p style="color: var(--accent-1); font-size: 14px; font-weight: 600; margin-bottom: 20px;">Action, Crime • 2h 32m</p>
                    <button class="btn" style="width: 100%;">Get Tickets</button>
                </div>
            </div>

        </div>
    </div>
</body>
</html>
