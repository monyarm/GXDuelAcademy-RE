#include "global.h"
#include "structs/CardEffectArgs.h"

s32 EffectSolomonsLawbook(struct CardEffectArgs *args) {
    s32 v0;
    if (BIT(args->unk_2, 3) == 0) {
        if (args->player != 0) {
            v0 = 32814;
        } else {
            v0 = 46;
        }
        F_08022084(v0, 1);
    }
    return 0;
}
