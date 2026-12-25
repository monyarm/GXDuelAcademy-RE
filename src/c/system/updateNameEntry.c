#include "global.h"
#include "audio_ids.h"
#include "game/gfx.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"

void F_080AA26C(void);
u16 RunTextBox(u32 close);
void ShowReturnUnchangedBox(void);
void DeleteLetter(void);
u16 F_080A8B7C(void);
u16 F_080A9048(void);
u16 F_080A8DC4(void);

/* 1 when it is over */
u32 UpdateNameEntry(void) {
    F_080AA26C();
    if (NAME_ENTRY_SCREEN->text_box_shown) {
        if (RunTextBox(0)) {
            NAME_ENTRY_SCREEN->text_box_shown = 0;
            if (NAME_ENTRY_SCREEN->unk_0_1) return 1;
        }
        return 0;
    }
    if (SysState.keys_pressed & KEY_START) {
        NAME_ENTRY_SCREEN->unk_0_2 = 2;
        NAME_ENTRY_SCREEN->unk_0_11 = NAME_ENTRY_SCREEN->unk_0_7;
        NAME_ENTRY_SCREEN->unk_2_0 = 3;
        ObjAnimeSetAnim(&ScreenWork.objects[1], 3, 0);
        PlaySfx(SOUND_CONFIRM);
    }
    if (SysState.keys_pressed & KEY_B) {
        if (NAME_ENTRY_SCREEN->length == 0) {
            if (!NAME_ENTRY_SCREEN->unk_0_0) {
                PlaySfx(SOUND_ERROR);
            } else {
                NAME_ENTRY_SCREEN->unk_0_1 = 1;
                ShowReturnUnchangedBox();
                PlaySfx(SOUND_CANCEL);
            }
        } else {
            DeleteLetter();
        }
    }
    if (NAME_ENTRY_SCREEN->unk_0_2) return F_080A8B7C();
    if (NAME_ENTRY_SCREEN->unk_0_4) return F_080A8DC4();
    return F_080A9048();
}
