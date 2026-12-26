#include "global.h"
#include "structs/EventWork.h"
#include "structs/RoomState.h"

/* what OpenTimedDuelNotice made: the number and the text */
#define NOTICE_SPRITES (RoomState.counters[0] + RoomState.counters[1])
#define OPENING_FRAMES 10

/* opens the window over the timed duel's number and time limit, closes it after 90 frames;
   returns 1 when it is gone */
s32 RunTimedDuelNotice(void) {
    u32 i;
    u32 width, height;

    REG_DISPCNT |= DISPCNT_WIN0;
    switch (EventWork.result) {
        case 0:
            for (i = 0; i < NOTICE_SPRITES; i++) SHOW_SPRITE(RoomState.sprites[i]);
            REG_BLDCNT = BLDCNT_BLACK | BLDCNT_TOP(BLDCNT_ALL & ~BLDCNT_OBJ | BLDCNT_BACKDROP) |
                         BLDCNT_BOT(BLDCNT_ALL | BLDCNT_BACKDROP);
            REG_BLDY = 8;
            EventWork.result++;
            break;
        case 1:
            EventWork.frames_left--;
            width = Div(EventWork.frames_left * 96, OPENING_FRAMES);
            height = Div(EventWork.frames_left * 56, OPENING_FRAMES);
            REG_WIN0H = WINDOW_RANGE_BYTES(24 + width, 216 - width);
            REG_WIN0V = WINDOW_RANGE_BYTES(24 + height, 136 - height);
            if (EventWork.frames_left == 0) {
                EventWork.frames_left = 90;
                EventWork.result++;
            }
            break;
        case 2:
            if (--EventWork.frames_left == 0) {
                EventWork.frames_left = OPENING_FRAMES;
                EventWork.result++;
            }
            break;
        case 3:
            EventWork.frames_left--;
            i = OPENING_FRAMES - EventWork.frames_left;
            width = Div(i * 96, OPENING_FRAMES);
            height = Div(i * 56, OPENING_FRAMES);
            REG_WIN0H = WINDOW_RANGE_BYTES(24 + width, 216 - width);
            REG_WIN0V = WINDOW_RANGE_BYTES(24 + height, 136 - height);
            if (EventWork.frames_left == 0) {
                for (i = 0; i < NOTICE_SPRITES; i++) HIDE_SPRITE(RoomState.sprites[i]);
                EventWork.result++;
            }
            break;
        case 4:
            for (i = 0; i < NOTICE_SPRITES; i++) FreeSprite(RoomState.sprites[i]);
            EventWork.frames_left = 0;
            EventWork.result++;
            break;
        default:
            return 1;
    }
    return 0;
}
