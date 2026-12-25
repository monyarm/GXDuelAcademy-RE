#include "global.h"
#include "game/name_entry.h"

s32 AddLatinLetterToName(void);

#define COLUMNS 26
#define ROWS    4

#define MOVE_COLUMN()                                                                    \
    if (SysState.keys_pressed & KEY_LEFT) {                                              \
        NAME_ENTRY_SCREEN->column = (NAME_ENTRY_SCREEN->column + COLUMNS - 1) % COLUMNS; \
        PlaySfx(SOUND_CURSOR);                                                           \
        moved = 1;                                                                       \
    }                                                                                    \
    if (SysState.keys_pressed & KEY_RIGHT) {                                             \
        NAME_ENTRY_SCREEN->column = (NAME_ENTRY_SCREEN->column + 1) % COLUMNS;           \
        PlaySfx(SOUND_CURSOR);                                                           \
        moved = 1;                                                                       \
    }

/* the cursor among the letters */
u16 RunLatinNameEntryLetters(void) {
    s32 moved = 0;

#if !REGION_JP
    MOVE_COLUMN()
    if (!moved)
#endif
    {
        if (SysState.keys_pressed & KEY_UP) {
            if (NAME_ENTRY_SCREEN->row == 0) {
                GO_TO_NEARER_NAME_BUTTON(COLUMNS, )
            } else {
                NAME_ENTRY_SCREEN->row--;
            }
            PlaySfx(SOUND_CURSOR);
        }
        if (SysState.keys_pressed & KEY_DOWN) {
            if (NAME_ENTRY_SCREEN->row < ROWS - 1) {
                NAME_ENTRY_SCREEN->row++;
            } else {
                GO_TO_NEARER_NAME_BUTTON(COLUMNS, )
            }
            PlaySfx(SOUND_CURSOR);
        }
    }
#if REGION_JP
    MOVE_COLUMN()
#endif
    if (SysState.keys_pressed & KEY_A) {
        AddLatinLetterToName();
        if (NAME_ENTRY_SCREEN->name[NAME_LENGTH - 1]) {
            NAME_ENTRY_SCREEN->button = NAME_BUTTON_END;
            SET_NAME_CURSOR(NAME_CURSOR_BUTTON)
        }
    }
    return 0;
}
