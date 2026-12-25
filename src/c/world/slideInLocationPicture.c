#include "global.h"
#include "structs/MapLocationPicture.h"

/* from the right; 1 once they are there */
s32 SlideInLocationPicture(void) {
    struct MapLocationPicture *picture = &MapLocationPicture;

    switch (picture->step) {
        case 0:
            picture->frames_left = 10;
            picture->step++;
            break;
        case 1:
            picture->frames_left--;
            picture->x = 240 - Div(picture->frames_left * 104, 10);
            if (picture->frames_left == 0) picture->step++;
            break;
        case 2:
            picture->step = 0;
            return 1;
    }
    picture->sprites[0]->x = picture->x;
    picture->sprites[1]->x = picture->x + 64;
    return 0;
}
