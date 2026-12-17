# NZ 1.6 — Counter-Strike 1.6 no Browser

Joga **Counter-Strike 1.6** diretamente em qualquer browser moderno (Chrome, Edge, Firefox) usando **WebAssembly** ([Xash3D FWGS](https://github.com/FWGS/xash3d-fwgs) + [FWGS/cs16-client](https://github.com/FWGS/cs16-client)).

**URL Live:** https://maxiumusextremis.github.io/NZ-1.6/

---

## Como jogar

Os ficheiros de jogo (`valve/` e `cstrike/`) pertencem à Valve e não são distribuídos neste repositório.

1. Abre **https://maxiumusextremis.github.io/NZ-1.6/**.
2. Arrasta o teu ficheiro `valve.zip` (com as pastas `valve/` e `cstrike/` na raiz) para a página.
3. Por defeito, o browser guarda o `valve.zip` em **IndexedDB** — nas visitas seguintes arranca automaticamente sem voltar a pedir o ficheiro.

### Opção alternativa: carregar `valve.zip` por URL

Se alojes o `valve.zip` num servidor com CORS ativo (ex.: Cloudflare R2), podes passar o URL diretamente:

```text
https://maxiumusextremis.github.io/NZ-1.6/?zip=https://teu-dominio.com/valve.zip
```

---

## Como criar o `valve.zip`

### A partir da tua instalação Steam
Comprime as pastas `valve` e `cstrike` (dentro de `Steam/steamapps/common/Half-Life/`) num único ficheiro `valve.zip` com ambas as pastas na raiz:

```text
valve.zip
├── valve/
└── cstrike/
```

### Via script (Linux / macOS com Docker)
```bash
bash scripts/build-valve-zip.sh
```

---

## Correr localmente

```bash
python3 -m http.server 8080
```
Abre `http://localhost:8080` (se colocares `valve.zip` na raiz do projeto, carrega automaticamente).
