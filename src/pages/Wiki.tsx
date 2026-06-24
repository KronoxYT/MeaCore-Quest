import React, { useState, useEffect } from 'react';
import { BookOpen, Map, Target, Shield, Loader2, Search, ChevronDown, ChevronUp } from 'lucide-react';
import { cn } from '../lib/utils';

interface WikiSection {
  id: string;
  title: string;
  content: string;
}

interface WikiData {
  title: string;
  sections: WikiSection[];
}

export default function Wiki() {
  const [wikiData, setWikiData] = useState<WikiData | null>(null);
  const [isLoading, setIsLoading] = useState(true);
  const [activeTab, setActiveTab] = useState<'wiki' | 'architecture'>('wiki');
  const [expandedSections, setExpandedSections] = useState<Set<string>>(new Set());
  const [searchQuery, setSearchQuery] = useState('');

  useEffect(() => {
    fetch('/api/wiki/content')
      .then(res => res.json())
      .then(data => {
        setWikiData(data);
        setIsLoading(false);
      })
      .catch(() => {
        setIsLoading(false);
      });
  }, []);

  const toggleSection = (id: string) => {
    setExpandedSections(prev => {
      const next = new Set(prev);
      if (next.has(id)) {
        next.delete(id);
      } else {
        next.add(id);
      }
      return next;
    });
  };

  const filteredSections = wikiData?.sections.filter(section =>
    section.title.toLowerCase().includes(searchQuery.toLowerCase()) ||
    section.content.toLowerCase().includes(searchQuery.toLowerCase())
  ) || [];

  return (
    <div className="space-y-6 h-[calc(100vh-6rem)] flex flex-col">
      <div>
        <h2 className="text-4xl font-bold font-display text-white tracking-tight">Wiki & API Docs</h2>
        <p className="text-zinc-400 mt-2">Conocimiento oficial del mundo y documentación de API para mods.</p>
      </div>

      <div className="flex gap-2 mb-2">
        <button 
          onClick={() => setActiveTab('wiki')}
          className={cn("px-4 py-2 text-sm rounded-lg font-medium transition-colors flex items-center gap-2", activeTab === 'wiki' ? "bg-emerald-600 text-white" : "bg-zinc-900 text-zinc-400 hover:bg-zinc-800")}
        >
          <BookOpen className="w-4 h-4" /> Wiki Oficial
        </button>
        <button 
          onClick={() => setActiveTab('architecture')}
          className={cn("px-4 py-2 text-sm rounded-lg font-medium transition-colors flex items-center gap-2", activeTab === 'architecture' ? "bg-emerald-600 text-white" : "bg-zinc-900 text-zinc-400 hover:bg-zinc-800")}
        >
          <BookOpen className="w-4 h-4" /> Arquitectura Godot 4.7
        </button>
      </div>

      <div className="flex-1 bg-zinc-900/50 border border-zinc-800 rounded-xl flex flex-col overflow-hidden relative">
        <div className="absolute top-0 inset-x-0 h-1 bg-gradient-to-r from-emerald-500/20 via-emerald-500/50 to-emerald-500/20" />
        
        {activeTab === 'wiki' ? (
          <>
            {isLoading ? (
              <div className="flex-1 flex items-center justify-center">
                <Loader2 className="w-8 h-8 animate-spin text-emerald-500" />
              </div>
            ) : wikiData ? (
              <div className="flex-1 flex flex-col">
                <div className="p-4 border-b border-zinc-800">
                  <div className="relative max-w-md">
                    <Search className="absolute left-3 top-1/2 -translate-y-1/2 w-4 h-4 text-zinc-500" />
                    <input
                      type="text"
                      value={searchQuery}
                      onChange={(e) => setSearchQuery(e.target.value)}
                      placeholder="Buscar en la wiki..."
                      className="w-full bg-zinc-900 border border-zinc-800 rounded-lg px-10 py-2 text-sm text-zinc-200 focus:outline-none focus:border-emerald-500 pl-10"
                    />
                  </div>
                </div>
                <div className="flex-1 overflow-y-auto p-4 space-y-4">
                  {filteredSections.length === 0 ? (
                    <p className="text-zinc-500 text-center py-8">No se encontraron resultados</p>
                  ) : (
                    filteredSections.map((section) => {
                      const isExpanded = expandedSections.has(section.id);
                      return (
                        <section key={section.id} className="bg-zinc-900/50 border border-zinc-800 rounded-lg overflow-hidden">
                          <button
                            onClick={() => toggleSection(section.id)}
                            className="w-full px-4 py-3 text-left flex items-center justify-between hover:bg-zinc-800/50 transition-colors"
                          >
                            <h3 className="text-lg font-bold text-white flex gap-2 items-center">
                              <Map className="w-5 h-5 text-emerald-500" />
                              {section.title}
                            </h3>
                            {isExpanded ? (
                              <ChevronUp className="w-5 h-5 text-zinc-400" />
                            ) : (
                              <ChevronDown className="w-5 h-5 text-zinc-400" />
                            )}
                          </button>
                          {isExpanded && (
                            <div className="px-4 pb-4 border-t border-zinc-800">
                              <p className="text-sm text-zinc-300 leading-relaxed whitespace-pre-wrap">{section.content}</p>
                            </div>
                          )}
                        </section>
                      );
                    })
                  )}
                </div>
              </div>
            ) : (
              <div className="flex-1 flex items-center justify-center text-zinc-500">
                Error al cargar la wiki
              </div>
            )}
          </>
        ) : (
          <div className="flex-1 overflow-y-auto p-6 space-y-8">
            <section className="space-y-3">
              <h3 className="text-xl font-bold text-white flex gap-2 items-center"><Map className="w-5 h-5 text-emerald-500"/> Level Editor Integrado (@tool)</h3>
              <p className="text-sm text-zinc-300 leading-relaxed">
                El editor de niveles ha sido creado con GDScript usando el tag <code className="bg-black text-emerald-400 px-1 rounded">@tool</code>. 
                Esto permite ejecutar lógica dentro del editor de Godot 4.7, agilizando la creación de mundos sin tener que darle al play.
                Soporta colocación de Tiles (vía TileMapLayer), objetos de colisión, y puntos de Spawn, guardándose automáticamente en el archivo <code className="bg-black text-emerald-400 px-1 rounded">.tscn</code> de la escena editada.
              </p>
            </section>
            
            <section className="space-y-3">
              <h3 className="text-xl font-bold text-white flex gap-2 items-center"><Target className="w-5 h-5 text-blue-500"/> Sistema Modular de Misiones (Quests)</h3>
              <p className="text-sm text-zinc-300 leading-relaxed">
                <code className="bg-black text-emerald-400 px-1 rounded">QuestManager.gd</code> actúa como un SingleTon/Autoload que rastrea los objetivos activos (Recolectar, Derrotar, Hablar, Explorar).
                Usa el sistema de señales de Godot para escuchar eventos globales del sistema de combate e inventario, avanzando el progreso automáticamente.
              </p>
            </section>

            <section className="space-y-3">
              <h3 className="text-xl font-bold text-white flex gap-2 items-center"><Shield className="w-5 h-5 text-amber-500"/> Gremios y Tesorería</h3>
              <p className="text-sm text-zinc-300 leading-relaxed">
                El sistema de clanes permite organización masiva. <code className="bg-black text-emerald-400 px-1 rounded">GuildManager.gd</code> administra el Roster, Rangos (Miembro, Oficial, Líder) y maneja depósitos de oro y objetos compartidos en tiempo real. Esto impacta directamente la economía comunitaria y los asedios territoriales.
              </p>
            </section>

            <section className="space-y-3">
              <h3 className="text-xl font-bold text-white flex gap-2 items-center"><Map className="w-5 h-5 text-rose-500"/> Importación de Assets y Personajes</h3>
              <p className="text-sm text-zinc-300 leading-relaxed">
                Para añadir o modificar assets, simplemente colócalos en la carpeta <code className="bg-black text-emerald-400 px-1 rounded">/godot-project/Assets/</code>. Para los personajes, puedes crear una nueva escena heredada de <code className="bg-black text-emerald-400 px-1 rounded">CharacterBody2D</code>, añadir un nodo <code className="bg-black text-emerald-400 px-1 rounded">Sprite2D</code> o <code className="bg-black text-emerald-400 px-1 rounded">AnimatedSprite2D</code> y rellenarlo con tus texturas (.png). Si quieres que sea un mod temporal o estético manejado por el cliente, usa la carpeta <code className="bg-black text-emerald-400 px-1 rounded">res://Mods/</code> tal como se indica en la sección de Mod Support de la barra lateral. Godot 4.7 re-importará las imágenes de forma automática asumiendo parámetros de compresión ideal para Pixel Art (Filtro: Nearest Point).
              </p>
            </section>
          </div>
        )}
      </div>
    </div>
  );
}
