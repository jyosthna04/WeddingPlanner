<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.wedding.util.DBConnection" %>
<%
    // CONTROLLER: Handle Create/Delete operations
    String action = request.getParameter("action");
    if (action != null) {
        Connection conn = DBConnection.getConnection();
        
        if (action.equals("insert")) {
            String sql = "INSERT INTO bookings (bride_name, groom_name, contact_phone, event_venue, wedding_date, event_type) VALUES (?, ?, ?, ?, ?, ?)";
            try (PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setString(1, request.getParameter("bride_name"));
                ps.setString(2, request.getParameter("groom_name"));
                ps.setString(3, request.getParameter("contact_phone"));
                ps.setString(4, request.getParameter("event_venue"));
                ps.setString(5, request.getParameter("wedding_date"));
                ps.setString(6, request.getParameter("event_type"));
                ps.executeUpdate();
            } catch (SQLException e) { e.printStackTrace(); }
        }
        
        if (action.equals("delete")) {
            String id = request.getParameter("id");
            String sql = "DELETE FROM bookings WHERE id = ?";
            try (PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setInt(1, Integer.parseInt(id));
                ps.executeUpdate();
            } catch (SQLException e) { e.printStackTrace(); }
        }

        if (action.equals("clearAll")) {
            String sql = "TRUNCATE TABLE bookings";
            try (Statement stmt = conn.createStatement()) {
                stmt.executeUpdate(sql);
            } catch (SQLException e) { e.printStackTrace(); }
        }
        
        if (conn != null) conn.close();
        response.sendRedirect("index.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Wedding Planner Dashboard</title>
    <style>
        :root {
            --body-bg: #FAF6F0;
            --card-bg: #FFFFFF;
            --border-light: #EFECE6;
            --brand-gold: #C59B27;
            --btn-gold: #D49A13;
            --btn-gold-hover: #B8840E;
            --text-dark: #2B2520;
            --text-muted: #7A726A;
            --input-bg: #FFFFFF;
            --reset-bg: #F0EDF5;
            --tag-wedding-bg: #FFF3D6;
            --tag-wedding-txt: #B3861B;
            --tag-sangeet-bg: #FBE6FA;
            --tag-sangeet-txt: #9E4F9A;
            --tag-reception-bg: #E1F0FF;
            --tag-reception-txt: #3A7BB8;
            --heart-pink: #FA9BE5;
            --map-pin-pink: #D63384;
            --btn-edit: #EFA617;
            --btn-delete-txt: #DC3545;
            --btn-delete-bg: #FFF0F2;
        }

        body {
            background-color: var(--body-bg);
            color: var(--text-dark);
            font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
            margin: 0; padding: 40px 20px;
        }
        .container {
            max-width: 1160px; margin: 0 auto;
            background: var(--card-bg); padding: 35px;
            border-radius: 16px;
            box-shadow: 0 8px 30px rgba(197, 155, 39, 0.04);
        }
        .header {
            display: flex; align-items: center;
            border-bottom: 1px solid var(--border-light);
            padding-bottom: 20px; margin-bottom: 30px;
        }
        .brand { color: var(--brand-gold); font-size: 24px; font-weight: 600; display: flex; align-items: center; gap: 8px;}
        .brand span { font-size: 28px; }

        .form-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 24px; margin-bottom: 24px; }
        .form-group { display: flex; flex-direction: column; }
        .form-group label { font-size: 13px; font-weight: 700; color: var(--text-dark); margin-bottom: 8px; }
        .form-group input, .form-group select {
            padding: 11px 14px; border: 1px solid var(--border-light);
            border-radius: 8px; font-size: 14px; color: var(--text-dark); background-color: var(--input-bg);
        }
        .form-group input:focus, .form-group select:focus { outline: none; border-color: var(--brand-gold); }
        
        .btn-container { display: flex; gap: 12px; margin-bottom: 40px; }
        .btn { padding: 11px 28px; border: none; border-radius: 8px; cursor: pointer; font-weight: 600; font-size: 14px; display: inline-flex; align-items: center; gap: 6px; }
        .btn-book { background-color: var(--btn-gold); color: #FFFFFF; }
        .btn-book:hover { background-color: var(--btn-gold-hover); }
        .btn-reset { background-color: var(--reset-bg); color: #3D356A; border: 1px solid #DFDAE8; }

        table { width: 100%; border-collapse: collapse; }
        th { text-align: left; padding: 14px 16px; background-color: #FFFDF9; border-top: 1px solid var(--border-light); border-bottom: 1px solid var(--border-light); color: var(--text-dark); font-size: 12px; font-weight: 800; text-transform: uppercase; letter-spacing: 0.5px; }
        td { padding: 18px 16px; border-bottom: 1px solid #FAFAF7; font-size: 14px; vertical-align: middle; }
        
        .couple-names { font-weight: 700; color: var(--text-dark); }
        .groom-name { color: #0E6B5E; }
        .heart-icon { color: var(--heart-pink); margin: 0 5px; font-size: 14px; }
        .map-pin { color: var(--map-pin-pink); font-weight: bold; margin-right: 4px; }
        
        .badge { padding: 6px 16px; border-radius: 20px; font-size: 12px; font-weight: 600; display: inline-block; }
        .badge-wedding { background-color: var(--tag-wedding-bg); color: var(--tag-wedding-txt); }
        .badge-sangeet { background-color: var(--tag-sangeet-bg); color: var(--tag-sangeet-txt); }
        .badge-reception { background-color: var(--tag-reception-bg); color: var(--tag-reception-txt); }

        .action-btn-wrapper { display: flex; gap: 8px; }
        .action-btn { border: 1px solid var(--border-light); background: #FFFFFF; cursor: pointer; width: 34px; height: 34px; border-radius: 8px; display: flex; align-items: center; justify-content: center; font-size: 14px; transition: all 0.2s; }
        .action-btn.edit { color: var(--btn-edit); }
        .action-btn.delete { color: var(--btn-delete-txt); }
        .action-btn:hover { background-color: #FAF9F6; box-shadow: 0 2px 5px rgba(0,0,0,0.05); }

        .btn-clear-all { background-color: var(--btn-delete-bg); color: var(--btn-delete-txt); border: 1px solid #FCD4D7; float: right; margin-top: 25px; padding: 10px 20px; border-radius: 8px; cursor: pointer; font-weight: 600; font-size: 13px; display: flex; align-items: center; gap: 6px; }
        .btn-clear-all:hover { background-color: #FADBDD; }
    </style>
</head>
<body>

<div class="container">
    <div class="header">
        <div class="brand"><span>💍</span> weddingplanner</div>
    </div>

    <form action="index.jsp?action=insert" method="POST">
        <div class="form-grid">
            <div class="form-group">
                <label>Bride full name</label>
                <input type="text" name="bride_name" placeholder="e.g. Fatima Sheikh" required>
            </div>
            <div class="form-group">
                <label>Groom full name</label>
                <input type="text" name="groom_name" placeholder="e.g. Rohan Mehra" required>
            </div>
            <div class="form-group">
                <label>Contact phone</label>
                <input type="text" name="contact_phone" placeholder="+91 98765 43210" required>
            </div>
            <div class="form-group">
                <label>Event venue</label>
                <input type="text" name="event_venue" placeholder="Grand Palace, Jaipur" required>
            </div>
            <div class="form-group">
                <label>Wedding date</label>
                <input type="date" name="wedding_date" required>
            </div>
            <div class="form-group">
                <label>Event type</label>
                <select name="event_type">
                    <option value="Wedding ceremony">Wedding ceremony</option>
                    <option value="Reception">Reception</option>
                    <option value="Sangeet">Sangeet</option>
                </select>
            </div>
        </div>
        <div class="btn-container">
            <button type="submit" class="btn btn-book">➕ Book event</button>
            <button type="reset" class="btn btn-reset">🔄 Reset</button>
        </div>
    </form>

    <table>
        <thead>
            <tr>
                <th>Bride & Groom</th>
                <th>Contact</th>
                <th>Venue / Date</th>
                <th>Event Type</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <% 
                try (Connection conn = DBConnection.getConnection();
                     Statement stmt = conn.createStatement();
                     ResultSet rs = stmt.executeQuery("SELECT * FROM bookings ORDER BY id DESC")) {
                     
                     while(rs.next()) {
                         String eventType = rs.getString("event_type");
                         String badgeClass = "badge-wedding";
                         if ("Sangeet".equalsIgnoreCase(eventType)) {
                             badgeClass = "badge-sangeet";
                         } else if ("Reception".equalsIgnoreCase(eventType)) {
                             badgeClass = "badge-reception";
                         }
            %>
            <tr>
                <td>
                    <span class="couple-names"><%= rs.getString("bride_name") %></span>
                    <span class="heart-icon">💖</span>
                    <span class="couple-names groom-name"><%= rs.getString("groom_name") %></span>
                </td>
                <td><%= rs.getString("contact_phone") %></td>
                <td>
                    <span class="map-pin">📍</span><strong><%= rs.getString("event_venue") %></strong><br>
                    <span style="color: var(--text-muted); font-size:12px; margin-left:18px;">📅 <%= rs.getDate("wedding_date") %></span>
                </td>
                <td><span class="badge <%= badgeClass %>"><%= eventType %></span></td>
                <td>
                    <div class="action-btn-wrapper">
                        <button class="action-btn edit" title="Edit" onclick="location.href='edit.jsp?id=<%= rs.getInt("id") %>'">✏️</button>
                        <button class="action-btn delete" title="Delete" onclick="if(confirm('Delete this booking?')) { location.href='index.jsp?action=delete&id=<%= rs.getInt("id") %>'; }">🗑️</button>
                    </div>
                </td>
            </tr>
            <% 
                     }
                } catch (Exception e) { e.printStackTrace(); }
            %>
        </tbody>
    </table>
    
    <div style="clear: both; overflow: hidden; width: 100%;">
        <button class="btn-clear-all" onclick="if(confirm('Are you absolutely sure you want to clear all data?')) { location.href='index.jsp?action=clearAll'; }">
            🗑️ Cancel all bookings
        </button>
    </div>

</body>
</html>