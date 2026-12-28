#include "global.h"

s32 CloseListInDuel(void) {
    s32 closed;
    if (FadeOutCardList() == 0) {
        closed = 0;
    } else {
        CloseCardList();
        closed = 1;
    }
    return closed;
}
