#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/Duelist.h"

void SetCardFlagAt(u32 location, enum CardFlag flag);
void ClearCardFlagAt(u32 location, enum CardFlag flag);
s32 IsUnionMonster(u16 card);
s32 CanFlipFaceDownAtLocation(s32 location);
s32 IsOncePerTurnEffectMonster(s32 location);

/* a new turn: sets or clears the flags of a card's effects that work once per turn */
void ResetOncePerTurnFlags(s32 location) {
    if (IS_TOKEN_SLOT_U32(LOCATION_SLOT(location))) {
        ClearCardFlagAt(location, CARD_FLAG_ONCE_PER_TURN_EFFECT);
        return;
    }
    if (IsUnionMonster(LOCATION_CARD(location).card))
        SetCardFlagAt(location, CARD_FLAG_ONCE_PER_TURN_EFFECT_2);
    switch (card_number_to_id[LOCATION_CARD(location).card]) {
        case CARD_ORD_4377:
        case CARD_ORD_4378:
        case CARD_ORD_4379:
        case CARD_SLATE_WARRIOR:
        case CARD_ORD_5489:
            switch (LOCATION_SLOT(LOCATION_CARD(location).zone)) {
                case ZONE_MONSTER:
                    break;
                default:
                    ClearCardFlagAt(location, CARD_FLAG_ONCE_PER_TURN_EFFECT);
                    break;
            }
            break;
        case CARD_ORD_4468:
        case CARD_ORD_4923:
            switch (LOCATION_SLOT(LOCATION_CARD(location).zone)) {
                case ZONE_MONSTER:
                case ZONE_SPELL_TRAP:
                case ZONE_FIELD:
                case ZONE_GRAVEYARD:
                    break;
                default:
                    ClearCardFlagAt(location, CARD_FLAG_ONCE_PER_TURN_EFFECT);
                    break;
            }
            break;
        default:
            ClearCardFlagAt(location, CARD_FLAG_ONCE_PER_TURN_EFFECT);
            break;
    }
    if (CanFlipFaceDownAtLocation(location)) SetCardFlagAt(location, CARD_FLAG_ONCE_PER_TURN_EFFECT_2);
    if (IsOncePerTurnEffectMonster(location)) SetCardFlagAt(location, CARD_FLAG_ONCE_PER_TURN_EFFECT);
    switch (card_number_to_id[LOCATION_CARD(location).card]) {
        case CARD_BLACK_LUSTER_SOLDIER_ENVOY_OF_THE_BEGINNING:
            SetCardFlagAt(location, CARD_FLAG_ONCE_PER_TURN_EFFECT_2);
            SetCardFlagAt(location, CARD_FLAG_ONCE_PER_TURN_EFFECT);
            break;
        case CARD_ELEMENT_DRAGON:
            SetCardFlagAt(location, CARD_FLAG_ONCE_PER_TURN_EFFECT_2);
            break;
        case CARD_PITCH_BLACK_POWER_STONE:
            SetCardFlagAt(location, CARD_FLAG_ONCE_PER_TURN_EFFECT);
            break;
    }
}
