#include "global.h"
#include "structs/MapMenu.h"
#include "structs/ObjAnime.h"
#include "game/gfx.h"
#include "structs/DuelFieldState.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

extern const u8 ui_duel_arrow_parts[], ui_duel_coin[], ui_duel_coin_layout[];
extern const u16 ui_duel_coin_pal[];
void BgResetOffsets(void);
void F_080E3DA8(void *dst, const void *tiles, u16 width, u16 height, u16 stride);
void ObjAnimeInit(struct ObjAnime *obj, const void *layout, u32 tile_palette, u16 preloaded);
void ObjAnimeSetAnim(struct ObjAnime *obj, u16 anim, u16 loop);

/* loads the two coins of the coin toss, heads and tails */
void F_0809BA5C(void) {
    struct ObjAnime *heads, *tails;
    u16 *colors;

    SysState.unk_174 = 1;
    REG_DISPCNT = 0;
    BgResetOffsets();
    F_080E3DA8((u8 *)&OBJ_VRAM + 0x7A00, ui_duel_arrow_parts + 0xA0, 1, 1, 4);
    colors = (u16 *)&OBJ_PLTT + 0xA0;
    colors[1] = 0;
    colors[15] = 0x1CE7;
    LoadTiles2D((u8 *)&OBJ_VRAM + 0x4000, ui_duel_coin, 16, 10);
    LoadDataInWordChuncks((u16 *)&OBJ_PLTT + 0x70, ui_duel_coin_pal, 32);
    heads = &DuelFieldState.screen_object;
    ObjAnimeInit(heads, ui_duel_coin_layout, OBJ_TILE_PALETTE(0x200, 7), 1);
    tails = &DuelFieldState.unk_38;
    ObjAnimeInit(tails, ui_duel_coin_layout, OBJ_TILE_PALETTE(0x200, 7), 1);
    heads->tiles_2d = 1;
    tails->tiles_2d = 1;
    heads->speed = SAVE_ANIMATION_SPEED / 2 + 1;
    tails->speed = SAVE_ANIMATION_SPEED / 2 + 1;
    ObjAnimeSetAnim(heads, 5, 1);
    ObjAnimeSetAnim(tails, 3, 1);
}
