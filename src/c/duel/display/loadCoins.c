#include "global.h"
#include "sheets.h"
#include "structs/ObjAnime.h"
#include "game/gfx.h"
#include "structs/DuelFieldState.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

extern const u8 ui_duel_coin_layout[];
extern const u16 ui_duel_coin_pal[];
void BgResetOffsets(void);
void CopyTilesToObjColumns(void *dst, const void *tiles, u16 width, u16 height, u16 stride);
void ObjAnimeInit(struct ObjAnime *obj, const void *layout, u32 tile_palette, u16 preloaded);
void ObjAnimeSetAnim(struct ObjAnime *obj, u16 anim, u16 loop);

void LoadCoins(void) {
    struct ObjAnime *heads, *tails;
    u16 *colors;

    SysState.gfx_flags = GFX_SPRITES;
    REG_DISPCNT = 0;
    BgResetOffsets();
    CopyTilesToObjColumns(OBJ_TILE_ADDRESS(0x3D0), ui_duel_arrow_parts + 0xA0, 1, 1, 4);
    colors = (u16 *)OBJ_PALETTE(10);
    colors[1] = 0;
    colors[15] = 0x1CE7;
    LOAD_SHEET(OBJ_TILE_ADDRESS(0x200), ui_duel_coin);
    LOAD_PALETTES(OBJ_PALETTE(7), ui_duel_coin_pal, 1);
    heads = &DuelFieldState.objects[1];
    ObjAnimeInit(heads, ui_duel_coin_layout, OBJ_TILE_PALETTE(0x200, 7), 1);
    tails = &DuelFieldState.objects[0];
    ObjAnimeInit(tails, ui_duel_coin_layout, OBJ_TILE_PALETTE(0x200, 7), 1);
    heads->tiles_2d = 1;
    tails->tiles_2d = 1;
    heads->speed = SAVE_ANIMATION_SPEED / 2 + 1;
    tails->speed = SAVE_ANIMATION_SPEED / 2 + 1;
    ObjAnimeSetAnim(heads, 5, 1);
    ObjAnimeSetAnim(tails, 3, 1);
}
