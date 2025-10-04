import { useEffect, useRef } from 'react';
import { useAuth } from '../contexts/AuthContext';
import { LogOut } from 'lucide-react';

export function ChorApp() {
  const iframeRef = useRef<HTMLIFrameElement>(null);
  const { signOut, user } = useAuth();

  useEffect(() => {
    if (iframeRef.current) {
      iframeRef.current.src = '/GENIUSPEACE.html';
    }
  }, []);

  return (
    <div className="fixed inset-0 bg-black">
      <div className="absolute top-4 right-4 z-50 flex items-center gap-3">
        <span className="text-gray-400 text-sm">{user?.email}</span>
        <button
          onClick={signOut}
          className="flex items-center gap-2 px-4 py-2 bg-gradient-to-r from-gray-800 to-gray-900 hover:from-gray-700 hover:to-gray-800 text-white rounded-lg border border-gray-600 transition-all"
        >
          <LogOut size={16} />
          <span className="text-sm">Sign Out</span>
        </button>
      </div>

      <iframe
        ref={iframeRef}
        title="Chordinator Piano"
        className="w-full h-full border-none"
        style={{ border: 'none' }}
      />
    </div>
  );
}
