#include "global.h"
#include "game/objanime.h"
#include "structs/ScreenWork.h"

void FastClearMemory(void *dst, u32 size);
void DrawEnteredName(void);

void SetEnteredName(const u8 *name) {
    s32 i;

    FastClearMemory(NAME_ENTRY_SCREEN->name, sizeof(NAME_ENTRY_SCREEN->name));
    for (i = 0; i < 8 && *name; i++) NAME_ENTRY_SCREEN->name[i] = *name++;
    if (NAME_ENTRY_SCREEN->name[7]) {
        NAME_ENTRY_SCREEN->button = 2;
        NAME_ENTRY_SCREEN->button_page = NAME_ENTRY_SCREEN->page;
        NAME_ENTRY_SCREEN->cursor = NAME_CURSOR_BUTTON;
        ObjAnimeSetAnim(&ScreenWork.objects[1], 3, 0);
    }
    NAME_ENTRY_SCREEN->length = i;
    DrawEnteredName();
}
