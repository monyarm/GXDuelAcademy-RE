#include "global.h"
#include "structs/MapMenu.h"

/* the sprites of the entries, left of the screen */
void CreateMapMenuSprites(void) {
    struct MapMenuEntry *entry = MapMenu;
    u32 i, j;

    for (i = 0; i < 7; i++) {
        for (j = 0; j < 4; j++) {
            entry->sprites[j] = AllocateSprite(j * 32 + 0xFF40, i * 16 + 16, i * 64 + 512 + j * 4);
            entry->sprites[j]->palette = 13;
            entry->sprites[j]->shape = SPRITE_SHAPE(32, 16);
            SET_SPRITE_PRIORITY(entry->sprites[j], 0);
            SET_SPRITE_ORDER(entry->sprites[j], ((7 - i) * 2 + 3) & 31);
        }
        entry->choice = 0;
        entry->width = 0;
        entry->from_x = 0;
        entry->target_x = 0;
        entry->frame = 0;
        entry->frames = 0;
        entry++;
    }
}
