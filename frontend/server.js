
const express = require("express");

const app = express();
const PORT = 3000;

app.use(express.json());
app.use(express.static(__dirname));

app.post("/submit", async (req, res) => {

    try {
        const response = await fetch(
            `${process.env.BACKEND_URL || "http://flask-backend:5000"}/submit`,
            {
                method: "POST",
                headers: {
                    "Content-Type": "application/json"
                },
                body: JSON.stringify(req.body)
            }
        );

        const result = await response.json();

        res.status(response.status).json(result);

    } catch (error) {
        res.status(500).json({
            error: "Unable to connect to Flask backend"
        });
    }
});

app.listen(PORT, "0.0.0.0", () => {
    console.log(`Frontend running on port ${PORT}`);
});
