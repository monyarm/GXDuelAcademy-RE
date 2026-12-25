#ifndef GAME_OBJANIME_H
#define GAME_OBJANIME_H

#include "structs/ObjAnime.h"

/* tile_palette: the first OBJ tile << 16 | the palette */
void ObjAnimeInit(struct ObjAnime *obj, const void *layout, u32 tile_palette, u16 preloaded);
void ObjAnimeSetAnim(struct ObjAnime *obj, u16 anim, u16 loop);
/* position: y << 16 | x; returns the number of tiles copied to VRAM */
u16 ObjAnimeDraw(struct ObjAnime *obj, u32 position, u8 flip, u8 priority);
/* flips: bit 0 left to right, bit 1 upside down */
void ObjAnimeDrawFlipped(struct ObjAnime *obj, u32 position, u8 flips, u8 priority);
u16 ObjAnimeUpdate(struct ObjAnime *obj); /* 0 when the animation has ended */
void ObjAnimeGetPattern(struct ObjAnime *obj, u16 pattern);

static inline void ObjAnimeSetPalette(struct ObjAnime *object, u32 palette) {
    object->palette = palette;
}

#endif
