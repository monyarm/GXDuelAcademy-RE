#include "global.h"
#include "game/name_entry.h"

#define SWITCH_BUTTON()                                                           \
    if (SysState.keys_pressed & (KEY_LEFT | KEY_RIGHT)) {                         \
        NAME_ENTRY_SCREEN->button = OTHER_NAME_BUTTON(NAME_ENTRY_SCREEN->button); \
        PlaySfx(SOUND_CURSOR);                                                    \
        moved = 1;                                                                \
    }
#define GO_TO_ROW(place)                \
    NAME_ENTRY_SCREEN->row = place;     \
    NAME_ENTRY_SCREEN->button = 0;      \
    SET_NAME_CURSOR(NAME_CURSOR_LETTER) \
    PlaySfx(SOUND_CURSOR);

/* the buttons below the letters: delete and end; returns 1 when the name is done */
u16 RunLatinNameEntryButtons(void) {
    s32 moved = 0;

#if !REGION_JP
    SWITCH_BUTTON()
    if (!moved)
#endif
    {
        if (SysState.keys_pressed & KEY_UP) {
            GO_TO_ROW(3)
        }
        if (SysState.keys_pressed & KEY_DOWN) {
            GO_TO_ROW(0)
        }
    }
#if REGION_JP
    SWITCH_BUTTON()
#endif
    if (SysState.keys_pressed & KEY_A) {
        switch (NAME_ENTRY_SCREEN->button) {
            case NAME_BUTTON_DELETE:
                if (NAME_ENTRY_SCREEN->length != 0) {
                    NAME_ENTRY_SCREEN->name[--NAME_ENTRY_SCREEN->length] = 0;
                    DrawEnteredName();
                    PlaySfx(SOUND_CANCEL);
                } else {
                    PlaySfx(SOUND_ERROR);
                }
                break;
            case NAME_BUTTON_END:
                if (NAME_ENTRY_SCREEN->name[0] || NAME_ENTRY_SCREEN->may_cancel) {
                    if (IsNameUnsuitable()) {
                        ShowUnsuitableNameBox();
                        PlaySfx(SOUND_ERROR);
                        return 0;
                    } else {
                        PlaySfx(SOUND_CONFIRM);
                        return 1;
                    }
                }
                break;
        }
    }
    return 0;
}
