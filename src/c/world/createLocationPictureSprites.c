#include "global.h"
#include "structs/MapLocationPicture.h"

extern const u16 table_17D7178[];

/* makes the two sprites of the location's picture that slides in on the map */
void CreateLocationPictureSprites(void) {
    struct MapLocationPicture *picture = &MapLocationPicture;
    u32 i;

    picture->sprites[0] = AllocateSprite(256, 48, 264);
    picture->sprites[1] = AllocateSprite(320, 48, 396);
    picture->sprites[0]->tile = table_17D7178[15];
    picture->sprites[1]->tile = table_17D7178[14];
    for (i = 0; i <= 1; i++) {
        picture->sprites[i]->flags |= 0x2000;
        picture->sprites[i]->unk_14 = (picture->sprites[i]->unk_14 & 31) | 32;
        picture->sprites[i]->unk_14 = (picture->sprites[i]->unk_14 & 96) | 1;
    }
    picture->frames_left = 0;
    picture->x = 240;
    picture->y = 48;
    picture->unk_E = 0;
    picture->location = 0;
    picture->step = 0;
}
