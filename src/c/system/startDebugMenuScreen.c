#include "global.h"
#include "game/save.h"
#include "game/screen.h"
#include "structs/DeckScreenRecord.h"
#include "structs/DuelFieldState.h"

s32 FadeOut(s32 speed);
u32 OpenTutorialDeckList(u16 script);

/* 1 if the chosen entry has no screen of its own; the first one opens a deck list of the tutorial before it */
u16 StartDebugMenuScreen(void) {
    if (FadeOut(SAVE_ANIMATION_SPEED + 1)) {
        REG_DISPCNT = 0;
        DuelFieldState.step = 0;
        if (CurrentDeckScreen.row == 0) OpenTutorialDeckList(CurrentDeckScreen.number);
        if (deck_screen_records[CurrentDeckScreen.row].screen == NULL) return 1;
        StartScreen(deck_screen_records[CurrentDeckScreen.row].screen);
    }
    return 0;
}
