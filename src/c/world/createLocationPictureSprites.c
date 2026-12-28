#include "global.h"
#include "structs/MapLocationPicture.h"

/* makes the two sprites of the location's picture that slides in on the map */
void CreateLocationPictureSprites(void) {
    struct MapLocationPicture *picture = &MapLocationPicture;
    u32 i;

    picture->sprites[0] = AllocateSprite(256, 48, 264);
    picture->sprites[1] = AllocateSprite(320, 48, 396);
    picture->sprites[0]->shape = SPRITE_SHAPE(64, 64);
    picture->sprites[1]->shape = SPRITE_SHAPE(32, 64);
    for (i = 0; i <= 1; i++) {
        picture->sprites[i]->flags |= SPRITE_8BPP;
        SET_SPRITE_PRIORITY(picture->sprites[i], 1);
        SET_SPRITE_ORDER(picture->sprites[i], 1);
    }
    picture->frames_left = 0;
    picture->x = 240;
    picture->y = 48;
    picture->unused_E = 0;
    picture->location = 0;
    picture->step = 0;
}
