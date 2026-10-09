# GX Duel Academy RE

Reverse-engineering and binary-identical reconstruction of Yu-Gi-Oh! GX Duel Academy (GBA).

## Sources

- [Data Crystal](https://datacrystal.tcrf.net/) ROM maps, RAM maps, Notes, TBL, and related pages. Saved under `RE/PreviousGames/datacrystal/`.
- [PokéCommunity: Yu-Gi-Oh! Game Boy ROM Hacking](https://www.pokecommunity.com/threads/yu-gi-oh-game-boy-rom-hacking.527990/). Saved under `RE/PreviousGames/forums/`.
- [testyourmine/ygowct06](https://github.com/testyourmine/ygowct06), pinned commit `5d6ef0c60639fc20cdbb158c3db6da5b2364b42f`.
- [papielguapo/ygodm8](https://github.com/papielguapo/ygodm8), pinned commit `62b6d706ea04e225e308fc098be78269633249a0`.
- [coolstuffinc/yugiohgx-da](https://github.com/coolstuffinc/yugiohgx-da), pinned commit `4c594e5361d719b098fa842496aa2d0cfa66c23f`. Findings will be consulted and credited, not copied or redundantly re-derived.
- [coolstuffinc/yugiohgx-da wiki](https://github.com/coolstuffinc/yugiohgx-da/wiki), commit `e974a0387e081f83a1e63cf38416dc0fdf58ba0a`: RAM struct names (`const.inc`), ROM table labels and two function names used in `src/asm`.
- [ryosbsk/yugioh-card-search](https://github.com/ryosbsk/yugioh-card-search), pinned commit `b123ab42def46b723052966ea5d3dfaa53e16e29`.
- [YGOPRODeck card database API](https://db.ygoprodeck.com/api-guide/), downloaded card statistics keyed by official passcode; GX `src/data/card.json` remains authoritative for order.

Reference ROMs used locally for comparison are not linked or redistributed here; obtain them yourself and verify against the SHA-1 hashes in `RE/PreviousGames/SOURCES.md`.

Additional sources used during reverse engineering will be added here with URLs and relevant attribution.
