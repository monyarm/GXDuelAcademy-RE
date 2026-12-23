#include "global.h"
#include "structs/LayerManager.h"

#define SLIDE RoomNpcs.slides[index]

/* a step of a room character's slide, which slows down; returns 1 once it is there */
s32 SlideRoomNpc(s32 index) {
    s32 left = SLIDE.frames_left * (SLIDE.frames_left + 1);
    s32 total = SLIDE.frames * (SLIDE.frames + 1);
    s32 done = 0;

    if (SLIDE.frames_left == 0) {
        SLIDE.x = SLIDE.to_x;
        SLIDE.y = SLIDE.to_y;
        SLIDE.from_x = 0;
        SLIDE.from_y = 0;
        SLIDE.to_x = 0;
        SLIDE.to_y = 0;
        done = 1;
    } else {
        SLIDE.frames_left--;
        SLIDE.x = SLIDE.to_x - Div(left * (SLIDE.to_x - SLIDE.from_x), total);
        SLIDE.y = SLIDE.to_y - Div(left * (SLIDE.to_y - SLIDE.from_y), total);
    }
    return done;
}
