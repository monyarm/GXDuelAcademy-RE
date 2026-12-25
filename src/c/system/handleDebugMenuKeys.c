#include "global.h"
#include "structs/DeckScreenRecord.h"
#include "structs/SysState.h"

void DrawDebugMenuSprites(void);

/* 1 to leave it */
s32 HandleDebugMenuKeys(void) {
    DrawDebugMenuSprites();
    if (SysState.keys_pressed & KEY_UP) {
        if (CurrentDeckScreen.row == 0) CurrentDeckScreen.row = 3;
        else CurrentDeckScreen.row--;
    }
    if (SysState.keys_pressed & KEY_DOWN) {
        if (CurrentDeckScreen.row == 3) CurrentDeckScreen.row = 0;
        else CurrentDeckScreen.row++;
    }
    if (deck_screen_records[CurrentDeckScreen.row].number_count) {
        if (SysState.keys_pressed & KEY_LEFT && CurrentDeckScreen.number) CurrentDeckScreen.number--;
        if (SysState.keys_pressed & KEY_RIGHT &&
            CurrentDeckScreen.number < deck_screen_records[CurrentDeckScreen.row].number_count - 1)
            CurrentDeckScreen.number++;
    }
    if (SysState.keys_pressed & KEY_A) {
        if (deck_screen_records[CurrentDeckScreen.row].screen == NULL) return 1;
        SysState.step_1 = 6;
    }
    if (SysState.keys_pressed & KEY_B) return 1;
    return 0;
}
