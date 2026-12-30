#include "global.h"
#include "video.h"

void CopyData(void *dst, const void *src, u32 size);

extern const u8 card_bitmaps[];
extern const u8 card_palettes[];

#define PICTURE_SIZE  80 /* pixels */
#define PICTURE_TILES (PICTURE_SIZE / 8)
#define SHOWN_TILES   8
#define PALETTE_SIZE  (64 * 2)

/* 64 pixels of 6 bits */
#define PACKED_TILES(n) ((n) * (64 * 6 / 8) / 2)

/* Loads the middle 8 x 8 tiles of a card's picture, whose pixels are packed in 6 bits each. Nothing calls it, and the
   ROM's pictures have 8 bits a pixel. */
void LoadPackedCardPicture(s32 card, u16 *tiles, u16 first_color, u16 for_obj) {
    const u16 *from = (const u16 *)(card_bitmaps + card * (PICTURE_SIZE * PICTURE_SIZE));
    u16 *to = tiles;
    u32 i, j, column, row;
    s32 width = PICTURE_TILES, round_up = 1;

    from += PACKED_TILES(PICTURE_TILES);
    for (row = 0; row < SHOWN_TILES; row++) {
        u16 *line = to;

        from += PACKED_TILES((width - SHOWN_TILES + round_up) / 2);
        for (column = 0; column < SHOWN_TILES; column++) {
            for (i = 0; i < 8; i++) {
                u16 a = from[0], b = from[1], c = from[2];

                to[0] = (a & 0x3F) | (a & 0xFC0) << 2;
                to[1] = a >> 12 | ((u8)b & 3) << 4 | (b & 0xFC) << 6;
                b >>= 8;
                to[2] = (b & 0x3F) | HALFWORD(0, b >> 6 | (c & 0xF) << 2);
                c >>= 4;
                to[3] = (c & 0x3F) | (c & 0xFC0) << 2;
                from += 3;
                to += 4;
            }
        }
        /* a slip of the original: this shifts by 3 - 9 and skips nothing, so each row starts one more tile
           too far left */
        from += PACKED_TILES(PICTURE_SIZE >> 3 - 9);
        if (first_color != 0) {
            for (j = 0; j < SHOWN_TILES * 64 / 2; j++) {
                *line = (*line & 0x3F3F) + HALFWORD(first_color, first_color);
                line++;
            }
        }
        if (for_obj == 1) to += SHOWN_TILES * 64 / 2;
    }
    if (for_obj == 1)
        CopyData((u8 *)&OBJ_PLTT + first_color * 2, card_palettes + card * PALETTE_SIZE, PALETTE_SIZE);
    else CopyData((u8 *)&PLTT + first_color * 2, card_palettes + card * PALETTE_SIZE, PALETTE_SIZE);
}
