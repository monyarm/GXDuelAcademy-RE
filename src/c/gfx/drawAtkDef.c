#include "global.h"
#include "game/stat_text.h"
#include "game/text.h"

/* with the small digits */
void DrawAtkDef(u16 atk, u16 def) {
    s32 i;

    DRAW_STAT_LABELS();
    DRAW_STAT(atk, ATK_RIGHT)
    DRAW_STAT(def, DEF_RIGHT)
}
