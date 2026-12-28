#include "global.h"
#include "structs/ObjAnime.h"
#include "game/name_entry.h"

/* the wheel beside the letters that changes the page */
u16 RunNameEntryPageWheel(void) {
    u16 wide = IS_WIDE_LETTER_PAGE(NAME_ENTRY_SCREEN->page);
    u16 was_wide = wide;
    u16 words = IS_WORD_PAGE(NAME_ENTRY_SCREEN->page);
    u16 turned = 0;
    u16 left = 0;

    if (NAME_ENTRY_SCREEN->cursor == NAME_CURSOR_TURNING_WHEEL) {
        if (ObjAnimeUpdate(&NAME_ENTRY_SCREEN->objects[1])) return 0;
        NAME_ENTRY_SCREEN->wheel_turn = 0;
        NAME_ENTRY_SCREEN->cursor = NAME_CURSOR_PAGE_WHEEL;
        ObjAnimeSetAnim(&NAME_CURSOR_OBJECT, 22, 0);
    }
    if (SysState.keys_pressed & (KEY_UP | KEY_L)) {
        PreviousNameEntryPage();
        if (NAME_ENTRY_SCREEN->wheel_turn != 1) {
            NAME_ENTRY_SCREEN->wheel_turn = 1;
            NAME_ENTRY_SCREEN->cursor = NAME_CURSOR_TURNING_WHEEL;
            ObjAnimeSetAnim(&NAME_CURSOR_OBJECT, 4, 0);
        }
        turned = 1;
    }
    if (SysState.keys_pressed & (KEY_DOWN | KEY_R)) {
        NextNameEntryPage();
        if (NAME_ENTRY_SCREEN->wheel_turn != 2) {
            NAME_ENTRY_SCREEN->wheel_turn = 2;
            NAME_ENTRY_SCREEN->cursor = NAME_CURSOR_TURNING_WHEEL;
            ObjAnimeSetAnim(&NAME_CURSOR_OBJECT, 5, 0);
            ObjAnimeUpdate(&NAME_ENTRY_SCREEN->objects[1]);
        }
        turned = 1;
    }
    if (turned) {
        wide = IS_WIDE_LETTER_PAGE(NAME_ENTRY_SCREEN->page);
        words = IS_WORD_PAGE(NAME_ENTRY_SCREEN->page);
        if (wide != was_wide) UpdateNameEntryLetterPlace();
    }
    if (SysState.keys_pressed & KEY_LEFT) {
        if (words) {
            NAME_ENTRY_SCREEN->column = 1;
        } else if (wide) {
            NAME_ENTRY_SCREEN->column = 9;
        } else {
            NAME_ENTRY_SCREEN->column = 19;
        }
        PlaySfx(SOUND_CURSOR);
        left = 1;
    }
    if (SysState.keys_pressed & KEY_RIGHT) {
        NAME_ENTRY_SCREEN->column = 0;
        left = 1;
        PlaySfx(SOUND_CURSOR);
    }
    if (SysState.keys_pressed & KEY_A) {
        NAME_ENTRY_SCREEN->column = 0;
        NAME_ENTRY_SCREEN->row = 0;
        left = 1;
        PlaySfx(SOUND_CURSOR);
    }
    if (left) {
        NAME_ENTRY_SCREEN->on_page_wheel = 0;
        SET_NAME_PANEL_CURSOR(words, wide) {
            struct ObjAnime *cursor = &NAME_ENTRY_SCREEN->objects[1];

            cursor->obj_mode = 1;
        }
    }
    return 0;
}
