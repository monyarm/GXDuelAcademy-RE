#include "global.h"
struct MapArrival
{
    u16 *unk_0;
    u16 *unk_4;
    u16 x;
    u16 unk_A;
    s16 frames_left;
    u16 unk_E[2];
    u16 step;
};
extern struct MapArrival MapLocationPicture;

/* slides two objects in from the right, 64 pixels apart; 1 once they are there */
s32 SlideInLocationPicture(void) {
    struct MapArrival *slide = &MapLocationPicture;

    switch (slide->step) {
        case 0:
            slide->frames_left = 10;
            slide->step++;
            break;
        case 1:
            slide->frames_left--;
            slide->x = 240 - Div(slide->frames_left * 104, 10);
            if (slide->frames_left == 0) slide->step++;
            break;
        case 2:
            slide->step = 0;
            return 1;
    }
    *slide->unk_0 = slide->x;
    *slide->unk_4 = slide->x + 64;
    return 0;
}
