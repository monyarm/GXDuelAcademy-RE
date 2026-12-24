#ifndef LATER_SCREEN_H
#define LATER_SCREEN_H

/* the text "After a few turns." of the demo duels that start in the middle; it uses the memory of DemoDuel */
struct LaterScreen
{
    u8 step;
    u8 unk_1;
    u16 frames;
};
ASSERT_SIZE(LaterScreen, 4);

extern struct LaterScreen LaterScreen asm("DemoDuel");

#endif
