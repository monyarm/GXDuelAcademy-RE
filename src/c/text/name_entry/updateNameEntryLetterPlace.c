#include "global.h"
#include "game/objanime.h"
#include "structs/ScreenWork.h"

/* as wide as the page's letters, if one still fits */
void UpdateNameEntryLetterPlace(void) {
    if (NAME_ENTRY_SCREEN->length == 7) ObjAnimeSetAnim(&NAME_ENTRY_SCREEN->objects[0], 0, 0);
    else if (IS_WIDE_LETTER_PAGE(NAME_ENTRY_SCREEN->page)) ObjAnimeSetAnim(&NAME_ENTRY_SCREEN->objects[0], 1, 0);
    else ObjAnimeSetAnim(&NAME_ENTRY_SCREEN->objects[0], 0, 0);
}
