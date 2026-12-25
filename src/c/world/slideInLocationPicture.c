#include "global.h"
#include "structs/MapLocationPicture.h"
#include "structs/SaveData.h"
#include "structs/ScreenWork.h"

void CopyData(void *dst, const void *src, u32 size);
extern const void *const *const location_thumb_palettes[];

#define SLIDE_FRAMES 10
#define END_X        136

/* the one LoadLocationPicture loaded, from the right; 1 once it is there */
s32 SlideInLocationPicture(void) {
    struct MapLocationPicture *picture = &MapLocationPicture;
    u32 i;

    switch (picture->step) {
        case 0:
            picture->x = SCREEN_WIDTH;
            picture->sprites[0]->x = picture->x;
            picture->sprites[1]->x = picture->x + 64;
            picture->step++;
            break;
        case 1: {
            u8 *tiles = (u8 *)&ScreenWork;
            u8 *left = OBJ_TILE_ADDRESS(0x210);
            u8 *right = OBJ_TILE_ADDRESS(0x318);

            for (i = 0; i < 8; i++) {
                CopyData(left, tiles, 0x200);
                CopyData(right, tiles + 0x200, 0x100);
                tiles += 0x300;
                left += 0x400;
                right += 0x400;
            }
            CopyData(OBJ_PALETTE(8), location_thumb_palettes[SaveData.period][picture->location], 128);
            picture->frames_left = SLIDE_FRAMES;
            picture->step++;
            break;
        }
        case 2:
            picture->frames_left--;
            picture->x = Div(picture->frames_left * (SCREEN_WIDTH - END_X), SLIDE_FRAMES) + END_X;
            if (picture->frames_left == 0) picture->step++;
            break;
        case 3:
            picture->step = 0;
            return 1;
    }
    picture->sprites[0]->x = picture->x;
    picture->sprites[1]->x = picture->x + 64;
    return 0;
}
