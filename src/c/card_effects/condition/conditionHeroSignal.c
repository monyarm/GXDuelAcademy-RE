#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

u16 TestCardFlagAt(u32 location, enum CardFlag flag);

/* a monster of the player was destroyed in battle and went to the Graveyard */
u32 ConditionHeroSignal(struct CardEffectArgs *args) {
    if (args->event == CARD_EFFECT_EVENT_SENT_TO_GRAVEYARD) {
        u8 location = args->event_value;
        u32 locations =
            args->event_value; /* the card's and in the high byte that of the monster that destroyed it */
        u32 player = LOCATION_PLAYER(HIGH_BYTE(locations));

        if (player == args->player && TestCardFlagAt(location, CARD_FLAG_UNK_5) &&
            LOCATION_SLOT(LOCATION_CARD((u32)args->event_value).zone) == ZONE_GRAVEYARD)
            return 1;
    }
    return 0;
}
