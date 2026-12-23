#include "global.h"
#include "structs/ObjAnime.h"
#include "structs/TextState.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/DuelFieldState.h"

extern const u16 ui_duel_text_phases_pal_0[];
extern const void *const duel_text_phases_tiles[]; /* Japanese, English */
extern const void *const duel_text_phases_layouts[];

/* starts the animation of a phase's name */
void F_0808CFD4(u16 phase) {
    u32 english = !IS_JAPANESE_ROM();
    struct ObjAnime *text;

    LoadDataInWordChuncks((u8 *)&OBJ_PLTT + 0x140, ui_duel_text_phases_pal_0, 128);
    LoadTiles2D((u8 *)&OBJ_VRAM + 0x4000, duel_text_phases_tiles[english], 16, english ? 13 : 15);
    text = &DuelFieldState.screen_object;
    ObjAnimeInit(text, duel_text_phases_layouts[english], 10 | (512 << 16), 1);
    text->tiles_2d = 1;
    text->speed = 2;
    text->piece_palettes = 1;
    ObjAnimeSetAnim(text, phase, 0);
}
