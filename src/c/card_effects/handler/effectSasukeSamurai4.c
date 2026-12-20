#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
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
s32 EffectSasukeSamurai4(struct CardEffectArgs *args) {
    if (!(CARD_EFFECT_ARGS_NEGATED(args))) {
        if (((struct E *)&EffectContext)->f == 128) {
            F_08026970(args->player, 21, 0, 0);
            return 127;
        }
        if (((struct P *)&Duelist)->f) DestroyCard(args->player, args->unk_6, args->location);
    }
    return 0;
}
