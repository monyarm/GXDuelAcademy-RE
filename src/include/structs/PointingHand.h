#ifndef POINTING_HAND_H
#define POINTING_HAND_H

/* the hand that points at the cursor's place, in one of two blocks of tiles while the other is loaded */
struct PointingHand
{
    u16 block:1;
    u8 loaded:1;
    u8 unused_0_2:6;
    u8 unused_1;
    u16 shape; /* its OBJ shape in the high byte and size in the low one */
};
ASSERT_SIZE(PointingHand, 4);

/* of the field's layouts */
extern struct PointingHand PointingHandLayout0, PointingHandLayout1;

#endif
