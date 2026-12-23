#include "global.h"
#include "structs/TextState.h"
#include "structs/ScreenWork.h"

extern const u8 keyboard_en[][26];

void DrawEnteredName(void);
void PlaySfx(u32);

/* adds the letter under the cursor to the name; 0 when it has 8 already */
s32 F_080A97F8(void) {
    if (NAME_ENTRY_SCREEN->length >= 8) {
        PlaySfx(3);
        return 0;
    }
    {
        const u8 *letter = keyboard_en[NAME_ENTRY_SCREEN->row] + NAME_ENTRY_SCREEN->column;

        NAME_ENTRY_SCREEN->name[NAME_ENTRY_SCREEN->length++] = *letter;
    }
    DrawEnteredName();
    PlaySfx(1);
    return 1;
}
