#include "global.h"
#include "structs/MapLocationPicture.h"
#include "structs/SaveData.h"
#include "structs/ScreenWork.h"

void CopyData(void *dst, const void *src, u32 size);
extern const void *const *const location_thumb_palettes[];

/* takes the old picture off the screen and slides in the one LoadLocationPicture loaded; 1 once it is there */
s32 ChangeLocationPicture(void) {
    struct MapLocationPicture *picture = &MapLocationPicture;
    u32 i;

    switch (picture->step) {
        case 0:
            picture->x = 240;
            picture->sprites[0]->x = picture->x;
            picture->sprites[1]->x = picture->x + 64;
            picture->step++;
            break;
        case 1: {
            u8 *tiles = (u8 *)&ScreenWork;
            u8 *left = (u8 *)&OBJ_VRAM + 0x4200;
            u8 *right = (u8 *)&OBJ_VRAM + 0x6300;

            for (i = 0; i < 8; i++) {
                CopyData(left, tiles, 0x200);
                CopyData(right, tiles + 0x200, 0x100);
                tiles += 0x300;
                left += 0x400;
                right += 0x400;
            }
            CopyData((u8 *)&OBJ_PLTT + 0x100, location_thumb_palettes[SaveData.period][picture->location],
                     128);
            picture->frames_left = 10;
            picture->step++;
            break;
        }
        case 2:
            picture->frames_left--;
            picture->x = Div(picture->frames_left * 104, 10) + 136;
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
