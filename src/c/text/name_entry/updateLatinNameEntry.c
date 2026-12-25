#include "global.h"
#include "game/name_entry.h"

void DrawLatinNameEntrySprites(void);
u16 RunLatinNameEntryButtons(void);
u16 RunLatinNameEntryLetters(void);

/* returns 1 when it is over */
u32 UpdateLatinNameEntry(void) {
    DrawLatinNameEntrySprites();
    if (NAME_ENTRY_SCREEN->text_box_shown) {
        if (RunTextBox(0)) {
            NAME_ENTRY_SCREEN->text_box_shown = 0;
            if (NAME_ENTRY_SCREEN->cancelled) return 1;
        }
        return 0;
    }
    if (SysState.keys_pressed & KEY_START) {
        NAME_ENTRY_SCREEN->button = NAME_BUTTON_END;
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
            NAME_ENTRY_SCREEN->name[--NAME_ENTRY_SCREEN->length] = 0;
            DrawEnteredName();
            PlaySfx(SOUND_CANCEL);
            return 0;
        }
    }
    if (NAME_ENTRY_SCREEN->button) return RunLatinNameEntryButtons();
    return RunLatinNameEntryLetters();
}
