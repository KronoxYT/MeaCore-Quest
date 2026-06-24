import { Activity, Users, ShieldAlert, ArrowRight, Server, Swords } from 'lucide-react';

export default function Dashboard() {
  const joinQueue = async () => {
    try {
      await fetch('/api/matchmaking/queue', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ playerId: 'player_' + Math.floor(Math.random()*1000), elo: 1200 })
      });
      alert('Joined Matchmaking Queue (Console Logged in Server)');
    } catch (e) {
      console.error(e);
    }
  }

  return (
    <div className="space-y-8">
      <div>
        <h2 className="text-4xl font-bold font-display text-white tracking-tight">Dashboard Overview</h2>
        <p className="text-zinc-400 mt-2">Telemetría en tiempo real y gestión de MeaCore Quest (Godot 4.7 Client)</p>
      </div>

      <div className="grid grid-cols-1 md:grid-cols-3 gap-4">
        <div className="bg-zinc-900/50 border border-zinc-800 p-6 rounded-xl flex flex-col items-center text-center">
          <Users className="w-8 h-8 text-blue-500 mb-3" />
          <h3 className="text-zinc-400 text-sm font-medium uppercase tracking-wider">Jugadores Activos</h3>
          <p className="text-3xl font-bold text-white mt-1 font-mono">1,204</p>
          <p className="text-xs text-blue-400 mt-2">P2P Mesh - Zerotier</p>
        </div>
        <div className="bg-zinc-900/50 border border-zinc-800 p-6 rounded-xl flex flex-col items-center text-center">
          <Activity className="w-8 h-8 text-emerald-500 mb-3" />
          <h3 className="text-zinc-400 text-sm font-medium uppercase tracking-wider">Latencia Media</h3>
          <p className="text-3xl font-bold text-white mt-1 font-mono">42ms</p>
          <p className="text-xs text-emerald-400 mt-2">OpenVPN Relay Stable</p>
        </div>
        <div className="bg-zinc-900/50 border border-zinc-800 p-6 rounded-xl flex flex-col items-center text-center">
          <ShieldAlert className="w-8 h-8 text-rose-500 mb-3" />
          <h3 className="text-zinc-400 text-sm font-medium uppercase tracking-wider">Anti-Cheat Flags</h3>
          <p className="text-3xl font-bold text-white mt-1 font-mono">0</p>
          <p className="text-xs text-rose-400 mt-2">Integridad del mercado segura</p>
        </div>
      </div>

      <div className="bg-zinc-900/30 border border-zinc-800 rounded-xl overflow-hidden">
        <div className="border-b border-zinc-800 p-4 bg-zinc-900/50 flex items-center justify-between">
          <h3 className="font-semibold text-white flex items-center gap-2">
            <Swords className="w-4 h-4 text-emerald-500" />
            Matchmaking (Skill-based)
          </h3>
          <button onClick={joinQueue} className="text-xs bg-emerald-600 hover:bg-emerald-500 text-white px-3 py-1.5 rounded flex items-center gap-1 transition-colors">
            Test Queue API <ArrowRight className="w-3 h-3" />
          </button>
        </div>
        <div className="p-6">
          <div className="space-y-4">
            {[ 
              { range: 'Bronce (1000 - 1499)', players: 450, wait: '5s' },
              { range: 'Plata (1500 - 1999)', players: 320, wait: '12s' },
              { range: 'Oro (2000 - 2499)', players: 156, wait: '30s' },
            ].map(tier => (
              <div key={tier.range} className="flex justify-between items-center rounded bg-zinc-900/80 p-3 border border-zinc-800/50">
                <div className="text-sm font-medium text-zinc-300">{tier.range}</div>
                <div className="flex items-center gap-6 text-sm">
                  <span className="text-zinc-500 font-mono text-xs">{tier.players} en cola</span>
                  <span className="text-emerald-500 font-mono text-xs">{tier.wait} est.</span>
                </div>
              </div>
            ))}
          </div>
        </div>
      </div>
      
      <div className="bg-zinc-900/50 border border-zinc-800 rounded-xl p-6 relative overflow-hidden">
        <div className="absolute top-0 right-0 p-4 opacity-10">
          <Server className="w-32 h-32" />
        </div>
        <h3 className="font-semibold text-white mb-4 flex items-center gap-2">
          <Server className="w-5 h-5 text-blue-500" />
          Descarga del Cliente (Godot 4.7)
        </h3>
        <p className="text-sm text-zinc-400 leading-relaxed mb-4 max-w-2xl">
          Para jugar, necesitas tener el motor Godot 4.7. Descarga el paquete del proyecto a continuación, que incluye todas las escenas preconfiguradas, sistema de combate 2D y scripts C# de red.
        </p>
        
        <div className="mb-6 inline-flex p-3 bg-amber-500/10 border border-amber-500/20 rounded-lg items-start gap-3">
          <ShieldAlert className="w-5 h-5 text-amber-500 shrink-0 mt-0.5" />
          <div>
            <h4 className="text-sm font-semibold text-amber-500">Aviso Importante: Versión .NET requerida</h4>
            <p className="text-xs text-amber-400/80 mt-1 max-w-xl">
              Este proyecto utiliza C# para optimizar el rendimiento del combate y el anti-cheat. 
              <strong>Debes descargar la versión ".NET" de Godot 4.7</strong> (no la versión estándar) para abrir el proyecto, o verás un error indicando que falta el módulo Mono.
            </p>
          </div>
        </div>

        <div className="flex gap-4">
          <a href="#" className="bg-zinc-800 hover:bg-zinc-700 text-white px-4 py-2 rounded text-sm transition-colors border border-zinc-700">
            Descargar Cliente Linux (.zip)
          </a>
          <a href="#" className="bg-zinc-800 hover:bg-zinc-700 text-white px-4 py-2 rounded text-sm transition-colors border border-zinc-700">
            Descargar Cliente Windows (.zip)
          </a>
          <a href="#" className="bg-zinc-800 hover:bg-zinc-700 text-white px-4 py-2 rounded text-sm transition-colors border border-zinc-700">
            Source Code (GitHub)
          </a>
        </div>
      </div>
    </div>
  );
}
