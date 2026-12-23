#include "global.h"
#include "structs/AiState.h"

s32 F_0807414C(s32);

s32 F_08074630(void) {
    u32 done = AiState.unk_2;

    if (done == 0) {
        if ((u16)F_0807414C(1)) {
            AiState.unk_2 = done;
            AiState.unk_3 = done;
        }
        return 0;
    }
    return 1;
}
