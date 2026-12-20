#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"
#include "structs/Duelist.h"

struct E
{
    u8 pad[0x7C6];
    u8 f;
};
struct P
{
    u8 pad[0x5656];
    u16 f;
};
s32 EffectSasukeSamurai4(struct CardEffectArgs *a0) {
    if (!(a0->unk_2 & 8)) {
        if (((struct E *)&EffectContext)->f == 128) {
            F_08026970(a0->player, 21, 0, 0);
            return 127;
        }
        if (((struct P *)&Duelist)->f) DestroyCard(a0->player, a0->unk_6, a0->location);
    }
    return 0;
}
