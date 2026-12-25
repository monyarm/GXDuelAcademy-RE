#include "global.h"
#include "game/name_entry.h"

void DrawNameEntrySprites(void);
void DeleteLetter(void);
u16 RunNameEntryButtons(void);
u16 RunNameEntryLetters(void);
u16 RunNameEntryPageWheel(void);

/* returns 1 when it is over */
u32 UpdateJapaneseNameEntry(void) {
    DrawNameEntrySprites();
    if (NAME_ENTRY_SCREEN->text_box_shown) {
        if (RunTextBox(0)) {
            NAME_ENTRY_SCREEN->text_box_shown = 0;
            if (NAME_ENTRY_SCREEN->cancelled) return 1;
        }
        return 0;
    }
    if (SysState.keys_pressed & KEY_START) {
        NAME_ENTRY_SCREEN->button = NAME_BUTTON_END;
        REMEMBER_NAME_PAGE();
        SET_NAME_CURSOR(NAME_CURSOR_BUTTON)
        PlaySfx(SOUND_CONFIRM);
    }
    if (SysState.keys_pressed & KEY_B) {
        if (NAME_ENTRY_SCREEN->length == 0) {
            if (!NAME_ENTRY_SCREEN->may_cancel) {
                PlaySfx(SOUND_ERROR);
            } else {
                NAME_ENTRY_SCREEN->cancelled = 1;
                ShowReturnUnchangedBox();
                PlaySfx(SOUND_CANCEL);
            }
        } else {
            DeleteLetter();
        }
    }
    if (NAME_ENTRY_SCREEN->button) return RunNameEntryButtons();
    if (NAME_ENTRY_SCREEN->on_page_wheel) return RunNameEntryPageWheel();
    return RunNameEntryLetters();
}
