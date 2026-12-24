#ifndef EVENT_WORK_H
#define EVENT_WORK_H

struct EventWork
{
    u8 unk_0[0x24];
    s16 result; /* of the last question or random number, for the switch command */
    s16 frames_left;
    u8 unk_28[4];
};
ASSERT_SIZE(EventWork, 0x2C);

extern struct EventWork EventWork;

#endif
