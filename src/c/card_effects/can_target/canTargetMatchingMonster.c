#include "global.h"
#include "card_ids.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "game/card.h"
#include "game/duel.h"

/* the face-up monsters a card destroys: those of one type, or for the two Eternal Rests those with an Equip Card */
s32 CanTargetMatchingMonster(struct CardEffectArgs *args, u16 target) {
    u32 card = LOCATION_CARD(args->location).card;
    enum Type race = LOCATION_CARD(target).race;
    s32 i;

    if (LOCATION_SLOT(LOCATION_CARD(target).zone) == ZONE_MONSTER && LOCATION_CARD(target).face_up) {
        switch (card_number_to_id[card]) {
            case CARD_WARRIOR_ELIMINATION:
                if (race == TYPE_WARRIOR) return 1;
                break;
            case CARD_ETERNAL_REST:
            case CARD_REALLY_ETERNAL_REST:
                for (i = 0; i < LOCATION_CARD(target).linked_by_count; i++) {
                    s32 kind = LINK_KIND(LOCATION_CARD(target).linked_by[i]);

                    switch (kind) {
                        case CARD_LINK_EQUIP:
                        case CARD_LINK_UNION:
                            return 1;
                    }
                }
                break;
            case CARD_ACID_RAIN:
                if (race == TYPE_MACHINE) return 1;
                break;
            case CARD_ERADICATING_AEROSOL:
                if (race == TYPE_INSECT) return 1;
                break;
            case CARD_BREATH_OF_LIGHT:
                if (race == TYPE_ROCK) return 1;
                break;
            case CARD_ETERNAL_DRAUGHT:
                if (race == TYPE_FISH) return 1;
                break;
            case CARD_LAST_DAY_OF_WITCH:
                if (race == TYPE_SPELLCASTER) return 1;
                break;
            case CARD_EXILE_OF_THE_WICKED:
                if (race == TYPE_FIEND) return 1;
                break;
        }
    }
    return 0;
}
