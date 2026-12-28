#ifndef GAME_NAME_ENTRY_H
#define GAME_NAME_ENTRY_H

#include "audio_ids.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"

void DrawEnteredName(void);
void ShowUnsuitableNameBox(void);
void ShowReturnUnchangedBox(void);
u16 RunTextBox(u32 close);
void PreviousNameEntryPage(void);
void NextNameEntryPage(void);
void UpdateNameEntryLetterPlace(void);
s32 MoveNameEntryPanel(u16 was_menu, u16 was_wide);
s32 IsNameUnsuitable(void);

#define NAME_LENGTH          (sizeof(NAME_ENTRY_SCREEN->name))
#define REMEMBER_NAME_PAGE() NAME_ENTRY_SCREEN->button_page = NAME_ENTRY_SCREEN->page

#define NAME_CURSOR_OBJECT        (NAME_ENTRY_SCREEN->objects[1])
#define NAME_CURSOR_ON_WHEEL_ANIM 22

/* on letters, words or buttons the cursor's animation has the number of its kind */
#define SET_NAME_CURSOR(kind)         \
    NAME_ENTRY_SCREEN->cursor = kind; \
    ObjAnimeSetAnim(&NAME_CURSOR_OBJECT, kind, 0);

/* the one that belongs to the page's letters or words */
#define SET_NAME_PANEL_CURSOR(words, wide)       \
    if (words) {                                 \
        SET_NAME_CURSOR(NAME_CURSOR_WORD)        \
    } else if (wide) {                           \
        SET_NAME_CURSOR(NAME_CURSOR_WIDE_LETTER) \
    } else {                                     \
        SET_NAME_CURSOR(NAME_CURSOR_LETTER)      \
    }

/* what GetLetterPart says about a byte of the name */
enum LetterPart
{
    LETTER_PART_NONE, /* behind the 8 bytes */
    LETTER_PART_WHOLE,
    LETTER_PART_FIRST,
    LETTER_PART_SECOND
};
s32 GetLetterPart(u16 place);

/* the buttons below the letters */
enum NameEntryButton
{
    NAME_BUTTON_NONE,
    NAME_BUTTON_DELETE,
    NAME_BUTTON_END
};
#define OTHER_NAME_BUTTON(button) (((button) & 1) + 1)

/* from the letters to the nearer button; more: what else it sets */
#define GO_TO_NEARER_NAME_BUTTON(columns, more)         \
    if (NAME_ENTRY_SCREEN->column < (columns) / 2) {    \
        NAME_ENTRY_SCREEN->button = NAME_BUTTON_DELETE; \
        more;                                           \
    } else {                                            \
        NAME_ENTRY_SCREEN->button = NAME_BUTTON_END;    \
        more;                                           \
    }                                                   \
    SET_NAME_CURSOR(NAME_CURSOR_BUTTON)

#endif
