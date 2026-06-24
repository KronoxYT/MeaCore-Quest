<div align="center">
  <h1>🏰 MeaCore Quest</h1>
  <p><strong>2D Pixel Art MMORPG Open Source</strong> - P2P Mesh Networking with Godot 4.7</p>
  
  ![Godot](https://img.shields.io/badge/Godot-4.7-478CBF?logo=godot-engine)
  ![React](https://img.shields.io/badge/React-19-61DAFB?logo=react)
  ![TypeScript](https://img.shields.io/badge/TypeScript-5.8-3178C6?logo=typescript)
  ![Vite](https://img.shields.io/badge/Vite-6-646CFF?logo=vite)
  ![Tailwind](https://img.shields.io/badge/Tailwind-4-06B6D4?logo=tailwindcss)
  ![License](https://img.shields.io/badge/License-MIT-green)
</div>

---

## 🎮 Sobre el Juego

**MeaCore Quest** es un MMORPG 2D Pixel Art de código abierto con:
- **Combate en tiempo real** sin auto-ataque, con esquivas, combos y cooldowns
- **Arquitectura P2P Mesh** usando ENet + ZeroTier/OpenVPN (sin servidor autoritativo de combate)
- **6 Clases únicas**: Guerrero, Mago, Arquero, Pícaro, Paladín, Sanador
- **Sistema de Gremios** con banco compartido, guerras de territorio y comercio
- **Editor de Niveles integrado** para crear mazmorras, NPCs y eventos
- **Soporte completo de Mods** (assets, scripts, misiones, objetos, clases)
- **Lore oscuro**: El Núcleo (Core) fue destruido, sus fragmentos otorgan poder pero corrompen

---

## 🏗️ Arquitectura Dual

```
MeaCore Quest/
├── 🌐 Frontend Web (React 19 + Vite + Tailwind 4)
│   ├── Dashboard - Estadísticas, matchmaking, descarga cliente
│   ├── Wiki - Base de conocimiento del juego
│   ├── Mod Support - Documentación y API para modders
│   └── Home - Landing page
│
├── 🎮 Cliente Godot 4.7 (.NET/C#)
│   ├── CombatEngine.cs - Combate en tiempo real validado por RPC
│   ├── P2PManager.gd - Red mesh ENet + ZeroTier/OpenVPN
│   ├── QuestManager.gd - Sistema modular de misiones
│   ├── GuildManager.gd - Gestión completa de gremios
│   └── LevelEditor.gd - Plugin @tool para edición de niveles
│
├── 🎨 Assets (Pixel Art 16x16/32x32)
│   ├── Mapa/ - Tilesets: cueva, mazmorra, bosque
│   ├── Personajes/ - 6 hojas de animación por clase
│   ├── Habilidades/ - Efectos visuales por arquetipo
│   └── Enemigos/ - 5 tipos + Boss (Void Overlord)
│
└── 🖥️ Backend (Express + TypeScript)
    ├── API REST para matchmaking, telemetría, cloud save
    └── Wiki Knowledge Base local (sin dependencias externas)
```

---

## 🚀 Inicio Rápido

### Prerrequisitos
- **Node.js 20+** y npm
- **Godot 4.7 .NET Edition** (para el cliente de juego)
- **.NET SDK 8.0+** (para scripts C#)
- **ZeroTier One** o **OpenVPN** (para P2P)

### Frontend Web
```bash
# Clonar e instalar
git clone <repo-url>
cd MeaCore Quest
npm install

# Desarrollo
npm run dev          # Inicia servidor en http://localhost:3000

# Producción
npm run build        # Compila frontend + backend
npm start            # Inicia servidor de producción
```

### Cliente Godot
```bash
cd godot-project

# Abrir con Godot 4.7 .NET Edition
# El proyecto se compila automáticamente al abrir

# Para desarrollo con .NET:
dotnet build         # Compila scripts C#
dotnet run           # Ejecuta desde terminal (opcional)
```

---

## 📁 Estructura de Assets

### Mapa/ (Tilesets 16x16)
- `cave_tileset.png` - Paredes, suelo, estalactitas, agua subterránea
- `dungeon_tileset.png` - Ladrillos, trampas, cofres, runas, puertas
- `forest_tileset.png` - Hierba, árboles, flores, agua, bordes

### Personajes/ (Animaciones 32x32 por clase)
- `archer_sheet.png` - Idle, caminar, atacar, esquivar, habilidad, muerte
- `healer_sheet.png` - Idle, caminar, sanar, buff, esquivar, muerte
- `mage_sheet.png` - Idle, caminar, lanzar, canalizar, esquivar, muerte
- `paladin_sheet.png` - Idle, caminar, golpear, aura, bloquear, muerte
- `rogue_sheet.png` - Idle, caminar, apuñalar, sigilo, esquivar, muerte
- `warrior_sheet.png` - Idle, caminar, golpear, bloquear, definitiva, muerte

### Habilidades/ (Efectos 32x32/64x64)
- `archer_rogue_skills.png` - Flechas, trampas, veneno, sombra
- `mage_healer_skills.png` - Fuego, hielo, rayo, sanación, escudos
- `warrior_paladin_skills.png` - Golpes, ondas, auras, luz divina

### Enemigos/ (32x32/64x64 + audio)
- `goblin_sheet.png`, `skeleton_sheet.png`, `slime_sheet.png`
- `spider_sheet.png`, `boss_void_overlord_sheet.png`
- `void_overlord_theme.mp3` - Música de jefe

---

## 🔧 Configuración

### Variables de Entorno (.env.local)
```env
# Opcional: Puerto del servidor (default: 3000)
PORT=3000

# Opcional: URL base para API (default: http://localhost:3000)
VITE_API_URL=http://localhost:3000
```

### Godot Project Settings
- **Renderizador**: Forward+ (requerido para shaders 2D)
- **Autoloads**: NetworkManager, Telemetry, AntiCheat
- **Red**: OpenVPN relay habilitado, timeout TCP 30s

---

## 🌐 Red P2P

MeaCore Quest usa **ENet** sobre **ZeroTier/OpenVPN** para crear una malla P2P:
- Sin servidor autoritativo de combate
- Validación distribuida con reconciliación de estado
- Matchmaking vía API web, conexión directa P2P
- NAT traversal automático via ZeroTier

```bash
# Unirse a la red ZeroTier (una vez)
zerotier-cli join <NETWORK_ID>

# Verificar conexión
zerotier-cli listnetworks
```

---

## 🧪 Testing

```bash
# Frontend
npm run lint         # TypeScript check
npm test             # Vitest unit tests

# Godot (desde godot-project)
dotnet test          # Tests C# (CombatEngine, etc.)
```

---

## 📦 Modding

La carpeta `mods/` en el directorio del juego permite:
- **Assets**: Sobrescribir tilesets, sprites, audio
- **Scripts**: Extender/modificar lógica GDScript/C#
- **Misiones**: Añadir cadenas de quests personalizadas
- **Objetos/Clases**: Definir nuevo contenido via JSON

Ver `ModSupport.tsx` en el frontend o `/mods/api.md` en el cliente para documentación completa.

---

## 🤝 Contribuir

1. Fork del repositorio
2. Crear rama: `git checkout -b feature/nueva-caracteristica`
3. Commit: `git commit -m 'feat: descripción'`
4. Push: `git push origin feature/nueva-caracteristica`
5. Abrir Pull Request

### Estándares de Código
- **TypeScript**: Strict mode, ESLint + Prettier
- **GDScript**: Godot 4 style guide, tipado estático
- **C#**: .NET 8, nullable enabled, analyzers
- **Commits**: Conventional Commits (feat, fix, docs, refactor, etc.)

---

## 📄 Licencia

MIT License - Ver [LICENSE](LICENSE) para detalles.

---

## 🔗 Enlaces

- **Wiki en juego**: `/wiki` (base de conocimiento local)
- **Dashboard**: `/dashboard` (stats, matchmaking, descargas)
- **Soporte Mods**: `/mod-support` (docs, API, ejemplos)
- **Issues**: GitHub Issues para bugs y features
- **Discord**: [Enlace por añadir]

---

<div align="center">
  <sub>Hecho con ❤️ por la comunidad MeaCore Quest</sub>
  <br>
  <sub>"Los fragmentos del Núcleo esperan..."</sub>
</div>
