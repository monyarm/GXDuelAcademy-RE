#include "global.h"
#include "structs/ObjAnime.h"
#include "game/name_entry.h"

s32 AddJapaneseLetterToName(void);

#define ROWS 6
#define GO_TO_PAGE_WHEEL()                                     \
    NAME_ENTRY_SCREEN->on_page_wheel = 1;                      \
    NAME_ENTRY_SCREEN->wheel_turn = 0;                         \
    NAME_ENTRY_SCREEN->cursor = NAME_CURSOR_PAGE_WHEEL;        \
    {                                                          \
        struct ObjAnime *object = &NAME_CURSOR_OBJECT;         \
                                                               \
        object->obj_mode = 0;                                  \
        ObjAnimeSetAnim(object, NAME_CURSOR_ON_WHEEL_ANIM, 1); \
    }

/* the cursor among the letters or words */
u16 RunNameEntryLetters(void) {
    u16 wide = IS_WIDE_LETTER_PAGE(NAME_ENTRY_SCREEN->page);
    u16 words = IS_WORD_PAGE(NAME_ENTRY_SCREEN->page);
    u16 turned = 0;
    u16 columns = 10;

    if (words) columns = 2;
    else if (!wide) columns = 20;

    if (SysState.keys_pressed & KEY_L) {
        PreviousNameEntryPage();
        turned = 1;
    }
    if (SysState.keys_pressed & KEY_R) {
        NextNameEntryPage();
        turned = 1;
    }
    if (turned) {
        MoveNameEntryPanel(words, wide);
        return 0;
    }
    if (SysState.keys_pressed & KEY_UP) {
        if (NAME_ENTRY_SCREEN->row == 0) {
            GO_TO_NEARER_NAME_BUTTON(columns, REMEMBER_NAME_PAGE())
        } else {
            NAME_ENTRY_SCREEN->row--;
        }
        PlaySfx(SOUND_CURSOR);
    }
    if (SysState.keys_pressed & KEY_DOWN) {
        if (NAME_ENTRY_SCREEN->row < ROWS - 1) {
            NAME_ENTRY_SCREEN->row++;
        } else {
            GO_TO_NEARER_NAME_BUTTON(columns, REMEMBER_NAME_PAGE())
        }
        PlaySfx(SOUND_CURSOR);
    }
    if (SysState.keys_pressed & KEY_LEFT) {
        if (NAME_ENTRY_SCREEN->column == 0) {
            GO_TO_PAGE_WHEEL()
        } else {
            NAME_ENTRY_SCREEN->column--;
        }
        PlaySfx(SOUND_CURSOR);
    }
    if (SysState.keys_pressed & KEY_RIGHT) {
        if (NAME_ENTRY_SCREEN->column < columns - 1) {
            NAME_ENTRY_SCREEN->column++;
        } else {
            GO_TO_PAGE_WHEEL()
        }
        PlaySfx(SOUND_CURSOR);
    }
    if (SysState.keys_pressed & KEY_A) {
        AddJapaneseLetterToName();
        if (NAME_ENTRY_SCREEN->name[NAME_LENGTH - 1]) {
            NAME_ENTRY_SCREEN->button = NAME_BUTTON_END;
            REMEMBER_NAME_PAGE();
            SET_NAME_CURSOR(NAME_CURSOR_BUTTON)
        }
        PlaySfx(SOUND_CONFIRM);
    }
    return 0;
}
