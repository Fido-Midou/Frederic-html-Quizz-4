
const express = require('express');
const mysql = require('mysql2');
const app = express();

app.use(express.json());

// DB configuration
const db = mysql.createConnection({
    host: 'localhost',
    user: 'root',
    password: 'password',
    database: 'toronto_sports'
});

// Connect to DB
db.connect((err) => {
    if (err) {
        console.error("ERROR:", err);
    } else {
        console.log("Connected to MySQL...");
    }
});

// POST
app.post('/add', (req, res) => {
    const sql = "INSERT INTO teams (title, description, image_url) VALUES (?, ?, ?)";
    const values = [req.body.title, req.body.description, req.body.image_url];

    db.query(sql, values, (err, result) => {
        if (err) return res.send(err);
        res.send("Team added!");
    });
});

// GET
app.get('/all', (req, res) => {
    const sql = "SELECT * FROM teams";
    db.query(sql, (err, result) => {
        if (err) return res.send(err);
        res.send(result);
    });
});

// GET
app.get('/team/:id', (req, res) => {
    const sql = "SELECT * FROM teams WHERE id = ?";
    db.query(sql, [req.params.id], (err, result) => {
        if (err) return res.send(err);
        res.send(result);
    });
});

// PUT
app.put('/update/:id', (req, res) => {
    const sql = "UPDATE teams SET title = ?, description = ? WHERE id = ?";
    const values = [req.body.title, req.body.description, req.params.id];

    db.query(sql, values, (err, result) => {
        if (err) return res.send(err);
        res.send("Team updated!");
    });
});

// DELETE
app.delete('/delete/:id', (req, res) => {
    const sql = "DELETE FROM teams WHERE id = ?";
    db.query(sql, [req.params.id], (err, result) => {
        if (err) return res.send(err);
        res.send("Team deleted!");
    });
});

// Start the server
app.listen(3000, () => {
    console.log("Server started on port 3000");
});