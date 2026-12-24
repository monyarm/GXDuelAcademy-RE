#include "global.h"

s32 CloseListInDuel(void) {
    s32 v0;
    if (FadeOutCardList() == 0) {
        v0 = 0;
    } else {
        CloseCardList();
        v0 = 1;
    }
    return v0;
}
