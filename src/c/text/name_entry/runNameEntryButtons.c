#include "global.h"
#include "game/name_entry.h"

s32 DeleteLetter(void);

#define GO_TO_LETTERS(place)                                                 \
    NAME_ENTRY_SCREEN->row = place;                                          \
    NAME_ENTRY_SCREEN->button = 0;                                           \
    SET_NAME_PANEL_CURSOR(words, wide)                                       \
    MoveNameEntryPanel(IS_WORD_PAGE(NAME_ENTRY_SCREEN->button_page),         \
                       IS_WIDE_LETTER_PAGE(NAME_ENTRY_SCREEN->button_page)); \
    PlaySfx(SOUND_CURSOR);

/* the buttons below the letters: delete and end; returns 1 when the name is done */
u16 RunNameEntryButtons(void) {
    u16 wide = IS_WIDE_LETTER_PAGE(NAME_ENTRY_SCREEN->page);
    u16 words = IS_WORD_PAGE(NAME_ENTRY_SCREEN->page);

    if (SysState.keys_pressed & KEY_L) {
        PreviousNameEntryPage();
        return 0;
    }
    if (SysState.keys_pressed & KEY_R) {
        NextNameEntryPage();
        return 0;
    }
    if (SysState.keys_pressed & (KEY_LEFT | KEY_RIGHT)) {
        NAME_ENTRY_SCREEN->button = OTHER_NAME_BUTTON(NAME_ENTRY_SCREEN->button);
        PlaySfx(SOUND_CURSOR);
    }
    if (SysState.keys_pressed & KEY_UP) {
        GO_TO_LETTERS(5)
    }
    if (SysState.keys_pressed & KEY_DOWN) {
        GO_TO_LETTERS(0)
    }
    if (SysState.keys_pressed & KEY_A) {
        switch (NAME_ENTRY_SCREEN->button) {
            case NAME_BUTTON_DELETE:
                DeleteLetter();
                break;
            case NAME_BUTTON_END:
                if (NAME_ENTRY_SCREEN->name[0] == 0 && !NAME_ENTRY_SCREEN->may_cancel) {
                    PlaySfx(SOUND_ERROR);
                    return 0;
                }
                if ((u16)IsNameUnsuitable()) {
                    ShowUnsuitableNameBox();
                    PlaySfx(SOUND_ERROR);
                    return 0;
                }
                PlaySfx(SOUND_CONFIRM);
                return 1;
        }
    }
    return 0;
}
