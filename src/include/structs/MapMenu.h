#ifndef MAP_MENU_H
#define MAP_MENU_H

#include "global.h"
#include "structs/Unk1DC.h"

/* an entry of the island map's menu, made of 4 sprites; fields unk_<offset> until named */
struct MapMenuEntry
{
    struct ObjWindowPiece *sprites[4];
    u16 unk_10;
    u16 height; /* 16 when just loaded */
    u16 from_x; /* it moves from here to target_x */
    u16 target_x;
    u16 frame;
    u16 frames_left; /* of the 10 of a movement */
};
extern struct MapMenuEntry MapMenu[7];

#define MAP_MENU_LAST 6

extern const u8 *const island_map_sprites_c[];
extern const u16 table_17D7178[];
void CopyData(void *dst, const void *src, u32 size);

/* loads the tiles of a menu entry: a background and, at the byte distances `first` and `second` in the
   picture, its two ends */
#define DEFINE_LOAD_MENU_ENTRY(name, first, second)                            \
    void name(u32 index) {                                                     \
        struct MapMenuEntry *entry = MapMenu;                                  \
        const u8 *src;                                                         \
        u8 *dst;                                                               \
        u32 i;                                                                 \
                                                                               \
        if (index > MAP_MENU_LAST) index = MAP_MENU_LAST;                      \
        entry += index;                                                        \
        src = island_map_sprites_c[2];                                         \
        dst = (u8 *)&OBJ_VRAM + 0x4000 + index * 0x800;                        \
        entry->height = 16;                                                    \
        CopyData(dst, src, 32);                                                \
        CopyData((u8 *)&OBJ_VRAM + 0x4020 + index * 0x800, dst, 14 * 32);      \
        src += first;                                                          \
        dst = (u8 *)&OBJ_VRAM + 0x40E0 + index * 0x800;                        \
        CopyData(dst, src, 32);                                                \
        src += second;                                                         \
        dst = (u8 *)&OBJ_VRAM + 0x41E0 + index * 0x800;                        \
        CopyData(dst, src, 32);                                                \
        for (i = 0; i < 4; i++) {                                              \
            entry->sprites[i]->tile = table_17D7178[2];                        \
            entry->sprites[i]->unk_14 = (entry->sprites[i]->unk_14 & 31) | 32; \
        }                                                                      \
    }

/* starts moving a menu entry to `target`, from where it is, in the frames the last movement took */
#define DEFINE_MOVE_MENU_ENTRY(name, target)              \
    void name(u32 index) {                                \
        struct MapMenuEntry *entry = MapMenu;             \
                                                          \
        if (index > MAP_MENU_LAST) index = MAP_MENU_LAST; \
        entry += index;                                   \
        entry->frames_left = 10 - entry->frame;           \
        entry->frame = 0;                                 \
        entry->from_x = entry->sprites[0]->x;             \
        entry->target_x = target;                         \
    }

#endif
