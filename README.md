# Obam Olohu, portfolio

Live site: https://olohuobam.github.io/obam_resume_/

Plain HTML and CSS in `index.html`, with a Three.js scene of shipping crates in the header. No framework, and nothing loads from another server.

- `index.html`: content and styles
- `src/scene.js`: 3D scene source
- `scene.js`: built scene, the file the page loads
- `kudiguard/`: public demo of Kudiguard. `demo.json` is made by `scripts/demo.py` in that project
- `resume/`: resume source for Typst. Build it into `Obam-Olohu-Resume.pdf`
- `shots/`: project screenshots, 900 x 506
- `fonts/`: Archivo (SIL Open Font License)

## Change the 3D scene

Edit `src/scene.js`, then rebuild:

```bash
npm install --no-save three@0.170 esbuild
npx esbuild src/scene.js --bundle --minify --format=iife --target=es2020 --outfile=scene.js
```

## Preview

```bash
python3 -m http.server 8000
```

Open http://localhost:8000. The 3D scene needs a server, so opening the file directly shows a plain image instead.
