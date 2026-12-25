#include "global.h"
#include "game/gfx.h"
#include "structs/EndingScreen.h"

extern const u8 scene_ending_congratulations[], scene_ending_king_of_games_title[];
void DrawPictureOnScreen(u32, u32, u32, const void *scene, u32);

s32 LoadCongratulations(void) {
    REG_BLDCNT = CONGRATULATIONS_BLEND;
    REG_BLDALPHA = BLDALPHA_BUILD(0, BLEND_FULL);
    REG_WIN0H = WINDOW_RANGE(0, 240);
    REG_WIN0V = WINDOW_RANGE(32, 60);
    REG_WIN1H = WINDOW_RANGE(0, 240);
    REG_WIN1V = WINDOW_RANGE(32, 32);
    REG_WININ = WINCNT_BUILD(WINCNT_ALL | WINCNT_BLD, WINCNT_ALL);
    REG_WINOUT = WINCNT_BG0 | WINCNT_BG1 | WINCNT_BG3 | WINCNT_OBJ | WINCNT_BLD;
    REG_DISPCNT |= DISPCNT_BG2 | DISPCNT_WIN0 | DISPCNT_WIN1;
    DrawPictureOnScreen(131, 48, 245, scene_ending_congratulations, 0x1D00);
    DrawPictureOnScreen(355, 64, 155, scene_ending_king_of_games_title, 0x1D00);
    return 1;
}
