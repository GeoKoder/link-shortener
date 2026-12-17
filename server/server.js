const express = require("express")
const cors = require("cors")
require("dotenv").config()

const authRoutes = require("./routes/auth")
const linkRoutes = require("./routes/links")
const redirectRoute = require("./routes/redirect")

const app = express()
const PORT = process.env.PORT || 5000;

app.use(cors({
    origin: process.env.CLIENT_URL || "https://link-shortener-opal-nine.vercel.app/",
    credentials: true,
}))
app.use(express.json())

// API Routes
app.use("/api/auth", authRoutes)
app.use("/api/links", linkRoutes)

// Redirect route (must be after API routes)
app.use("/", redirectRoute)

// Error Handling
app.use((err, req, res, next) => {
    console.error(err)
    res.status(500).json({ error: "Internal server error" })
})

app.listen(PORT, () => {
    console.log(`Server running on http://localhost:${PORT}`)
})
