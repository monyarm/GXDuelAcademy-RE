#include "global.h"
#include "game/name_entry.h"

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

        switch ((u16)GetLetterPart(next)) {
            case LETTER_PART_SECOND:
                *last = 0;
                name[next] = 0;
                NAME_ENTRY_SCREEN->length = place;
                break;
            case LETTER_PART_WHOLE:
                name[next] = 0;
                NAME_ENTRY_SCREEN->length = next;
                break;
            case LETTER_PART_FIRST:
                name[next] = 0;
                NAME_ENTRY_SCREEN->length = next;
                after = place + 2;
                if (after < 8) name[after] = 0;
                break;
        }
    }
    UpdateNameEntryLetterPlace();
    DrawEnteredName();
    PlaySfx(SOUND_CANCEL);
    return 1;
}
