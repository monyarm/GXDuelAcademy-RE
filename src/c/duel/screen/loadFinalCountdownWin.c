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

    FastClearMemory((u8 *)&VRAM + 0xB000, 0x5000);
    SetScreenWhite();
    REG_DISPCNT = 0;
    SysState.unk_174 = 1;
    REG_BG0CNT = 4;
    REG_BG1CNT = 0xDC01;
    REG_BG2CNT = 0xD802;
    REG_BG3CNT = 0x9603;
    LoadDataInWordChuncks((u8 *)&VRAM + 0x20, bg_final_countdown, 0x7D80);
    LoadDataInWordChuncks(&PLTT, bg_final_countdown_pal_0, 128);
    CopyScreenMap((u8 *)&VRAM + 0xB000, bg_final_countdown_map_0, 0x2620, 0, 0);
    for (i = 0; i <= 3; i++)
        CopyScreenMap((u8 *)&VRAM + 0xC000 + i * 0x800,
                      bg_final_countdown_map_1 + ((i & 1) << 1 | (i & 2) >> 1) * 0x800, 0x2020, 0, 0);
    for (i = 0; i <= 3; i++)
        CopyScreenMap((u8 *)&VRAM + 0xE000 + i * 0x800,
                      bg_final_countdown_map_2 + ((i & 1) << 1 | (i & 2) >> 1) * 0x800, 0x2020, 0, 0);
    LoadTiles2D((u8 *)&OBJ_VRAM + 0x400, fx_spiral, 16, 6);
    LoadTiles2D((u8 *)&OBJ_VRAM + 0x600, fx_wipe_mask, 16, 13);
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
