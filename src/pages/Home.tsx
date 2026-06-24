import { ArrowRight, Download, Server, Swords, Globe2, Shield } from 'lucide-react';
import { motion } from 'motion/react';
import { Link } from 'react-router-dom';

export default function Home() {
  return (
    <div className="min-h-screen">
      {/* Hero Section */}
      <section className="relative px-4 pt-32 pb-48 flex flex-col items-center justify-center text-center overflow-hidden border-b border-zinc-800">
        {/* Pixel-art inspired animated background grid */}
        <div className="absolute inset-0 bg-[linear-gradient(rgba(255,255,255,0.02)_1px,transparent_1px),linear-gradient(90deg,rgba(255,255,255,0.02)_1px,transparent_1px)] bg-[size:32px_32px] -z-20 opacity-50"></div>
        <div className="absolute inset-0 bg-[radial-gradient(ellipse_100%_100%_at_50%_0%,_#052e16,_black)] -z-10" />
        
        <motion.div
          initial={{ opacity: 0, y: 20 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ duration: 0.5 }}
          className="max-w-4xl mx-auto space-y-8"
        >
          <div className="inline-flex items-center gap-2 px-3 py-1 rounded-full bg-emerald-500/10 border border-emerald-500/20 text-emerald-400 text-sm font-medium tracking-wide">
            <span className="relative flex h-2 w-2">
              <span className="animate-ping absolute inline-flex h-full w-full rounded-full bg-emerald-400 opacity-75"></span>
              <span className="relative inline-flex rounded-full h-2 w-2 bg-emerald-500"></span>
            </span>
            GODOT 4.7 CLIENT AVAILABLE
          </div>
          
          <h1 className="text-5xl md:text-7xl font-bold font-display text-zinc-100 tracking-tight leading-tight">
            Explore the Infinite Realms of <span className="text-emerald-500">MeaCore</span>
          </h1>
          
          <p className="text-lg md:text-xl text-zinc-400 max-w-2xl mx-auto leading-relaxed">
            A next-generation 2D Pixel Art MMORPG built on a decentralized P2P engine. 
            Trade, fight, and build your legacy without server lag or central control.
          </p>
          
          <div className="flex flex-col sm:flex-row items-center justify-center gap-4 pt-4">
            <button className="w-full sm:w-auto px-8 py-4 bg-emerald-600 hover:bg-emerald-500 text-white rounded-xl font-bold transition-all flex items-center justify-center gap-2 group">
              <Download className="w-5 h-5 group-hover:-translate-y-1 transition-transform" />
              Download Client (Linux / Windows)
            </button>
            <Link to="/wiki" className="w-full sm:w-auto px-8 py-4 bg-zinc-800 hover:bg-zinc-700 text-zinc-100 border border-zinc-700 rounded-xl font-medium transition-all flex items-center justify-center gap-2">
              <Globe2 className="w-5 h-5" />
              Explore the Wiki
            </Link>
          </div>
        </motion.div>
      </section>

      {/* Features Grid */}
      <section className="py-24 px-4 max-w-6xl mx-auto">
        <div className="text-center mb-16">
          <h2 className="text-3xl md:text-4xl font-bold text-white mb-4">Redefining the 2D MMO</h2>
          <p className="text-zinc-400 max-w-xl mx-auto">
            MeaCore Quest completely transforms the classic Terraria/Starbound formula by injecting a massive, interconnected P2P network and real-time class building.
          </p>
        </div>

        <div className="grid grid-cols-1 md:grid-cols-3 gap-8">
          {[
            {
              icon: <Swords className="w-8 h-8 text-rose-500" />,
              title: "Real-time Combat",
              desc: "Skill-based matchmaking, zero-latency P2P mesh network using ZeroTier and OpenVPN relays for seamless PvP and PvE."
            },
            {
              icon: <Server className="w-8 h-8 text-blue-500" />,
              title: "Decentralized P2P",
              desc: "No central servers to shut down. Every player can host their world or join the global ring with optimized Godot C# netcode."
            },
            {
              icon: <Shield className="w-8 h-8 text-emerald-500" />,
              title: "Player Economy",
              desc: "A fully player-driven market governed by robust Anti-Cheat validations. Craft, trade, and dominate the guild treasuries."
            }
          ].map((feat, i) => (
            <motion.div 
              key={i}
              initial={{ opacity: 0, y: 20 }}
              whileInView={{ opacity: 1, y: 0 }}
              viewport={{ once: true }}
              transition={{ delay: i * 0.1 }}
              className="bg-zinc-900/50 border border-zinc-800 p-8 rounded-2xl hover:border-zinc-700 transition-colors"
            >
              <div className="mb-6 inline-block p-4 bg-zinc-900 rounded-xl border border-zinc-800">
                {feat.icon}
              </div>
              <h3 className="text-xl font-bold text-zinc-100 mb-3">{feat.title}</h3>
              <p className="text-zinc-400 leading-relaxed text-sm">
                {feat.desc}
              </p>
            </motion.div>
          ))}
        </div>
      </section>
      
      {/* Call to action */}
      <section className="py-24 border-t border-zinc-800 bg-zinc-900/20 text-center px-4">
        <h2 className="text-3xl font-bold text-white mb-6">Ready to start your Quest?</h2>
        <Link to="/dashboard" className="inline-flex px-6 py-3 bg-white text-black hover:bg-zinc-200 rounded-lg font-medium transition-colors items-center gap-2">
          View Live Network Dashboard <ArrowRight className="w-4 h-4" />
        </Link>
      </section>
    </div>
  );
}
