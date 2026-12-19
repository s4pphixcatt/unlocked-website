# android — self-contained wasmdroid (Android 17 / LineageOS 24) on the web

This folder contains everything needed to run Android 17 in a browser tab, with
`index.html` at the top level and all paths adjusted so it works on its own:

```
android/
├── index.html          # built web page
├── _headers            # COOP/COEP/CORP isolation headers
├── licenses.md
├── assets/             # JS, CSS, fonts, WebAssembly runtime + virgl GL renderer
├── _android/           # Android kernel bundle (unkernel.wasm)
├── start.sh            # starts the local server (http://127.0.0.1:8497/)
├── serve.mjs           # static site + /session + /files/ + /lineage/ + /share/ server
├── worker/             # Worker logic used by serve.mjs (bucket routes, share rooms)
├── lib/ws-server.ts    # WebSocket helper for /share/
├── image/
│   ├── android.erofs   # Android 17 (LineageOS 24) system image, served at /files/distros/android.erofs
│   └── android.id      # image id
└── (optional) set/     # snapshot sets: <res>/<look>/{home.kwsnap.gz,data.kwsparse.gz}
```

The server only exposes the page files (`index.html`, `licenses.md`, `assets/`,
`_android/`) statically; the image is served through the `/files/` route (with a
session cookie), and the worker/lib folders are not public.

## Run

```sh
./start.sh
# then open http://127.0.0.1:8497/ in Chromium
```

`PORT=9000 ./start.sh` changes the port. The page cold-boots Android (~1 min)
because no snapshot set is included; drop matching snapshot sets into `set/` to
enable fast restore.

Chromium flags that matter for performance:

```
--enable-features=SharedArrayBuffer,JSPI --enable-unsafe-webgpu --ignore-gpu-blocklist --enable-gpu-rasterization
```

Guest internet (Wisp) is optional: pass `?wisp=ws://host:port` in the URL.
