#include "global.h"

extern u32 scene_ending_congratulations;
extern u32 scene_ending_king_of_games_title;

s32 F_080DB0F0(void) {
    volatile u16 *v0;
    REG_BLDCNT = 14916;
    REG_BLDALPHA = 128 << 5;
    REG_WIN0H = 240;
    REG_WIN0V = 8252;
    REG_WIN1H = 240;
    *(u16 *)((u32)&REG_BLDALPHA - 14 + 2) = 8224;
    *(u16 *)((u32)&REG_BLDALPHA - 14 + 2 + 2) = 8252 - 253;
    *(u16 *)((u32)&REG_BLDALPHA - 14 + 2 + 2 + 2) = 59;
    v0 = (u16 *)&REG_DISPCNT;
    *v0 = *v0 | 200 << 7;
    DrawPictureOnScreen(131, 48, 245, &scene_ending_congratulations, 232 << 5);
    DrawPictureOnScreen(355, 64, 155, &scene_ending_king_of_games_title, 232 << 5);
    return 1;
}
