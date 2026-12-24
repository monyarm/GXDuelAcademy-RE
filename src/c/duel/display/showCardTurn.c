#include "global.h"
#include "structs/DuelFieldState.h"

s32 ShowCardTurnLayout0(void);
s32 ShowCardTurnLayout1(void);
s32 ShowCardTurnLayout2(void);

/* a card changes its face or position where it is; 1 at the end */
u16 ShowCardTurn(void) {
    u16 done = 0;

    switch ((s32)DuelFieldState.layout) {
        case 0:
            done = ShowCardTurnLayout0();
            break;
        case 1:
            done = ShowCardTurnLayout1();
            break;
        case 2:
            done = ShowCardTurnLayout2();
            break;
    }
    return done;
}
