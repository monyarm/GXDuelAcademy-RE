#include "global.h"
#include "game/name_entry.h"

void SetEnteredName(const u8 *name) {
    s32 i;

    FastClearMemory(NAME_ENTRY_SCREEN->name, sizeof(NAME_ENTRY_SCREEN->name));
    for (i = 0; i < 8 && *name; i++) NAME_ENTRY_SCREEN->name[i] = *name++;
    if (NAME_ENTRY_SCREEN->name[NAME_LENGTH - 1]) {
        NAME_ENTRY_SCREEN->button = NAME_BUTTON_END;
        REMEMBER_NAME_PAGE();
        SET_NAME_CURSOR(NAME_CURSOR_BUTTON)
    }
    NAME_ENTRY_SCREEN->length = i;
    DrawEnteredName();
}
