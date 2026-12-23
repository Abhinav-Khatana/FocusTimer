Emberly focus timer
Run:  python -m http.server 8000   then open http://localhost:8000
(Opening index.html directly also works, but YouTube playback needs the local server or a host.)
Deploy: upload index.html to Netlify, Vercel or GitHub Pages.
Data is stored in your browser (localStorage).

Study rooms: host the folder online (Netlify, Vercel, GitHub Pages) so friends can open the same link.
Rooms use PeerJS and need internet. Keep the host tab open and the screen on.

Install as app: needs the hosted (https) site with all files in this folder. Settings > Install app.

Leaderboard setup (Supabase):
1. In your Supabase project, open SQL Editor, paste supabase.sql and run it.
2. Copy the Project URL and the anon / publishable key (never the service_role or secret key).
3. Put them in the line "const LB={url:'',key:''}" in index.html, then upload the folder again.
