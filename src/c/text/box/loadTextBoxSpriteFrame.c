#include "global.h"
#include "game/textbox.h"
#include "structs/SysState.h"

void CopyData(void *dst, const void *src, u32 size);

#define TILE     32 /* bytes */
#define TILE_ROW (32 * TILE)

/* the three tiles of a row of the frame, the middle one repeated */
#define COPY_FRAME_ROW()                                              \
    CopyData(tiles, frame, TILE);                                     \
    frame += TILE;                                                    \
    tiles += TILE;                                                    \
    CopyData(tiles, frame, TILE);                                     \
    CopyData(tiles + TILE, tiles, (TEXT_BOX_WIDTH(size) - 3) * TILE); \
    frame += TILE;                                                    \
    tiles += (TEXT_BOX_WIDTH(size) - 2) * TILE;                       \
    CopyData(tiles, frame, TILE)

/* puts the frame of a box made of sprites among the OBJ tiles, as large as the box: the sprites show it with the text */
void LoadTextBoxSpriteFrame(u32 size) {
    struct TextBox *box = SysState.text_box;

    if (box != NULL) {
        const u8 *frame = blue_box_set[box->style];
        u8 *tiles = (u8 *)(box->tile * TILE + (u32)&OBJ_VRAM);
        u32 y;

        COPY_FRAME_ROW();
        frame += TILE;
        tiles += (32 + 1 - TEXT_BOX_WIDTH(size)) * TILE;
        COPY_FRAME_ROW();
        tiles -= (TEXT_BOX_WIDTH(size) - 1) * TILE;
        for (y = 2; y < TEXT_BOX_HEIGHT(size) - 1; y++) {
            CopyData(tiles + TILE_ROW, tiles, TEXT_BOX_WIDTH(size) * TILE);
            tiles += TILE_ROW;
        }
        frame += TILE;
        tiles += TILE_ROW;
        COPY_FRAME_ROW();
    }
}
