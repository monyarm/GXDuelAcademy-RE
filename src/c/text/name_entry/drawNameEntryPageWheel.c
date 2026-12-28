#include "global.h"
#include "game/objanime.h"
#include "structs/ScreenWork.h"

#define WHEEL        (&NAME_ENTRY_SCREEN->objects[2])
#define PAGE_ANIM(n) ((n) + 6)

/* the anims of the pages above and below the shown one; after the last page comes the first */
static inline u16 PageBelowAnim(s32 page) {
    u16 anim = page % 16;

    anim = PAGE_ANIM(anim);
    return anim;
}

static inline u16 PageAboveAnim(s32 page, s32 distance) {
    u16 anim = (page - distance) % 16;

    anim = PAGE_ANIM(anim);
    return anim;
}

/* the shown page and four on each side, each pair in its own palette */
void DrawNameEntryPageWheel(void) {
    s32 i;
    s32 n = NAME_ENTRY_SCREEN->page;

    WHEEL->palette = 0;
    ObjAnimeSetAnim(WHEEL, PAGE_ANIM(n), 0);
    ObjAnimeDraw(WHEEL, POSITION(8, 72), 0, 3);
    for (i = 1; i <= 4; i++) {
        n = i - 1;
        WHEEL->palette = n;
        ObjAnimeSetAnim(WHEEL, PageAboveAnim(NAME_ENTRY_SCREEN->page, i - 16), 0);
        ObjAnimeDraw(WHEEL, POSITION(8, (4 - i) * 16), 0, 3);
        ObjAnimeSetAnim(WHEEL, PageBelowAnim(NAME_ENTRY_SCREEN->page + i), 0);
        ObjAnimeDraw(WHEEL, POSITION(8, (i + 5) * 16), 0, 3);
    }
}
