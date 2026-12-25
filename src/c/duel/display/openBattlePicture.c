#include "global.h"
#include "structs/ObjAnime.h"
#include "game/bg.h"
#include "game/duel.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/DuelFieldState.h"
#include "structs/SaveData.h"
#include "structs/ScreenWork.h"
#include "structs/SpecialWin.h"
#include "structs/SysState.h"

extern const u16 ui_system_debug_font_pal[], bg_menu_c_pal_0[], bg_menu_c_map_0[], bg_menu_c_map_1[];
extern const u8 bg_menu_c[], ui_duel_number_glyphs_pal_spell[], ui_duel_lp_digits[], fx_burst_ring[],
    fx_burst_ring_layout[];
void FadeScreenToBlack(void);
void CopyScreenMap(void *cells, const void *map, u32 size, u32 bank, u32 first_tile);
void LoadBattleCard(s32 side, u8 location);

/* the picture of a battle: the two cards beside each other, with the rings of the blows */
void OpenBattlePicture(u8 mine, u8 theirs) {
    struct ObjAnime *other_ring;
    struct ObjAnime *ring;

    FastClearMemory(&VRAM, 0x4000);
    BgResetOffsets();
    FadeScreenToBlack();
    SetTextCanvas(&SpecialWinScreen);
    ClearSprites(&ScreenWork);
    REG_DISPCNT = 0;
    SysState.unk_174 = 1;
    REG_BG0CNT = 0x8086;
    REG_BG1CNT = 0x8286;
    REG_BG2CNT = 0x040D;
    REG_BG3CNT = 0x050F;
    LoadDataInWordChuncks(&PLTT, ui_system_debug_font_pal, 32);
    if (mine != LOCATION_NONE) LoadBattleCard(0, mine);
    if (theirs != LOCATION_NONE) LoadBattleCard(1, theirs);
    FastClearMemory((u8 *)&VRAM + 0xC000, 64);
    LoadDataInWordChuncks((u8 *)&PLTT + 13 * 32, bg_menu_c_pal_0, 32);
    LoadDataInWordChuncks((u8 *)&VRAM + 0xC040, bg_menu_c, 0x1220);
    CopyScreenMap((u8 *)&VRAM + 0x2000, bg_menu_c_map_0, 0x141E, 0, 1);
    CopyScreenMap((u8 *)&VRAM + 0x2800, bg_menu_c_map_1, 0x141E, 0, 1);
    LoadDataInWordChuncks((u8 *)&OBJ_PLTT + 32, ui_duel_number_glyphs_pal_spell, 64);
    LoadDataInWordChuncks((u8 *)&OBJ_PLTT + 3 * 32, ui_duel_number_glyphs_pal_spell - 128, 32);
    LoadTiles2D(OBJ_TILE_ADDRESS(0x20), ui_duel_lp_digits, 26, 2);
    LoadTiles2D(OBJ_TILE_ADDRESS(0x220), fx_burst_ring, 16, 15);
    other_ring = &DuelFieldState.objects[1];
    ObjAnimeInit(other_ring, fx_burst_ring_layout, OBJ_TILE_PALETTE(0x220, 3), 1);
    ring = &DuelFieldState.objects[0];
    ObjAnimeInit(ring, fx_burst_ring_layout, OBJ_TILE_PALETTE(0x220, 3), 1);
    other_ring->tiles_2d = 1;
    ring->tiles_2d = 1;
    other_ring->speed = SAVE_ANIMATION_SPEED + 1;
    ring->speed = SAVE_ANIMATION_SPEED + 1;
    ObjAnimeSetAnim(other_ring, 0, 0);
    ObjAnimeSetAnim(ring, 0, 0);
    REG_BG0VOFS = -192;
    REG_BG1VOFS = 192;
    REG_BG0HOFS = 4;
    REG_BG1HOFS = -4;
    REG_DISPCNT |= DISPCNT_BG0 | DISPCNT_BG1 | DISPCNT_BG2 | DISPCNT_BG3 | DISPCNT_OBJ;
    DuelFieldState.show_step = 0;
    DuelFieldState.scratch = 0;
}
