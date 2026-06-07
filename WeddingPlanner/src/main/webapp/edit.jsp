<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.wedding.util.DBConnection" %>
<%
    String id = request.getParameter("id");
    Connection conn = DBConnection.getConnection();

    if (request.getMethod().equalsIgnoreCase("POST")) {
        String sql = "UPDATE bookings SET bride_name=?, groom_name=?, contact_phone=?, event_venue=?, wedding_date=?, event_type=? WHERE id=?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, request.getParameter("bride_name"));
            ps.setString(2, request.getParameter("groom_name"));
            ps.setString(3, request.getParameter("contact_phone"));
            ps.setString(4, request.getParameter("event_venue"));
            ps.setString(5, request.getParameter("wedding_date"));
            ps.setString(6, request.getParameter("event_type"));
            ps.setInt(7, Integer.parseInt(id));
            ps.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
        
        if (conn != null) conn.close();
        response.sendRedirect("index.jsp");
        return;
    }

    String bride="", groom="", phone="", venue="", date="", type="";
    try (PreparedStatement ps = conn.prepareStatement("SELECT * FROM bookings WHERE id = ?")) {
        ps.setInt(1, Integer.parseInt(id));
        ResultSet rs = ps.executeQuery();
        if(rs.next()) {
            bride = rs.getString("bride_name");
            groom = rs.getString("groom_name");
            phone = rs.getString("contact_phone");
            venue = rs.getString("event_venue");
            date  = rs.getString("wedding_date");
            type  = rs.getString("event_type");
        }
    } catch(Exception e) { e.printStackTrace(); }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Booking Entry</title>
    <style>
        body { font-family: 'Segoe UI', sans-serif; background-color: #FAF6F0; padding: 60px 20px; }
        .edit-box { max-width: 480px; margin: 0 auto; background: white; padding: 35px; border-radius: 16px; box-shadow: 0 4px 20px rgba(0,0,0,0.05); }
        h3 { color: #2B2520; margin-top: 0; margin-bottom: 25px; font-weight: 600; }
        .field { display: flex; flex-direction: column; margin-bottom: 18px; }
        .field label { font-size: 13px; font-weight: 700; margin-bottom: 6px; color: #2B2520; }
        .field input, .field select { padding: 11px; border: 1px solid #EFECE6; border-radius: 8px; font-size: 14px; }
        .field input:focus, .field select:focus { outline: none; border-color: #C59B27; }
        .actions-wrap { display: flex; gap: 10px; margin-top: 10px; }
        .btn-save { background: #D49A13; color: white; border: none; padding: 12px 24px; border-radius: 8px; cursor: pointer; font-weight: 600; flex: 1; }
        .btn-save:hover { background: #B8840E; }
        .btn-cancel { background: #F0EDF5; color: #3D356A; border: 1px solid #DFDAE8; padding: 12px 24px; border-radius: 8px; cursor: pointer; font-weight: 600; text-decoration: none; text-align: center; }
    </style>
</head>
<body>
<div class="edit-box">
    <h3>✏️ Edit Booking Details</h3>
    <form method="POST">
        <div class="field">
            <label>Bride Full Name</label>
            <input type="text" name="bride_name" value="<%= bride %>" required>
        </div>
        <div class="field">
            <label>Groom Full Name</label>
            <input type="text" name="groom_name" value="<%= groom %>" required>
        </div>
        <div class="field">
            <label>Contact Phone</label>
            <input type="text" name="contact_phone" value="<%= phone %>" required>
        </div>
        <div class="field">
            <label>Event Venue</label>
            <input type="text" name="event_venue" value="<%= venue %>" required>
        </div>
        <div class="field">
            <label>Wedding Date</label>
            <input type="date" name="wedding_date" value="<%= date %>" required>
        </div>
        <div class="field">
            <label>Event Type</label>
            <select name="event_type">
                <option value="Wedding ceremony" <%= type.equals("Wedding ceremony") ? "selected":"" %>>Wedding ceremony</option>
                <option value="Reception" <%= type.equals("Reception") ? "selected":"" %>>Reception</option>
                <option value="Sangeet" <%= type.equals("Sangeet") ? "selected":"" %>>Sangeet</option>
            </select>
        </div>
        <div class="actions-wrap">
            <button type="submit" class="btn-save">Save Updates</button>
            <a href="index.jsp" class="btn-cancel">Cancel</a>
        </div>
    </form>
</div>
</body>
</html>