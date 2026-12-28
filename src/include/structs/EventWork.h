#ifndef EVENT_WORK_H
#define EVENT_WORK_H

#include "structs/OptionPicker.h"

struct EventWork
{
    struct OptionPicker picker;
    u8 unused_20[4];
    s16 result; /* of the last question or random number, for the switch command */
    s16 frames_left;
    u16 step; /* of the question */
    u8 unused_2A[2];
};
ASSERT_SIZE(EventWork, 0x2C);

extern struct EventWork EventWork;

#endif
