#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

s32 GetMonsterCardNumber(u32 player, u32 zone);
s32 IsMonsterFaceUp(u32 player, u32 zone);
s32 GetCurrentAtk(u32 player, u32 zone);
s32 HalfRoundedUp(s32 value);
void QueueLinkCardOrZone(u32 player, u32 card, u32 target, u32 kind);

/* the targets are locations (player in bit 7), but this takes them for a player and a zone in two bytes, so it
   always looks at zone 0: probably a mistake of the original */
enum EffectHandlerStep EffectCut5009(struct CardEffectArgs *args)
{
    if (!args->negated && args->target_count == 2) {
        u16 first = args->targets[0];
        u32 player = args->targets[0];
        u32 zone = HIGH_BYTE(first);
        u16 second = args->targets[1];
        u32 second_player = second;
        u32 second_zone = HIGH_BYTE(second);

        if (GetMonsterCardNumber(player, zone) && IsMonsterFaceUp(player, zone) &&
            GetMonsterCardNumber(second_player, second_zone) && IsMonsterFaceUp(second_player, second_zone))
            QueueLinkCardOrZone(args->player, HalfRoundedUp(GetCurrentAtk(player, zone)), args->targets[1],
                                CARD_LINK_ATK_GAIN);
    }
    return EFFECT_HANDLER_STEP_DONE;
}
