import { FileCode, Puzzle, CheckCircle2 } from 'lucide-react';

export default function ModSupport() {
  return (
    <div className="space-y-8">
      <div>
        <h2 className="text-4xl font-bold font-display text-white tracking-tight">Soporte para Mods</h2>
        <p className="text-zinc-400 mt-2">Guía oficial para extender MeaCore Quest usando la carpeta dedicada de Mods.</p>
      </div>

      <div className="bg-zinc-900/50 border border-zinc-800 rounded-xl overflow-hidden">
        <div className="p-6 border-b border-zinc-800">
          <h3 className="text-xl font-bold text-white mb-2">Estructura de la Carpeta de Mods</h3>
          <p className="text-sm text-zinc-400 mb-6">
            MeaCore Quest permite inyectar recursos y lógica (solo del lado del cliente / cosméticos) mediante la carpeta `res://Mods/`.
          </p>
          
          <div className="bg-black/50 p-4 rounded-lg font-mono text-sm text-zinc-300 border border-zinc-800 space-y-1">
            <div className="text-emerald-500">📁 MeaCoreQuest/</div>
            <div className="pl-4">📁 Mods/</div>
            <div className="pl-8 text-zinc-500">📝 readme.md <span className="text-zinc-600 pl-4">// Instrucciones básicas del modloader</span></div>
            <div className="pl-8 text-emerald-400">📁 MyCustomUI/</div>
            <div className="pl-12 text-blue-400">📝 mod_info.json</div>
            <div className="pl-12">📁 UI/</div>
            <div className="pl-16 text-zinc-500">🖼️ custom_health_bar.png</div>
            <div className="pl-12 text-purple-400">📄 Injector.gd</div>
          </div>
        </div>

        <div className="p-6 bg-zinc-900/30">
          <h4 className="font-semibold text-white mb-4 flex items-center gap-2">
            <FileCode className="w-5 h-5 text-emerald-500" /> API de Modding Externa
          </h4>
          <p className="text-sm text-zinc-400 mb-4">
            Al desarrollar un mod, puedes conectarte a los datos en tiempo real mediante nuestro servicio REST local en el cliente.
          </p>
          <pre className="bg-black p-4 rounded border border-zinc-800 overflow-x-auto">
            <code className="text-xs text-zinc-300 font-mono">
{`// Ejemplo GDScript para conectarse a la API de Mods de la Web
func _ready():
    var http_request = HTTPRequest.new()
    add_child(http_request)
    http_request.request_completed.connect(self._on_wiki_data_received)
    
    # Sincroniza datos de habilidades con la API Web de la Wiki
    http_request.request("http://localhost:3000/api/wiki/items/classes")`}
            </code>
          </pre>
        </div>
      </div>
      
      <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
        <div className="border border-zinc-800 p-5 rounded-lg bg-zinc-900/40">
           <Puzzle className="w-6 h-6 text-blue-400 mb-2" />
           <h4 className="font-semibold text-white mb-1">Carga Segura Pck</h4>
           <p className="text-xs text-zinc-500">El motor empaquetará los mods y auditará sus checksums para evitar ventajas injustas en P2P.</p>
        </div>
        <div className="border border-zinc-800 p-5 rounded-lg bg-zinc-900/40">
           <CheckCircle2 className="w-6 h-6 text-emerald-400 mb-2" />
           <h4 className="font-semibold text-white mb-1">Totalmente Open Source</h4>
           <p className="text-xs text-zinc-500">El core de Godot y nuestros controladores C# están disponibles en el repo, facilitando PRs.</p>
        </div>
      </div>
    </div>
  );
}
