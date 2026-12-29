#ifndef GAME_ENDING_PICTURE_H
#define GAME_ENDING_PICTURE_H

#include "global.h"

/* loads a tiled picture and shows it alone on its map, 7 columns to the right and 2 rows down; `blocks` holds the block
   of its tiles and, in the high byte, of its map. Returns its number of tiles. */
u32 LoadEndingPicture(u16 place, u16 color, u16 tile, const u8 *picture, u16 blocks);

#endif
