#include "global.h"
#include "structs/DeckScreenRecord.h"
#include "structs/SysState.h"

extern struct
{
    u16 row;
    u8 number;
} CurrentDeckScreen;
void F_080B7F48(void);

/* the keys of the debug menu; returns 1 to leave it */
s32 HandleDebugMenuKeys(void) {
    F_080B7F48();
    if (SysState.keys_pressed & KEY_UP) {
        if (CurrentDeckScreen.row == 0) CurrentDeckScreen.row = 3;
        else CurrentDeckScreen.row--;
    }
    if (SysState.keys_pressed & KEY_DOWN) {
        if (CurrentDeckScreen.row == 3) CurrentDeckScreen.row = 0;
        else CurrentDeckScreen.row++;
    }
    if (deck_screen_records[CurrentDeckScreen.row].flags) {
        if (SysState.keys_pressed & KEY_LEFT && CurrentDeckScreen.number) CurrentDeckScreen.number--;
        if (SysState.keys_pressed & KEY_RIGHT &&
            CurrentDeckScreen.number < deck_screen_records[CurrentDeckScreen.row].flags - 1)
            CurrentDeckScreen.number++;
    }
    if (SysState.keys_pressed & KEY_A) {
        if (deck_screen_records[CurrentDeckScreen.row].handler == NULL) return 1;
        SysState.step_1 = 6;
    }
    if (SysState.keys_pressed & KEY_B) return 1;
    return 0;
}
