#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelState.h"
#include "structs/EffectContext.h"

s32 F_0803123C(u32 player, s32 location, struct CardEffectArgs *event, s32 source);
s32 CanActivateInResponse(struct CardEffectArgs *link, s32 location);
s32 CanActivateOutsideChain(u32 player, u32 location);

/* timing: bit 2 after an event, bit 3 after a link of a chain */
u32 GetSpellTrapCommands(s32 location, u16 timing) {
    s32 can_activate;

    if (BIT(timing, 2)) can_activate = F_0803123C(0, location, &EffectContext.respond_to[0], location);
    else if (BIT(timing, 3)) can_activate = CanActivateInResponse(&EffectContext.respond_to[1], location);
    else can_activate = CanActivateOutsideChain(0, location);
    if (can_activate) return MASK_BIT(COMMAND_ACTIVATE);
    return 0;
}
