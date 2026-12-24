#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

extern const u16 card_number_to_id[];
u16 F_08030834(struct CardEffectArgs *args, struct CardEffectArgs *link);
u16 TestCardFlagAt(u32 location, u32 flag);

/* whether a player may activate a card outside a chain */
u16 F_08031070(u32 player, u16 location) {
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
                args.sub_event = 6;
            break;
    }
    return F_08030834(&args, NULL);
}
