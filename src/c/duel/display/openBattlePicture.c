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
    REG_BG0CNT = BGCNT_PRIO(2) | BGCNT_CHARBASE(1) | BGCNT_SCREENBASE(0) | BGCNT_8BPP | BGCNT_REG_32x64;
    REG_BG1CNT = BGCNT_PRIO(2) | BGCNT_CHARBASE(1) | BGCNT_SCREENBASE(2) | BGCNT_8BPP | BGCNT_REG_32x64;
    REG_BG2CNT = BGCNT_PRIO(1) | BGCNT_CHARBASE(3) | BGCNT_SCREENBASE(4);
    REG_BG3CNT = BGCNT_PRIO(3) | BGCNT_CHARBASE(3) | BGCNT_SCREENBASE(5);
    LoadDataInWordChuncks(&PLTT, ui_system_debug_font_pal, 32);
    if (mine != LOCATION_NONE) LoadBattleCard(0, mine);
    if (theirs != LOCATION_NONE) LoadBattleCard(1, theirs);
    FastClearMemory(BG_TILE_ADDRESS(3, 0), 64);
    LoadDataInWordChuncks(BG_PALETTE(13), bg_menu_c_pal_0, 32);
    LoadDataInWordChuncks(BG_TILE_ADDRESS(3, 2), bg_menu_c, 0x1220);
    CopyScreenMap(BG_MAP(4), bg_menu_c_map_0, 0x141E, 0, 1);
    CopyScreenMap(BG_MAP(5), bg_menu_c_map_1, 0x141E, 0, 1);
    LoadDataInWordChuncks(OBJ_PALETTE(1), ui_duel_number_glyphs_pal_spell, 64);
    LoadDataInWordChuncks(OBJ_PALETTE(3), ui_duel_number_glyphs_pal_spell - 128, 32);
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
