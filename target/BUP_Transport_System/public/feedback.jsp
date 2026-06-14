<%@ include file="header.jsp" %>

<div class="container">
    <h2>Submit Feedback</h2>

    <div class="card">
        <form action="../submitFeedback" method="post">
            <label>Bus ID:</label>
            <input type="number" name="bus_id" required>

            <label>Rating (1?5):</label>
            <input type="number" name="rating" min="1" max="5" required>

            <label>Comments:</label>
            <textarea name="comments" rows="5"></textarea>

            <button type="submit">Submit</button>
        </form>
    </div>
</div>
