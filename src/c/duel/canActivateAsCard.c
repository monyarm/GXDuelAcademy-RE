#include "global.h"
#include "structs/CardEffectArgs.h"

u16 CanActivateCardEffect(struct CardEffectArgs *args, struct CardEffectArgs *link);

u16 CanActivateAsCard(struct CardEffectArgs *event, struct CardEffectArgs *link, u32 player, u32 location) {
    struct CardEffectArgs args = *event;

    args.location = location;
    args.player = player;
    return CanActivateCardEffect(&args, link);
}
