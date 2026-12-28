#include "global.h"
#include "structs/CardEffectArgs.h"

u16 CanTriggerCardEffect(struct CardEffectArgs *args, struct CardEffectArgs *link);
void TriggerCardEffectEventAtLocation(u32 trigger, u32 cards);

/* a trigger made with EFFECT_TRIGGER; 1 if the card's condition for it is met */
s32 TryTriggerCardEffect(u32 trigger, u32 value) {
    struct CardEffectArgs args;

    args.player = TRIGGER_PLAYER(trigger);
    args.location = TRIGGER_LOCATION(trigger);
    args.event = TRIGGER_EVENT(trigger);
    args.origin = TRIGGER_ORIGIN(trigger);
    args.event_value = value;
    args.event_value_2 = HIGH_HALF(value);
    if (CanTriggerCardEffect(&args, NULL)) {
        TriggerCardEffectEventAtLocation(trigger, value);
        return 1;
    }
    return 0;
}
