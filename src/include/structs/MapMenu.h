#ifndef MAP_MENU_H
#define MAP_MENU_H

#include "global.h"
#include "structs/Sprite.h"

/* an entry of the island map's menu, made of 4 sprites */
struct MapMenuEntry
{
    struct Sprite *sprites[4];
    u16 choice; /* in the menu of the area, or MAP_MENU_TOP_EDGE, MAP_MENU_BOTTOM_EDGE */
    u16 width;  /* in tiles; 0 until it is loaded */
    s16 from_x; /* it moves from here to target_x */
    s16 target_x;
    s16 frame;
    s16 frames; /* of the movement, 0 when it does not move */
};
extern struct MapMenuEntry MapMenu[7];

/* pictures as high as half an entry around the choices */
#define MAP_MENU_TOP_EDGE        0xFFFE
#define MAP_MENU_BOTTOM_EDGE     0xFFFF
#define IS_MAP_MENU_EDGE(choice) ((choice) == MAP_MENU_TOP_EDGE || (choice) == MAP_MENU_BOTTOM_EDGE)

#define MAP_MENU_LAST 6

extern const u8 *const island_map_panel_tiles[];
void CopyData(void *dst, const void *src, u32 size);

/* loads the tiles of an edge of the menu: a background and, at the byte distances `first` and `second` in the
   picture, its two ends */
#define DEFINE_LOAD_MENU_EDGE(name, first, second)                        \
    void name(u32 index) {                                                \
        struct MapMenuEntry *entry = MapMenu;                             \
        const u8 *src;                                                    \
        u8 *dst;                                                          \
        u32 i;                                                            \
                                                                          \
        if (index > MAP_MENU_LAST) index = MAP_MENU_LAST;                 \
        entry += index;                                                   \
        src = island_map_panel_tiles[2];                                  \
        dst = (u8 *)&OBJ_VRAM + 0x4000 + index * 0x800;                   \
        entry->width = 16;                                                \
        CopyData(dst, src, 32);                                           \
        CopyData((u8 *)&OBJ_VRAM + 0x4020 + index * 0x800, dst, 14 * 32); \
        src += first;                                                     \
        dst = (u8 *)&OBJ_VRAM + 0x40E0 + index * 0x800;                   \
        CopyData(dst, src, 32);                                           \
        src += second;                                                    \
        dst = (u8 *)&OBJ_VRAM + 0x41E0 + index * 0x800;                   \
        CopyData(dst, src, 32);                                           \
        for (i = 0; i < 4; i++) {                                         \
            entry->sprites[i]->shape = SPRITE_SHAPE(32, 8);               \
            SET_SPRITE_PRIORITY(entry->sprites[i], 1);                    \
        }                                                                 \
    }

/* starts moving a menu entry to `target`, from where it is, in the frames the last movement took */
#define DEFINE_MOVE_MENU_ENTRY(name, target)              \
    void name(u32 index) {                                \
        struct MapMenuEntry *entry = MapMenu;             \
                                                          \
        if (index > MAP_MENU_LAST) index = MAP_MENU_LAST; \
        entry += index;                                   \
        entry->frames = 10 - entry->frame;                \
        entry->frame = 0;                                 \
        entry->from_x = entry->sprites[0]->x;             \
        entry->target_x = target;                         \
    }

#endif
