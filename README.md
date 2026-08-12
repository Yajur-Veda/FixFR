<div align="center">

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:09090b,50:18181b,100:00e5ff&height=160&section=header&text=FixFr&fontSize=72&fontColor=fafafa&animation=twinkling" alt="FixFr" width="100%" />

<br />

<sub><code>SYS::CIVIC_ROUTER_v1.0</code> · <code>STATUS::ONLINE</code> · <code>REGION::IN</code></sub>

<br /><br />

**Fix, for real.** Who owns this civic problem?

<br />

Neural civic routing for India — describe your problem in plain English, receive the responsible authority, official complaint channel, and escalation path.

<br /><br />

[![Live](https://img.shields.io/badge/▶_LIVE-shubhransh--gupta.github.io%2FFixFR-00e5ff?style=for-the-badge&logo=githubpages&logoColor=white)](https://shubhransh-gupta.github.io/FixFR)
[![Stack](https://img.shields.io/badge/Stack-React_19_·_Vite_·_TS-7c3aed?style=for-the-badge)](./ARCHITECTURE.md)
[![License](https://img.shields.io/badge/License-MIT-22c55e?style=for-the-badge)](./LICENSE)
[![Static](https://img.shields.io/badge/Deploy-100%25_Static-f97316?style=for-the-badge&logo=cloudflare&logoColor=white)](#-system-architecture)
[![No Backend](https://img.shields.io/badge/Backend-NONE-18181b?style=for-the-badge)](./ARCHITECTURE.md)

</div>

---

## ◈ Signal Flow

```mermaid
flowchart LR
    A["🗣️ PROBLEM<br/><i>plain English</i>"] --> B["🏛️ AUTHORITY<br/><i>who owns it</i>"]
    B --> C["📡 CHANNEL<br/><i>official portal</i>"]
    C --> D["📋 PAYLOAD<br/><i>what to submit</i>"]
    D --> E["⬆️ ESCALATION<br/><i>if ignored</i>"]

    style A fill:#09090b,stroke:#00e5ff,stroke-width:2px,color:#fafafa
    style B fill:#09090b,stroke:#7c3aed,stroke-width:2px,color:#fafafa
    style C fill:#09090b,stroke:#22c55e,stroke-width:2px,color:#fafafa
    style D fill:#09090b,stroke:#eab308,stroke-width:2px,color:#fafafa
    style E fill:#09090b,stroke:#f97316,stroke-width:2px,color:#fafafa
```

```
  PROBLEM ──► AUTHORITY ──► CHANNEL ──► PAYLOAD ──► ESCALATION
     │            │            │           │            │
  describe    who owns     official     what to      if ignored
  in English    it         portal       submit
```

> **⚠ TRANSMISSION NOTICE**  
> FixFr is **not** a government portal. It does not submit complaints, store user data, or impersonate any department.  
> Routing intelligence only. Zero persistence. Zero impersonation.

---

## ◈ Boot Sequence

```bash
# ▸ CLONE
git clone https://github.com/shubhransh-gupta/FixFR.git && cd FixFR

# ▸ INSTALL
npm install

# ▸ IGNITE
npm run dev
```

<details>
<summary><code>▸ PRODUCTION BUILD</code></summary>

<br />

```bash
npm run build
npm run preview
```

</details>

<details>
<summary><code>▸ GITHUB PAGES DEPLOY</code></summary>

<br />

```bash
npm run build:pages
```

</details>

---

## ◈ Coverage Matrix

```
╔══════════╦═══════════════════╦═══════════════════╦════════════╗
║ SECTOR   ║ LOCATION          ║ STATE             ║ STATUS     ║
╠══════════╬═══════════════════╬═══════════════════╬════════════╣
║ BLR-01   ║ Bengaluru         ║ Karnataka         ║ ● ONLINE   ║
║ MYS-01   ║ Mysuru            ║ Karnataka         ║ ● ONLINE   ║
║ LKO-01   ║ Lucknow           ║ Uttar Pradesh     ║ ● ONLINE   ║
║ NOI-01   ║ Noida             ║ Uttar Pradesh     ║ ● ONLINE   ║
║ BOM-01   ║ Mumbai            ║ Maharashtra       ║ ● ONLINE   ║
║ DEL-01   ║ Delhi             ║ Delhi             ║ ● ONLINE   ║
╚══════════╩═══════════════════╩═══════════════════╩════════════╝
```

Coverage expands per jurisdiction. See [DATA.md](./DATA.md) before adding new sectors.

---

## ◈ Problem Taxonomy

<table>
<tr>
<td align="center"><code>GARBAGE</code></td>
<td align="center"><code>STREET_LIGHTS</code></td>
<td align="center"><code>ROADS</code></td>
<td align="center"><code>WATER</code></td>
<td align="center"><code>DRAINAGE</code></td>
</tr>
<tr>
<td align="center"><code>NOISE</code></td>
<td align="center"><code>CONSTRUCTION</code></td>
<td align="center"><code>ANIMALS</code></td>
<td align="center"><code>TRAFFIC</code></td>
<td align="center"><code>ENCROACHMENT</code></td>
</tr>
</table>

Each category maps to jurisdiction-specific routing rules in `/data/problems.json`.

---

## ◈ System Architecture

```mermaid
flowchart TB
    subgraph CLIENT["🖥 CLIENT — browser only"]
        UI["React 19 UI"]
        ENG["Routing Engine<br/>/src/engine"]
        MAP["Leaflet + OSM"]
    end

    subgraph DATA["📦 STATIC DATA — /data"]
        AUTH["authorities.json"]
        PROB["problems.json"]
        LOC["locations.json"]
        ESC["escalation.json"]
    end

    subgraph DEPLOY["☁ EDGE DELIVERY"]
        GH["GitHub Actions"]
        CDN["GitHub Pages CDN"]
    end

    UI --> ENG
    ENG --> AUTH & PROB & LOC & ESC
    UI --> MAP
    GH --> CDN --> CLIENT

    style CLIENT fill:#18181b,stroke:#00e5ff,color:#fafafa
    style DATA fill:#18181b,stroke:#7c3aed,color:#fafafa
    style DEPLOY fill:#18181b,stroke:#22c55e,color:#fafafa
```

```
┌──────────────────────────────────────────────────────────────┐
│  CLIENT ONLY — zero backend · zero API keys · zero auth      │
├──────────────────────────────────────────────────────────────┤
│  UI Layer      │  React 19 + TypeScript + Vite               │
│  Engine        │  Client-side router in /src/engine          │
│  Data Layer    │  Static JSON datasets in /data              │
│  Geospatial    │  Leaflet + OpenStreetMap                    │
│  Deploy Target │  GitHub Pages — CDN edge delivery           │
└──────────────────────────────────────────────────────────────┘
```

| Subsystem | Path | Function |
|-----------|------|----------|
| Classifier | `src/engine/classifier.ts` | Keyword → category mapping |
| Router | `src/engine/router.ts` | Rules → authority resolution |
| Questions | `src/engine/questions.ts` | Progressive context refinement |
| Locations | `src/lib/location.ts` | Jurisdiction resolution |
| Datasets | `data/` | Authorities, problems, escalation |

Full schematics → [ARCHITECTURE.md](./ARCHITECTURE.md)

---

## ◈ Join the Network

The routing graph grows through community PRs — new jurisdictions, authorities, and rules.

| Resource | Purpose |
|----------|---------|
| [CONTRIBUTING.md](./CONTRIBUTING.md) | Contribution protocol |
| [DATA.md](./DATA.md) | Data schema & verification standards |

```
⚡ DATA INTEGRITY PROTOCOL
   Every authority URL must include source + last-verified date.
   Never guess links. Never fabricate portals.
```

---

## ◈ License

MIT — see [LICENSE](./LICENSE).

---

<div align="center">

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:09090b,50:18181b,100:00e5ff&height=80&section=footer&text=Built%20for%20citizens.%20Deployed%20at%20the%20edge.&fontSize=16&fontColor=a1a1aa&animation=twinkling" alt="" width="100%" />

</div>
