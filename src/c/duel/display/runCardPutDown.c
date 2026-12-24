#include "global.h"
#include "structs/DuelFieldState.h"

s32 ShowCardPutDownLayout0(void);
s32 ShowCardPutDown(void);
s32 ShowCardPutDownLayout2(void);

/* 1 at the end */
u16 RunCardPutDown(void) {
    u16 done = 1;
    s32 result;

    switch ((s32)DuelFieldState.layout) {
        case 0:
            result = ShowCardPutDownLayout0();
            break;
        case 1:
            result = ShowCardPutDown();
            break;
        case 2:
            result = ShowCardPutDownLayout2();
            break;
        default:
            goto end;
    }
    done = result;
end:
    return done;
}
