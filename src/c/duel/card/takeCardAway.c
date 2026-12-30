#include "global.h"
#include "structs/Duelist.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/DuelField.h"

void ResetCardStats(u8 location);
void SetCardFlag(u32 player, u32 slot, enum CardFlag flag);
void ClearCardFlag(u32 player, u32 slot, enum CardFlag flag);
void ClearCardFlagAt(u8 location, enum CardFlag flag);
s32 IsOncePerTurnEffectMonster(s32 location);
u8 RemoveFromHand(u8 location);
void RemoveFromRemovedCards(u8 location);
void RemoveFromGraveyard(s32 location);
void RemoveLocationFromDeck(s32 location);
void RemoveLocationFromFusionDeck(s32 location);

/* takes a card out of the zone or pile it is in, before PlaceCardAt puts it into to_zone */
void TakeCardAway(u8 location, s32 to_zone) {
    s32 player = LOCATION_PLAYER(location);
    s32 slot = LOCATION_SLOT(location);
    s32 from_player = LOCATION_PLAYER(Duelist[player].cards[slot].zone);
    enum Zone from_zone = PLACE_ZONE(Duelist[player].cards[slot].zone);
    s32 from_index = ZONE_INDEX(Duelist[player].cards[slot]);

    switch (from_zone) {
        case ZONE_MONSTER:
        case ZONE_SPELL_TRAP:
        case ZONE_FIELD:
            DUEL_FIELD->select.field[from_player][from_zone + from_index] = LOCATION_NONE;
            ClearCardFlag(player, slot, CARD_FLAG_CAN_ATTACK);
            ClearCardFlag(player, slot, CARD_FLAG_ATTACK_DECLARED);
            ClearCardFlag(player, slot, CARD_FLAG_POSITION_FIXED);
            ClearCardFlag(player, slot, CARD_FLAG_POSITION_FIXED_AFTER_ATTACK);
            ClearCardFlag(player, slot, CARD_FLAG_CANNOT_ATTACK);
            ClearCardFlag(player, slot, CARD_FLAG_CONTROL_RETURNS);
            ClearCardFlag(player, slot, CARD_FLAG_SET_CARD_READY);
            ClearCardFlag(player, slot, CARD_FLAG_NEGATED);
            ClearCardFlag(player, slot, CARD_FLAG_ACTIVATED);
            if (from_zone == to_zone) break;
            ResetCardStats(location);
            if (IsOncePerTurnEffectMonster(location))
                SetCardFlag(player, slot, CARD_FLAG_ONCE_PER_TURN_EFFECT);
            switch (card_number_to_id[LOCATION_CARD(location).card]) {
                case CARD_SLATE_WARRIOR:
                    ClearCardFlag(player, slot, CARD_FLAG_ONCE_PER_TURN_EFFECT);
                    break;
                case CARD_SWORDS_OF_REVEALING_LIGHT:
                case CARD_SATELLITE_CANNON:
                case CARD_NIGHTMARES_STEELCAGE:
                case CARD_LEGENDARY_FIEND:
                case CARD_DARK_SNAKE_SYNDROME:
                case CARD_WAVE_MOTION_CANNON:
                case CARD_EXODIA_NECROSS:
                case CARD_BALLOON_LIZARD:
                case CARD_EMES_THE_INFINITY:
                case CARD_RAGING_FLAME_SPRITE:
                case CARD_BIG_CORE:
                case CARD_MAJI_GIRE_PANDA:
                case CARD_MILLENNIUM_SCORPION:
                case CARD_B_E_S_CRYSTAL_CORE:
                    LOCATION_CARD(location).turn_counter = 0;
                    break;
                case CARD_MEGAROCK_DRAGON:
                    if (to_zone != ZONE_MONSTER) LOCATION_CARD(location).effect_value = 0;
                    break;
                case CARD_COPYCAT:
                case CARD_UFOROID_FIGHTER:
                    if (to_zone != ZONE_MONSTER) LOCATION_CARD(location).effect_value = 0xFFFF;
                    break;
            }
            break;
        case ZONE_HAND:
            RemoveFromHand(location);
            switch (card_number_to_id[LOCATION_CARD(location).card]) {
                case CARD_COPYCAT:
                case CARD_UFOROID_FIGHTER:
                    LOCATION_CARD(location).effect_value = 0xFFFF;
                    break;
            }
            break;
        case ZONE_GRAVEYARD:
            RemoveFromGraveyard(location);
            switch (card_number_to_id[Duelist[player].cards[slot].card]) {
                case CARD_ORD_5489:
                case CARD_ORD_6101:
                    ClearCardFlag(player, slot, CARD_FLAG_ONCE_PER_TURN_EFFECT);
                    break;
                case CARD_COPYCAT:
                case CARD_UFOROID_FIGHTER:
                    LOCATION_CARD(location).effect_value = 0xFFFF;
                    break;
            }
            ClearCardFlagAt(location, CARD_FLAG_NORMAL_SUMMONED);
            ClearCardFlagAt(location, CARD_FLAG_SPECIAL_SUMMONED);
            ClearCardFlagAt(location, CARD_FLAG_UNK_5);
            ClearCardFlagAt(location, CARD_FLAG_REVIVED_BY_MONSTER_REBORN);
            ClearCardFlagAt(location, CARD_FLAG_SUMMONED_FROM_GRAVEYARD);
            break;
        case ZONE_REMOVED:
            RemoveFromRemovedCards(location);
            ClearCardFlagAt(location, CARD_FLAG_NORMAL_SUMMONED);
            ClearCardFlagAt(location, CARD_FLAG_SPECIAL_SUMMONED);
            ClearCardFlagAt(location, CARD_FLAG_UNK_5);
            ClearCardFlagAt(location, CARD_FLAG_REVIVED_BY_MONSTER_REBORN);
            ClearCardFlagAt(location, CARD_FLAG_SUMMONED_FROM_GRAVEYARD);
            switch (card_number_to_id[LOCATION_CARD(location).card]) {
                case CARD_COPYCAT:
                case CARD_UFOROID_FIGHTER:
                    LOCATION_CARD(location).effect_value = 0xFFFF;
                    break;
            }
            break;
        case ZONE_DECK:
            if (card_number_to_id[LOCATION_CARD(location).card] == CARD_COPYCAT)
                LOCATION_CARD(location).effect_value = 0xFFFF;
            RemoveLocationFromDeck(location);
            break;
        case ZONE_FUSION_DECK:
            RemoveLocationFromFusionDeck(location);
            break;
    }
}
