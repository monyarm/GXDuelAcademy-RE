#ifndef GAME_SCREEN_H
#define GAME_SCREEN_H

#include "structs/CardListScreen.h"
#include "structs/SysState.h"

extern u32 IrqHandlerTable[]; /* a handler per interrupt source, in the order IrqHandler tests them */

/* switches the screen's H-blank handler and the display off */
#define STOP_SCREEN()       \
    REG_IME = 0;            \
    REG_IE &= ~IE_HBLANK;   \
    IrqHandlerTable[1] = 0; \
    REG_IME = 1;            \
    REG_DISPCNT = 0

/* the last step of a screen: these have identical copies in several of them */
#define DEFINE_CLOSE_SCREEN(name) \
    s32 name(void) {              \
        STOP_SCREEN();            \
        return 1;                 \
    }

#define DEFINE_CLOSE_CARD_LIST(name)                               \
    s32 name(void) {                                               \
        STOP_SCREEN();                                             \
        SysState.vblank_callback = CardListScreen.vblank_callback; \
        return 1;                                                  \
    }

/* the screens the game switches between; each runs until another one is started */
s32 RunTitleScreen(void);
s32 RunMapScreen(void);
s32 RunRoom(void);
s32 RunRoomAtNight(void);

extern ScreenFunc NextScreen; /* the one the day goes on with, if not the room or map the player is in */

void StartScreen(ScreenFunc screen);

#endif
