#include "global.h"
#include "structs/PromptState.h"

void F_08095FF8(void);
s32 F_08009834(void);

s32 F_08009C94(void) {
    s32 v;
    F_08095FF8();
    v = PromptState.unk_801;
    if (v > 6) return 0;
    if (v < 0) return 0;
    return (u16)F_08009834();
}
