#include "global.h"
#include "audio_ids.h"
#include "structs/ScreenWork.h"

u16 F_080A8574(u16 place);
void F_080AA048(void);
void DrawEnteredName(void);
void PlaySfx(u32 id);

/* takes the last letter of the name away */
s32 DeleteLetter(void) {
    if (NAME_ENTRY_SCREEN->length == 0) {
        PlaySfx(SOUND_ERROR);
        return 0;
    }
    if (NAME_ENTRY_SCREEN->length == 1) {
        NAME_ENTRY_SCREEN->name[0] = 0;
        NAME_ENTRY_SCREEN->length = 0;
    } else {
        u16 place = NAME_ENTRY_SCREEN->length - 2;
        u8 *name = NAME_ENTRY_SCREEN->name;
        u8 *last = &name[place];
        s32 next = place + 1;
        s32 after;

        switch (F_080A8574(next)) {
            case 3:
                *last = 0;
                name[next] = 0;
                NAME_ENTRY_SCREEN->length = place;
                break;
            case 1:
                name[next] = 0;
                NAME_ENTRY_SCREEN->length = next;
                break;
            case 2:
                name[next] = 0;
                NAME_ENTRY_SCREEN->length = next;
                after = place + 2;
                if (after < 8) name[after] = 0;
                break;
        }
    }
    F_080AA048();
    DrawEnteredName();
    PlaySfx(SOUND_CANCEL);
    return 1;
}
