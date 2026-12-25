#include "global.h"
#include "structs/MapMenu.h"

/* moves the entries on and puts them below each other */
void MoveMapMenu(void) {
    struct MapMenuEntry *entry = MapMenu;
    s32 y = 16;
    u32 i, j;

    for (i = 0; i < 7; entry++, i++) {
        if (entry->frames != 0) {
            s32 x;

            entry->frame++;
            x = Div((entry->target_x - entry->from_x) * entry->frame, entry->frames) + entry->from_x;
            for (j = 0; j < 4; j++) entry->sprites[j]->x = x + j * 32;
            if (entry->frame == entry->frames) {
                entry->frames = 0;
                entry->frame = 0;
                entry->from_x = 0;
                entry->target_x = 0;
            }
        }
        for (j = 0; j < 4; j++) entry->sprites[j]->y = y;
        if (IS_MAP_MENU_EDGE(entry->choice)) y += 8;
        else y += 16;
    }
}
