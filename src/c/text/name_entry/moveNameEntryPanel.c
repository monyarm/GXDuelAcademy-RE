#include "global.h"
#include "game/name_entry.h"

/* the name entry's cursor goes to another panel or kind of field, and keeps its place there */
s32 MoveNameEntryPanel(u16 was_menu, u16 was_wide) {
    u32 menu = 0;
    u16 wide;
    u32 column;
    s32 changed;

    if (IS_WORD_PAGE(NAME_ENTRY_SCREEN->page)) menu = 1;
    wide = IS_WIDE_LETTER_PAGE(NAME_ENTRY_SCREEN->page);
    changed = 0;
    if (menu != was_menu) changed = 1;
    else if (wide != was_wide) changed = 1;
    if (changed) {
        column = NAME_ENTRY_SCREEN->column;
        if (was_menu) column = column * 10;
        else if (was_wide) column = (u16)(column * 2);
        if (menu) {
            NAME_ENTRY_SCREEN->column = column / 10;
            SET_NAME_CURSOR(NAME_CURSOR_WORD)
        } else if (wide) {
            NAME_ENTRY_SCREEN->column = column / 2;
            SET_NAME_CURSOR(NAME_CURSOR_WIDE_LETTER)
        } else {
            NAME_ENTRY_SCREEN->column = column;
            SET_NAME_CURSOR(NAME_CURSOR_LETTER)
        }
        return 1;
    }
    return 0;
}
