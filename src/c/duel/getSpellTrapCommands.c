#include "global.h"
#include "structs/CardEffectArgs.h"
#include "game/card_commands.h"
#include "structs/EffectContext.h"

s32 CanActivateAfterEvent(u32 player, s32 location, struct CardEffectArgs *event, s32 source);
s32 CanActivateInResponse(struct CardEffectArgs *link, s32 location);
s32 CanActivateOutsideChain(u32 player, u32 location);

u32 GetSpellTrapCommands(s32 location, u16 timing) {
    s32 can_activate;

    if (timing & TIMING_AFTER_EVENT)
        can_activate = CanActivateAfterEvent(0, location, &EffectContext.respond_to[0], location);
    else if (timing & TIMING_IN_CHAIN)
        can_activate = CanActivateInResponse(&EffectContext.respond_to[1], location);
    else can_activate = CanActivateOutsideChain(0, location);
    if (can_activate) return MASK_BIT(COMMAND_ACTIVATE);
    return 0;
}
