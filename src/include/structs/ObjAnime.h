#ifndef OBJ_ANIME_H
#define OBJ_ANIME_H

#include "structs/SpriteLayout.h"

/* An animated sprite of the ObjAnime functions (the original's system/s_opdobj.c; wait and frame
   are cAnmWait and cAnmCrntFrm in its asserts). Layout format: docs/RE/research/sprite_layouts.md. */
struct ObjAnime
{
    const struct SpriteLayout *layout;
    const struct SpritePattern *pattern;
    const struct SpriteAnim *anim;
    u8 wait;
    u8 frame;
    u8 speed; /* a step's duration is divided by it (fixed_wait: it is the duration) */
    u8 unused_F;
    u16 tile;
    u8 palette:4;
    u8 loop:1;
    u8 ended:1;
    u8 preloaded:1; /* the tiles are in VRAM; otherwise ObjAnimeDraw copies them */
    u8 color_256:1;
    u8 tiles_2d:1; /* the copied tiles go into rows of 32 (2D OBJ mapping) */
    u8 obj_mode:2; /* attribute 0: 1 semi-transparent, 2 OBJ window */
    u8 reverse:1;
    u8 fixed_wait:1;
    u8 piece_palettes:1; /* each piece has its own palette */
    u8 unused_13_6:2;
};
ASSERT_SIZE(ObjAnime, 0x14);

#endif
