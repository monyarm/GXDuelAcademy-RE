#include "global.h"
#include "video.h"
#include "structs/SysState.h"

#define TIMER_Y           117
#define TIMER_TILE_DIGITS 0x28C
#define TIMER_TILE_NONE   0x296 /* a dash: this duel is not timed */
#define DIGIT_TILE(digit) OBJ_TILE((digit) + TIMER_TILE_DIGITS, 1, palette)

extern const u16 turn_timer_x[];

void AddOamEntry(u32 position, enum ObjShape shape, u16 tile);
s32 IsDuelTimed(void);
s32 IsTimeWarningOn(s32 player, u32 time);

/* the first player's time left as H:MM:SS, blinking when it runs out */
void DrawTurnTimer(u16 seconds) {
    s32 i;
    u16 hours, minutes;
    u16 warning = IsTimeWarningOn(0, seconds);
    s32 palette = 3;

    if (!IsDuelTimed()) {
        for (i = 0; i < 5; i++)
            AddOamEntry(POSITION(turn_timer_x[i], TIMER_Y), OBJ_8x8, OBJ_TILE(TIMER_TILE_NONE, 1, 3));
        return;
    }
    if (warning && (SysState.frame_count >> 2 & 1)) palette = 4;
    hours = seconds / 3600;
    seconds -= hours * 3600;
    AddOamEntry(POSITION(turn_timer_x[0], TIMER_Y), OBJ_8x8, DIGIT_TILE(hours % 10));
    minutes = seconds / 60;
    seconds -= minutes * 60;
    AddOamEntry(POSITION(turn_timer_x[1], TIMER_Y), OBJ_8x8, DIGIT_TILE(minutes / 10 % 10));
    AddOamEntry(POSITION(turn_timer_x[2], TIMER_Y), OBJ_8x8, DIGIT_TILE(minutes % 10));
    AddOamEntry(POSITION(turn_timer_x[3], TIMER_Y), OBJ_8x8, DIGIT_TILE(seconds / 10 % 10));
    AddOamEntry(POSITION(turn_timer_x[4], TIMER_Y), OBJ_8x8, DIGIT_TILE(seconds % 10));
}
