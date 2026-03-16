<%@ Page Title="Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="CW._Default" %>
<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <main>
        <div class="p-4 mb-4 bg-white border rounded shadow-sm">
            <h1 class="h3 mb-2">Cinema Booking Dashboard</h1>
            <p class="text-muted mb-0">Use these quick links to open all required web forms and manage records.</p>
        </div>

        <div class="row g-3">
            <div class="col-md-4">
                <div class="card shadow-sm h-100">
                    <div class="card-body">
                        <h5 class="card-title">👤 User Details</h5>
                        <p class="card-text">Insert, update, delete and list user records.</p>
                        <a runat="server" href="~/User.aspx" class="btn btn-dark">Open User Form</a>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card shadow-sm h-100">
                    <div class="card-body">
                        <h5 class="card-title">🎞 Movie Details</h5>
                        <p class="card-text">Insert, update, delete and list movies.</p>
                        <a runat="server" href="~/Movie.aspx" class="btn btn-dark">Open Movie Form</a>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card shadow-sm h-100">
                    <div class="card-body">
                        <h5 class="card-title">🏢 Theater Details</h5>
                        <p class="card-text">Manage theater names and locations.</p>
                        <a runat="server" href="~/Theater.aspx" class="btn btn-dark">Open Theater Form</a>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card shadow-sm h-100">
                    <div class="card-body">
                        <h5 class="card-title">🪑 Hall Details</h5>
                        <p class="card-text">Manage hall numbers, capacity and theater linkage.</p>
                        <a runat="server" href="~/hall.aspx" class="btn btn-dark">Open Hall Form</a>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card shadow-sm h-100">
                    <div class="card-body">
                        <h5 class="card-title">🕒 Showtimes Details</h5>
                        <p class="card-text">Maintain show date/time and movie-hall mapping.</p>
                        <a runat="server" href="~/show.aspx" class="btn btn-dark">Open Show Form</a>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card shadow-sm h-100">
                    <div class="card-body">
                        <h5 class="card-title">🧾 Booking Details</h5>
                        <p class="card-text">Manage bookings linked to users and shows.</p>
                        <a runat="server" href="~/Booking.aspx" class="btn btn-dark">Open Booking Form</a>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card shadow-sm h-100">
                    <div class="card-body">
                        <h5 class="card-title">🎟 Ticket Details</h5>
                        <p class="card-text">Manage ticket status and prices.</p>
                        <a runat="server" href="~/Ticket.aspx" class="btn btn-dark">Open Ticket Form</a>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card shadow-sm h-100">
                    <div class="card-body">
                        <h5 class="card-title">💳 Payment Details</h5>
                        <p class="card-text">Manage payment records linked to bookings.</p>
                        <a runat="server" href="~/payment.aspx" class="btn btn-dark">Open Payment Form</a>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card shadow-sm h-100">
                    <div class="card-body">
                        <h5 class="card-title">📊 User Ticket Report</h5>
                        <p class="card-text">Tickets purchased by selected user in last 6 months.</p>
                        <a runat="server" href="~/UserTicketReport.aspx" class="btn btn-dark">Open Report</a>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card shadow-sm h-100">
                    <div class="card-body">
                        <h5 class="card-title">🎬 Theater Movie Report</h5>
                        <p class="card-text">Movies and showtimes by selected theater.</p>
                        <a runat="server" href="~/TheaterMovieReport.aspx" class="btn btn-dark">Open Report</a>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card shadow-sm h-100">
                    <div class="card-body">
                        <h5 class="card-title">🏆 Movie Occupancy Report</h5>
                        <p class="card-text">Top 3 theaters by paid ticket occupancy for a movie.</p>
                        <a runat="server" href="~/MovieOccupancyReport.aspx" class="btn btn-dark">Open Report</a>
                    </div>
                </div>
            </div>
        </div>
    </main>

</asp:Content>
