import express from "express";
import path from "path";
import { createServer as createViteServer } from "vite";

async function startServer() {
  const app = express();
  const PORT = 3000;

  app.use(express.json());

  // --- API ROUTES ---

  // Health check
  app.get("/api/health", (req, res) => {
    res.json({ status: "ok", service: "game-backend" });
  });

  // Telemetry endpoint (for Godot client)
  app.post("/api/telemetry", (req, res) => {
    const { event, data, timestamp } = req.body;
    console.log(`[TELEMETRY] ${event} at ${timestamp}:`, data);
    res.json({ status: "received" });
  });

  // Matchmaking Queue mock
  app.post("/api/matchmaking/queue", (req, res) => {
    const { playerId, elo } = req.body;
    console.log(`[MATCHMAKING] Player ${playerId} (ELO: ${elo}) joined queue.`);
    res.json({ 
      status: "queued", 
      estimatedWaitTimeSeconds: Math.floor(Math.random() * 30) + 10,
      protocol: "p2p_zerotier"
    });
  });

  // Cloud Save endpoint
  app.post("/api/save", (req, res) => {
    // In a real app, integrate with Cloud SQL / Postgres here
    console.log(`[CLOUD SAVE] Received save data for player:`, req.body.playerId);
    res.json({ status: "saved" });
  });

  // Wiki endpoint (static content - no AI)
  app.get("/api/wiki/content", (req, res) => {
    res.json({ 
      title: "MeaCore Quest Wiki",
      sections: [
        { id: "getting-started", title: "Getting Started", content: "Welcome to MeaCore Quest! Create your character and begin your adventure." },
        { id: "classes", title: "Classes", content: "Choose from Warrior, Mage, Archer, Rogue, Paladin, or Healer." },
        { id: "combat", title: "Combat System", content: "Real-time action combat with skill combos and tactical positioning." },
        { id: "guilds", title: "Guild System", content: "Form guilds, claim territories, and engage in guild wars." },
        { id: "p2p", title: "P2P Networking", content: "Decentralized peer-to-peer networking via ZeroTier/OpenVPN." }
      ]
    });
  });

  // --- VITE MIDDLEWARE (FRONTEND) ---
  if (process.env.NODE_ENV !== "production") {
    const vite = await createViteServer({
      server: { middlewareMode: true },
      appType: "spa",
    });
    app.use(vite.middlewares);
  } else {
    const distPath = path.join(process.cwd(), 'dist');
    app.use(express.static(distPath));
    app.get('*all', (req, res) => {
      res.sendFile(path.join(distPath, 'index.html'));
    });
  }

  app.listen(PORT, "0.0.0.0", () => {
    console.log(`Server running on http://localhost:${PORT}`);
  });
}

startServer();
