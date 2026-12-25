#ifndef GAME_BOOT_SCREENS_H
#define GAME_BOOT_SCREENS_H

#include "game/gfx.h"
#include "structs/SysState.h"

extern const u8 boot_screen_konami[];
extern const u8 boot_screen_jp[];

void ShowBitmapScreen(const void *screen);
s32 FadeOutToWhite(u32 speed);
s32 FadeInFromWhite(u32 speed);
u16 FadeOut(u32 speed);

#define BOOT_SCREEN_FRAMES 120

#define SHOW_KONAMI_LOGO()                \
    ShowBitmapScreen(boot_screen_konami); \
    REG_BG2CNT = BGCNT_PRIO(1);           \
    REG_DISPCNT = DISPCNT_MODE4 | DISPCNT_BG2

/* the frames the screen has been shown for */
static inline u32 CountBootScreenFrame(void) {
    u32 frames = SysState.step_3;
    frames++;
    SysState.step_3 = frames;
    return frames & 0xFF;
}

#endif
