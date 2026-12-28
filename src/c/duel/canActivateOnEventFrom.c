#include "global.h"
#include "structs/CardEffectArgs.h"

u16 CanActivateCardEffect(struct CardEffectArgs *args, struct CardEffectArgs *link);

u16 CanActivateOnEventFrom(u32 player, u32 location, u16 event, u16 origin) {
    struct CardEffectArgs args;

    args.player = player;
    args.location = location;
    args.event = event;
    args.origin = origin;
    return CanActivateCardEffect(&args, NULL);
}
