#include "global.h"
#include "audio_ids.h"
#include "structs/TextState.h"
#include "structs/ScreenWork.h"

extern const u8 keyboard_en[][26];

void DrawEnteredName(void);
void PlaySfx(u32);

/* the one under the cursor; 0 when the name has 8 already */
s32 AddLetterToName(void) {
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
