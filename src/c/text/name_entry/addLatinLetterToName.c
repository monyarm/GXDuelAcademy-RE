#include "global.h"
#include "game/name_entry.h"
#include "structs/TextState.h"

extern const u8 keyboard_en[][26];

/* the one under the cursor; 0 when the name has 8 already */
s32 AddLatinLetterToName(void) {
    if (NAME_ENTRY_SCREEN->length >= 8) {
        PlaySfx(SOUND_ERROR);
        return 0;
    }
    {
        const u8 *letter = keyboard_en[NAME_ENTRY_SCREEN->row] + NAME_ENTRY_SCREEN->column;

        NAME_ENTRY_SCREEN->name[NAME_ENTRY_SCREEN->length++] = *letter;
    }
    DrawEnteredName();
    PlaySfx(SOUND_CONFIRM);
    return 1;
}
