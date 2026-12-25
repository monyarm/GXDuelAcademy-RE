#include "global.h"
#include "audio_ids.h"
#include "game/gfx.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"

void DrawNameEntrySprites(void);
u16 RunTextBox(u32 close);
void ShowReturnUnchangedBox(void);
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
        NAME_ENTRY_SCREEN->button = 2;
        NAME_ENTRY_SCREEN->button_page = NAME_ENTRY_SCREEN->page;
        NAME_ENTRY_SCREEN->cursor = NAME_CURSOR_BUTTON;
        ObjAnimeSetAnim(&ScreenWork.objects[1], 3, 0);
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
