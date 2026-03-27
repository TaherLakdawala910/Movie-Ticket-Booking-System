<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.mycompany.movieticketbookingsystem.util.DBConnection" %>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <title>Select Seats - BookMyMovie</title>
</head>
<body>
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
        <%
        String movieId = request.getParameter("movieId");
        String movieName = "Select a Movie";
        if(movieId != null && !movieId.trim().isEmpty()) {
            try {
                Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement("SELECT * FROM movies WHERE id=?");
                ps.setInt(1, Integer.parseInt(movieId));
                ResultSet rs = ps.executeQuery();
                if(rs.next()){ movieName = rs.getString("movie_name"); }
            } catch(Exception e) {}
        }
        %>
        
        <div style="text-align: center; margin-bottom: 50px;">
            <h2 style="font-size: 36px; font-weight: 800; margin-bottom: 5px;"><%= movieName %></h2>
            <p style="color: var(--text-secondary); letter-spacing: 1px;">Choose your perfect spot in the theater</p>
        </div>

        <div style="display: flex; flex-direction: column; align-items: center; width: 100%;">
            <div style="width: 100%; max-width: 600px;">
                <div class="screen"></div>
            </div>

            <!-- Seat Map -->
            <div style="display: flex; flex-direction: column; gap: 12px; margin-bottom: 40px;" id="seatMap">
                <!-- Javascript will populate this visually -->
            </div>

            <div style="display: flex; justify-content: center; gap: 40px; margin-bottom: 50px; padding: 20px 40px; background: rgba(255,255,255,0.03); border-radius: 20px; border: 1px solid var(--glass-border);">
                <div style="display: flex; align-items: center; gap: 12px;"><div class="seat available" style="pointer-events: none; width: 25px; height: 25px;"></div> <span style="font-size: 14px; color: var(--text-secondary); font-weight: 600;">Available</span></div>
                <div style="display: flex; align-items: center; gap: 12px;"><div class="seat selected" style="pointer-events: none; width: 25px; height: 25px;"></div> <span style="font-size: 14px; color: #fff; font-weight: 600;">Selected</span></div>
                <div style="display: flex; align-items: center; gap: 12px;"><div class="seat occupied" style="pointer-events: none; width: 25px; height: 25px;"></div> <span style="font-size: 14px; color: var(--text-secondary); font-weight: 600;">Occupied</span></div>
            </div>

            <!-- Booking Form -->
            <form action="BookingServlet" method="post" id="bookingForm" class="form-box" style="padding: 30px; margin-bottom: 40px;">
                <input type="hidden" name="movieId" value="<%= movieId %>">
                <input type="hidden" name="seats" id="seatsInput" value="0">
                
                <div style="text-align: center; margin-bottom: 30px;">
                    <h3 style="font-size: 18px; font-weight: 600; color: var(--text-secondary); text-transform: uppercase; letter-spacing: 2px;">Tickets Selected: <span class="accent" style="font-weight: 800; font-size: 32px;" id="countDisplay">0</span></h3>
                    <p style="color: #fff; margin-top: 10px; font-size: 18px;">Total Price: <span style="color: #00f2fe; font-weight: 800; font-size: 28px;">₹<span id="priceDisplay">0</span></span></p>
                </div>
                
                <button type="submit" class="btn" id="bookBtn" disabled style="width: 100%; padding: 18px; font-size: 18px; opacity: 0.5; cursor: not-allowed; box-shadow: 0 10px 20px rgba(0, 242, 254, 0.1);">Secure Checkout</button>
            </form>
        </div>
    </div>

    <script>
        const seatMap = document.getElementById('seatMap');
        const rows = 6;
        const cols = 10;
        const ticketPrice = 250;
        let selectedCount = 0;

        for(let r = 0; r < rows; r++) {
            const rowDiv = document.createElement('div');
            rowDiv.className = 'seat-row';
            rowDiv.style.display = 'flex';
            rowDiv.style.justifyContent = 'center';
            rowDiv.style.flexWrap = 'nowrap';
            rowDiv.style.gap = '12px';
            for(let c = 0; c < cols; c++) {
                const seat = document.createElement('div');
                seat.className = 'seat available';
                if(Math.random() < 0.2) seat.className = 'seat occupied';
                if(c === 4) seat.style.marginRight = '50px';

                seat.addEventListener('click', () => {
                    if(seat.classList.contains('occupied')) return;
                    if(seat.classList.contains('selected')) {
                        seat.classList.remove('selected'); selectedCount--;
                    } else {
                        seat.classList.add('selected'); selectedCount++;
                    }
                    updateSummary();
                });
                rowDiv.appendChild(seat);
            }
            seatMap.appendChild(rowDiv);
        }

        function updateSummary() {
            document.getElementById('countDisplay').innerText = selectedCount;
            document.getElementById('priceDisplay').innerText = selectedCount * ticketPrice;
            document.getElementById('seatsInput').value = selectedCount;
            const btn = document.getElementById('bookBtn');
            if(selectedCount > 0) {
                btn.disabled = false; btn.style.opacity = '1'; btn.style.cursor = 'pointer';
                btn.style.boxShadow = '0 15px 30px rgba(0, 242, 254, 0.4)';
            } else {
                btn.disabled = true; btn.style.opacity = '0.5'; btn.style.cursor = 'not-allowed';
                btn.style.boxShadow = '0 10px 20px rgba(0, 242, 254, 0.1)';
            }
        }
    </script>
</body>
</html>
