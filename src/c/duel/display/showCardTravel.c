#include "global.h"
#include "structs/DuelFieldState.h"

s32 ShowCardTravelLayout0(void);
s32 ShowCardTravelLayout1(void);
s32 ShowCardTravelLayout2(void);

/* a card moves from one place to another; 1 at the end */
u16 ShowCardTravel(void) {
    u16 done = 0;

    switch ((s32)DuelFieldState.layout) {
        case 0:
            done = ShowCardTravelLayout0();
            break;
        case 1:
            done = ShowCardTravelLayout1();
            break;
        case 2:
            done = ShowCardTravelLayout2();
            break;
    }
    return done;
}
