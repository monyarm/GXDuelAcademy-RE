#include "global.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/CardStats.h"
#include "structs/DuelField.h"

s32 GetSpellSpeed(u16 card);
u16 CanActivateCardEffect(struct CardEffectArgs *args, struct CardEffectArgs *link);

/* whether the player may activate the card in response to an event; from the hand only Spells (in the other player's
   turn Quick-Play Spells) and Kuriboh, on the field Traps and Quick-Play Spells */
s32 CanActivateAfterEvent(s32 player, s32 location, struct CardEffectArgs *event) {
    struct CardEffectArgs args = *event;
    switch (PLACE_ZONE(LOCATION_CARD(location).zone)) {
        case ZONE_HAND:
            switch (CARD_STATS_RACE(card_stats[LOCATION_CARD(location).card])) {
                case TYPE_SPELL:
                    if (DUEL_FIELD->select.turn_player != player ||
                        CARD_STATS_SUBTYPE(card_stats[LOCATION_CARD(location).card]) == SUBTYPE_QUICK_PLAY)
                        break;
                    return 0;
                case TYPE_TRAP:
                    return 0;
                default:
                    if (card_number_to_id[LOCATION_CARD(location).card] != CARD_KURIBOH) return 0;
                    break;
            }
            break;
        case ZONE_MONSTER:
            switch (card_number_to_id[LOCATION_CARD(location).card]) {
                case CARD_BLAST_JUGGLER:
                case CARD_INJECTION_FAIRY_LILY:
                case CARD_WINGED_KURIBOH_LV10:
                    break;
                default:
                    return 0;
            }
            break;
        case ZONE_SPELL_TRAP:
        case ZONE_FIELD:
            switch (CARD_STATS_RACE(card_stats[LOCATION_CARD(location).card])) {
                case TYPE_TRAP:
                    break;
                case TYPE_SPELL: {
                    s32 usable = 1;
                    if (GetSpellSpeed(LOCATION_CARD(location).card) <= 1) usable = 0;
                    switch (event->event) {
                        case 0:
                        case STANDBY_PHASE:
                            if (DUEL_FIELD->select.phase == PHASE_STANDBY)
                                switch (card_number_to_id[LOCATION_CARD(location).card]) {
                                    case CARD_INSPECTION:
                                    case CARD_SENRI_EYE:
                                    case CARD_RECYCLE:
                                        usable = 1;
                                }
                    }
                    if (!usable) return 0;
                } break;
                default:
                    return 0;
            }
            if (LOCATION_CARD(location).face_up && TestCardFlagAt(location, CARD_FLAG_ACTIVATED))
                args.origin = ORIGIN_FACE_UP;
            break;
    }
    args.player = player;
    args.location = location;
    return CanActivateCardEffect(&args, NULL);
}
