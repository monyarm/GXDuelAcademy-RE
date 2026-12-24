#include "global.h"
#include "game/glyph_tiles.h"

/* a half-width character */
DEFINE_DRAW_GLYPH_ON_TILES(DrawAsciiGlyphOnMap, 1, font_desc_height, height *(character - 32), value)
