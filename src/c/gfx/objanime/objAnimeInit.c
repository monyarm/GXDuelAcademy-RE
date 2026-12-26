#include "global.h"
#include "game/bg.h"
#include "game/objanime.h"

void ObjAnimeInit(struct ObjAnime *obj, const void *layout, u32 tile_palette, u16 preloaded) {
    const struct SpritePalette *palette = layout + ((const struct SpriteLayout *)layout)->palette;

    CallsFastClearMemory(obj, sizeof(*obj));
    obj->layout = layout;
    obj->tile = HIGH_HALF(tile_palette);
    obj->palette = tile_palette;
    obj->color_256 = palette->count > 16;
    obj->preloaded = preloaded;
    obj->speed = 1;
    ObjAnimeGetPattern(obj, 0);
}
