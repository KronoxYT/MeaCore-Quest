import { BrowserRouter as Router, Routes, Route, Link, useLocation } from 'react-router-dom';
import { Shield, BookOpen, Activity, LayoutDashboard, FileCode2, Home as HomeIcon } from 'lucide-react';
import { motion, AnimatePresence } from 'motion/react';
import { cn } from './lib/utils';
import Home from './pages/Home';
import Wiki from './pages/Wiki';
import Dashboard from './pages/Dashboard';
import ModSupport from './pages/ModSupport';

function TopNav() {
  const location = useLocation();
  const links = [
    { name: 'Home', to: '/', icon: HomeIcon },
    { name: 'Dashboard', to: '/dashboard', icon: LayoutDashboard },
    { name: 'Wiki & API', to: '/wiki', icon: BookOpen },
    { name: 'Mod Support', to: '/mods', icon: FileCode2 },
  ];

  return (
    <header className="sticky top-0 z-50 bg-black/80 backdrop-blur-md border-b border-zinc-800">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div className="flex items-center justify-between h-16">
          <div className="flex items-center gap-3">
            <Shield className="w-8 h-8 text-emerald-500" />
            <Link to="/" className="text-xl font-bold font-display text-zinc-100 tracking-wider">
              MEACORE<span className="text-emerald-500 text-sm">QUEST</span>
            </Link>
          </div>
          
          <nav className="hidden md:flex items-center space-x-1">
            {links.map((link) => {
              const isActive = location.pathname === link.to;
              const Icon = link.icon;
              return (
                <Link
                  key={link.name}
                  to={link.to}
                  className={cn(
                    "relative flex items-center gap-2 px-3 py-2 rounded-lg transition-all duration-200 text-sm font-medium",
                    isActive ? "text-emerald-400" : "text-zinc-400 hover:bg-zinc-800/50 hover:text-zinc-100"
                  )}
                >
                  <Icon className={cn("w-4 h-4", isActive ? "text-emerald-400" : "text-zinc-500")} />
                  {link.name}
                  {isActive && (
                    <motion.div
                      layoutId="topnav-indicator"
                      className="absolute bottom-0 left-0 right-0 h-0.5 bg-emerald-500"
                      initial={false}
                      transition={{ type: "spring", stiffness: 300, damping: 30 }}
                    />
                  )}
                </Link>
              );
            })}
          </nav>

          <div className="hidden md:flex items-center">
            <div className="flex items-center gap-2 px-3 py-1.5 bg-emerald-500/10 rounded-full border border-emerald-500/20">
              <Activity className="w-3 h-3 text-emerald-400 animate-pulse" />
              <span className="text-[10px] font-mono text-emerald-400">P2P NETWORK ONLINE</span>
            </div>
          </div>
        </div>
      </div>

      {/* Mobile Nav */}
      <div className="md:hidden flex overflow-x-auto border-t border-zinc-800/50 p-2 gap-1 bg-black">
        {links.map((link) => {
          const isActive = location.pathname === link.to;
          const Icon = link.icon;
          return (
            <Link
              key={link.name}
              to={link.to}
              className={cn(
                "flex flex-col items-center justify-center p-2 rounded-lg flex-1 min-w-[70px]",
                isActive ? "bg-emerald-500/10 text-emerald-400" : "text-zinc-400 hover:bg-zinc-800/50"
              )}
            >
              <Icon className="w-5 h-5 mb-1" />
              <span className="text-[10px] font-bold tracking-wider">{link.name}</span>
            </Link>
          )
        })}
      </div>
    </header>
  );
}

function MainLayout() {
  const location = useLocation();
  
  return (
    <div className="flex flex-col min-h-screen bg-black text-zinc-300 font-sans">
      <TopNav />
      <main className="flex-1 flex flex-col">
        <AnimatePresence mode="wait">
          <motion.div
            key={location.pathname}
            initial={{ opacity: 0, y: 10 }}
            animate={{ opacity: 1, y: 0 }}
            exit={{ opacity: 0, y: -10 }}
            transition={{ duration: 0.2 }}
            className="flex-1 max-w-7xl mx-auto w-full p-4 md:p-8"
          >
            <Routes location={location}>
              <Route path="/" element={<Home />} />
              <Route path="/dashboard" element={<Dashboard />} />
              <Route path="/wiki" element={<Wiki />} />
              <Route path="/mods" element={<ModSupport />} />
            </Routes>
          </motion.div>
        </AnimatePresence>
      </main>
    </div>
  );
}

export default function App() {
  return (
    <Router>
      <MainLayout />
    </Router>
  );
}
