#include "global.h"
#include "sheets.h"
#include "game/duel_tiles.h"
#include "structs/ObjAnime.h"
#include "structs/TextState.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/DuelFieldState.h"

extern const u16 ui_duel_text_phases_pal_0[];
extern const void *const duel_text_phases_tiles[]; /* Japanese, English */
extern const void *const duel_text_phases_layouts[];

void StartPhaseNameAnimation(u16 phase) {
    u32 english = !IS_JAPANESE_ROM();
    struct ObjAnime *text;

    LOAD_PALETTES(OBJ_PALETTE(BANNER_PALETTE), ui_duel_text_phases_pal_0, 4);
    LoadTiles2D(OBJ_TILE_ADDRESS(DUEL_TILE_BANNER), duel_text_phases_tiles[english], 16, english ? 13 : 15);
    text = &DuelFieldState.objects[1];
    ObjAnimeInit(text, duel_text_phases_layouts[english], OBJ_TILE_PALETTE(512, 10), 1);
    text->tiles_2d = 1;
    text->speed = 2;
    text->piece_palettes = 1;
    ObjAnimeSetAnim(text, phase, 0);
}
