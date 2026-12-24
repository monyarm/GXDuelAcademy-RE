#include "global.h"
#include "structs/CardEffectArgs.h"

u16 F_08030834(struct CardEffectArgs *args, struct CardEffectArgs *link);

u16 CanActivateOnEvent(u32 player, u32 location, u16 event) {
    struct CardEffectArgs args;

    args.player = player;
    args.location = location;
    args.event = event;
    return F_08030834(&args, NULL);
}
