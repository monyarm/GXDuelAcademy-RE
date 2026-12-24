#include "global.h"

s32 CloseResultsInDuel(void) {
    if (FadeOutDuelResults() != 0) {
        return 1;
    } else {
        return 0;
    }
}
