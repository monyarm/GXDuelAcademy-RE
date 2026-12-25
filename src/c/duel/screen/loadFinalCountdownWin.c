#include "global.h"
#include "audio_ids.h"
#include "game/bg.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/SpecialWin.h"
#include "structs/SysState.h"

/* where a BG starts to show */
struct BgOffset
{
    u16 x, y;
};

extern const u8 bg_final_countdown[], bg_final_countdown_pal_0[], fx_spiral[], fx_wipe_mask[],
    fx_spiral_pal_0[], fx_spiral_layout[], fx_wipe_mask_layout[];
extern const u8 bg_final_countdown_map_0[], bg_final_countdown_map_1[], bg_final_countdown_map_2[];
void SetScreenWhite(void);
void CopyScreenMap(void *cells, const void *map, u32 size, u32 bank, u32 first_tile);
void PlayMusic(u32 music);

void LoadFinalCountdownWin(void) {
    s32 i;

    FastClearMemory(BG_TILE_ADDRESS(2, 0x180), 0x5000);
    SetScreenWhite();
    REG_DISPCNT = 0;
    SysState.unk_174 = 1;
    REG_BG0CNT = BGCNT_PRIO(0) | BGCNT_CHARBASE(1) | BGCNT_SCREENBASE(0);
    REG_BG1CNT = BGCNT_PRIO(1) | BGCNT_CHARBASE(0) | BGCNT_SCREENBASE(28) | BGCNT_REG_64x64;
    REG_BG2CNT = BGCNT_PRIO(2) | BGCNT_CHARBASE(0) | BGCNT_SCREENBASE(24) | BGCNT_REG_64x64;
    REG_BG3CNT = BGCNT_PRIO(3) | BGCNT_CHARBASE(0) | BGCNT_SCREENBASE(22) | BGCNT_REG_32x64;
    LoadDataInWordChuncks(BG_TILE_ADDRESS(0, 1), bg_final_countdown, 0x7D80);
    LoadDataInWordChuncks(&PLTT, bg_final_countdown_pal_0, 128);
    CopyScreenMap(BG_MAP(22), bg_final_countdown_map_0, 0x2620, 0, 0);
    for (i = 0; i <= 3; i++)
        CopyScreenMap(BG_MAP(0x18 + i), bg_final_countdown_map_1 + ((i & 1) << 1 | (i & 2) >> 1) * 0x800,
                      0x2020, 0, 0);
    for (i = 0; i <= 3; i++)
        CopyScreenMap(BG_MAP(0x1C + i), bg_final_countdown_map_2 + ((i & 1) << 1 | (i & 2) >> 1) * 0x800,
                      0x2020, 0, 0);
    LoadTiles2D(OBJ_TILE_ADDRESS(0x20), fx_spiral, 16, 6);
    LoadTiles2D(OBJ_TILE_ADDRESS(0x30), fx_wipe_mask, 16, 13);
    LoadDataInWordChuncks(&OBJ_PLTT, fx_spiral_pal_0, 64);
    ObjAnimeInit(GetWinEffect(0), fx_spiral_layout, OBJ_TILE_PALETTE(0x20, 0), 1);
    ObjAnimeInit(GetWinEffect(1), fx_wipe_mask_layout, OBJ_TILE_PALETTE(0x30, 1), 1);
    for (i = 0; i <= 1; i++) {
        GetWinEffect(i)->tiles_2d = 1;
        ObjAnimeSetAnim(GetWinEffect(i), 0, i);
    }
    GetWinEffect(1)->obj_mode = 1;
    for (i = 0; i <= 1; i++) {
        ((struct BgOffset *)&REG_BG2HOFS)[i].y = 136;
        ((struct BgOffset *)&REG_BG2HOFS)[i].x = 8;
    }
    REG_DISPCNT = DISPCNT_BG2 | DISPCNT_BG3 | DISPCNT_OBJ;
    PlayMusic(MUSIC_FINAL_COUNTDOWN_WIN);
}
