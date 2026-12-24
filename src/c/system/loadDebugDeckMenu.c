#include "global.h"
#include "structs/DeckScreenRecord.h"
#include "structs/SysState.h"
#include "structs/TextState.h"
#include "game/bg.h"
#include "game/gfx.h"
#include "game/text.h"

extern u8 CurrentDeckScreen[4];
extern const u8 ui_deck_stat_glyphs[];
extern const u16 ui_deck_stat_glyphs_pal[];
void FadeScreenToBlack(void);
void F_080E27CC(void);
void DrawStringOnMap(u16 width, u16 position, u32 color, const char *text);

/* shows the debug menu's list of decks */
s32 LoadDebugDeckMenu(void) {
    u16 *map;
    u16 tile;
    s32 i;

    FastClearMemory(CurrentDeckScreen, sizeof CurrentDeckScreen);
    FadeScreenToBlack();
    map = (u16 *)&VRAM;
    FastClearMemory(map, 0x10000);
    FastClearMemory(&OAM, 0x400);
    F_080E27CC();
    REG_DISPCNT = 0;
    SysState.unk_174 = 0;
    REG_BG0CNT = 7;
    TextState.ascii = 0;
    TextState.large = 0;
    SELECT_FONT_GLYPHS();
    tile = 2;
    for (i = 0; i < 0x400; i++) map[i] = tile++;
    FastClearMemory((u8 *)&VRAM + 0x4040, 0x5000);
    for (i = 0; i <= 3u; i++) {
        u16 x = 9, x2 = 8;

        DrawStringOnMap(2, x | (u8)(i * 16 + 4) << 8, 15, deck_screen_records[i].name);
        DrawStringOnMap(2, x2 | (u8)(i * 16 + 3) << 8, 7, deck_screen_records[i].name);
    }
    LoadDataInWordChuncks((u8 *)&OBJ_VRAM + 0x5980, ui_deck_stat_glyphs, 320);
    LoadDataInWordChuncks((u16 *)&OBJ_PLTT + 48, ui_deck_stat_glyphs_pal, 32);
    REG_DISPCNT = DISPCNT_BG0 | DISPCNT_OBJ;
    return 1;
}
