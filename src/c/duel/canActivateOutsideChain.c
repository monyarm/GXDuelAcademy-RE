#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

extern const u16 card_number_to_id[];
u16 CanActivateCardEffect(struct CardEffectArgs *args, struct CardEffectArgs *link);
u16 TestCardFlagAt(u32 location, enum CardFlag flag);

u16 CanActivateOutsideChain(u32 player, u16 location) {
    struct CardEffectArgs args;

    args.player = player;
    args.location = location;
    args.event = 0;
    switch (card_number_to_id[LOCATION_CARD(location).card]) {
        case CARD_ORD_4851:
        case CARD_CATHEDRAL_OF_NOBLES:
        case CARD_PITCH_BLACK_POWER_STONE:
        case CARD_MASS_DRIVER:
        case CARD_SPARK_GUN:
            if (LOCATION_CARD(location).face_up && TestCardFlagAt(location, CARD_FLAG_ACTIVATED))
                args.origin = ORIGIN_FACE_UP;
            break;
    }
    return CanActivateCardEffect(&args, NULL);
}
