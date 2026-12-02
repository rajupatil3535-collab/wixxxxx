Wix Automator — Linux Portable v5.3
====================================

Self-contained: bundles Node.js v22.14.0 + linux native modules
(better-sqlite3, sharp). No install, no internet needed.

THREE ways to run:

1) DESKTOP LINUX (any distro with glibc >= 2.28)
   - Unzip fully:   unzip wix-automator-linux-portable-v5.3.zip
   - cd wix-automator/
   - bash start.sh        (or:  chmod +x start.sh && ./start.sh)
   - Browser opens to http://localhost:3000/  (best-effort; else open it manually)

2) REPLIT
   - Create a new Repl (template: "Bash" or "Node.js").
   - Drag wix-automator-linux-portable-v5.3.zip into the Replit files panel
     (or upload via Replit shell: unzip the file).
   - The included .replit file sets:  run = "bash start.sh"
   - Click Run. Replit injects $PORT; the server binds 0.0.0.0:$PORT so the
     Replit webview shows the dashboard automatically.
   - If you hit a glibc/libstdc++ error, add a replit.nix:
         { pkgs }: { deps = [ pkgs.stdenv.cc.cc.lib ]; }

3) z CHAT SIDE-PANE PREVIEW (or any Linux host that exposes a port)
   - Unzip on the host, then run:   bash start.sh
   - The server binds 0.0.0.0:$PORT (PORT=3000 unless overridden by env).
   - The side pane / proxy points at http://<host>:$PORT/

NOTES
-----
- Control inbox (for the "Test All API Keys" feature) was removed before
  public upload. After first launch, configure it in the UI: Test-All panel
  -> enter your Gmail address + app password.
- Database ships clean (0 keys, proxy disabled) at db/custom.db.
- The bundled node binary is at node-portable/bin/node (v22.14.0, ABI 127).
  Do NOT delete node-portable/ — the native modules only load under this node.
- Stop the server: Ctrl+C in the terminal that ran start.sh.
