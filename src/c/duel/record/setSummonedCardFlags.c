#include "global.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/MonsterRecord.h"

s32 UseOncePerTurnEffect(s32 location);
s32 CanFlipFaceDownAtLocation(s32 location);
s32 IsUnionMonster(u16 card);
u16 TestCardFlagAt(u32 location, enum CardFlag flag);
void TriggerCardEffectEventAtLocation(u32 trigger, u16 location);

void SetSummonedCardFlags(s32 location, u16 flags, u32 kind) {
    s32 i;

    switch (card_number_to_id[LOCATION_CARD(location).card]) {
        case CARD_SATELLITE_CANNON:
        case CARD_BALLOON_LIZARD:
            QueueActionParam(PLAYER_ACTION(location & LOCATION_PLAYER_BIT, ACTION_RESET_TURN_COUNTER),
                             (u16)location);
            break;
        case CARD_BIG_CORE:
            QueueActionParams(PLAYER_ACTION(LOCATION_PLAYER(location), ACTION_SET_TURN_COUNTER),
                              (u16)location, 3);
            break;
        case CARD_B_E_S_CRYSTAL_CORE:
            QueueActionParams(PLAYER_ACTION(LOCATION_PLAYER(location), ACTION_SET_CARD_FLAG), (u16)location,
                              CARD_FLAG_ONCE_PER_TURN_EFFECT);
            QueueActionParams(PLAYER_ACTION(LOCATION_PLAYER(location), ACTION_SET_TURN_COUNTER),
                              (u16)location, 3);
            break;
        case CARD_ORD_4377:
        case CARD_ORD_4378:
        case CARD_ORD_4379:
        case CARD_ORD_4586:
        case CARD_ORD_5518:
        case CARD_TRIBE_INFECTING_VIRUS:
        case CARD_BLACK_LUSTER_SOLDIER_ENVOY_OF_THE_BEGINNING:
        case CARD_THE_CREATOR:
#if REGION_JP
        case CARD_INSECT_QUEEN:
#endif
            QueueActionParams(
                PLAYER_ACTION(LOCATION_CARD(location).zone & LOCATION_PLAYER_BIT, ACTION_SET_CARD_FLAG),
                (u16)location, CARD_FLAG_ONCE_PER_TURN_EFFECT);
            break;
#if !REGION_JP
        case CARD_INSECT_QUEEN:
            QueueActionParams(PLAYER_ACTION(LOCATION_PLAYER(location), ACTION_CLEAR_CARD_FLAG), (u16)location,
                              CARD_FLAG_ONCE_PER_TURN_EFFECT);
            break;
#endif
        case CARD_SLATE_WARRIOR:
            break;
        default:
            if (!UseOncePerTurnEffect(location))
                QueueActionParams(PLAYER_ACTION(location & LOCATION_PLAYER_BIT, ACTION_CLEAR_CARD_FLAG),
                                  (u16)location, CARD_FLAG_ONCE_PER_TURN_EFFECT);
            break;
    }
    if (flags & SUMMON_FROM_GRAVEYARD) {
        s32 owner = LOCATION_PLAYER(location);
        for (i = 5; i < 10; i++) {
            u32 other = DUEL_FIELD->select.field[owner][i];
            if (other != LOCATION_NONE && !IS_TOKEN_SLOT_U32(LOCATION_SLOT(other)) &&
                LOCATION_U8_CARD(other).face_up && !TestCardFlagAt(other, CARD_FLAG_NEGATED))
                switch (card_number_to_id[LOCATION_U8_CARD(other).card]) {
                    case CARD_CARD_OF_SAFE_RETURN:
                        TriggerCardEffectEventAtLocation(
                            EFFECT_TRIGGER(owner, CARD_EFFECT_EVENT_SPECIAL_SUMMONED, ORIGIN_FACE_UP, other),
                            location);
                }
        }
    }
    if (IsUnionMonster(LOCATION_CARD(location).card))
        QueueActionParams(PLAYER_ACTION(LOCATION_PLAYER(location), ACTION_SET_CARD_FLAG), (u16)location,
                          CARD_FLAG_ONCE_PER_TURN_EFFECT_2);
    if (CanFlipFaceDownAtLocation(location) && kind != MONSTER_RECORD_FLIP_SUMMON)
        QueueActionParams(PLAYER_ACTION(location & LOCATION_PLAYER_BIT, ACTION_SET_CARD_FLAG), (u16)location,
                          CARD_FLAG_ONCE_PER_TURN_EFFECT_2);
}
