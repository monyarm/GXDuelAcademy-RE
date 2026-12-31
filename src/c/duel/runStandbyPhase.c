#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/effect_list.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

s32 HandleWinCondition(void);
void QueueAction(u16 action);
void QueueActionParam(u16 action, u16 param);
u16 CanActivateInStandbyPhase(u32 player, u32 location);
void TriggerCardEffectEvent(u32 player, u16 event, u32 cards);
void TriggerCardEffectEventAtLocation(u32 trigger, u32 cards);
void AskQuestion(const char *text);
s32 RunUpkeepCost(u32 location);

#define STATE       DUEL_FIELD->select.phase_state
#define TURN_PLAYER DUEL_FIELD->select.turn_player
#define UPKEEP      DUEL_FIELD->select.phase_frames /* the place in order_locations of the card paid for */

/* neither an empty place nor a Token */
#define IS_FACE_UP_CARD(location)                                                  \
    ((location) != LOCATION_NONE && !IS_TOKEN_SLOT_U32(LOCATION_SLOT(location)) && \
     LOCATION_U8_CARD(location).face_up)

static inline void SetOrderCount(u8 count) {
    EffectContext.order_count = count;
}

#define ORDER_CARD(location)                                             \
    EffectContext.order_locations[EffectContext.order_count] = location; \
    SetOrderCount(EffectContext.order_count + 1)

/* the effect of the card at location, for its controller */
#define TRIGGER(origin)               \
    TriggerCardEffectEventAtLocation( \
        EFFECT_TRIGGER(LOCATION_PLAYER(LOCATION_CARD(location).zone), STANDBY_PHASE, origin, location), 0)

/* one frame of the Standby Phase; 1 when it is over */
s32 RunStandbyPhase(void) {
    s32 player = TURN_PLAYER;
    s32 i;

    if (HandleWinCondition()) {
        END_DUEL();
        return 0;
    }
    switch (STATE) {
        case 0:
            if (Duelist[TURN_PLAYER].skip_standby) {
                QueueActionParam(PLAYER_ACTION(player, ACTION_SKIP_STANDBY), 0);
                STATE = 200;
                break;
            }
            QueueAction(PLAYER_ACTION(player, ACTION_ENTER_STANDBY_PHASE));
            STATE++;
            break;
        /* the upkeep costs: of the turn player's cards, */
        case 1:
            EffectContext.order_count = 0;
            for (i = 0; i <= 10; i++) {
                u8 location = DUEL_FIELD->select.field[TURN_PLAYER][i];

                if (!IS_FACE_UP_CARD(location)) continue;
                switch (card_number_to_id[LOCATION_U8_CARD(location).card]) {
                    case CARD_MESSENGER_OF_PEACE:
                    case CARD_IMPERIAL_ORDER:
                    case CARD_ORD_4993:
                    case CARD_MASK_OF_BRUTALITY:
                    case CARD_FAIRY_BOX:
                    case CARD_THE_UNFRIENDLY_AMAZON:
                    case CARD_ORD_5402:
                    case CARD_ARMOR_EXE:
                        ORDER_CARD(location);
                }
            }
            if (EffectContext.order_count == 0) {
                STATE++;
                break;
            }
            if (EffectContext.order_count > 1 && TURN_PLAYER == 0) {
                AskQuestion(str_you_have_multiple_cards_on_the_field_wit);
                STATE = 100;
                break;
            }
            STATE++;
            break;
        /* and of the opponent's Armor Exe */
        case 2:
            EffectContext.own_upkeep_count = EffectContext.order_count;
            for (i = 0; i <= 10; i++) {
                u8 location = DUEL_FIELD->select.field[1 - TURN_PLAYER][i];

                if (!IS_FACE_UP_CARD(location)) continue;
                switch (card_number_to_id[LOCATION_U8_CARD(location).card]) {
                    case CARD_ARMOR_EXE:
                        ORDER_CARD(location);
                }
            }
            if (EffectContext.order_count == 0) {
                STATE++;
                break;
            }
            STATE = 110;
            break;
        /* the effects of the Standby Phase */
        case 3:
            EffectContext.order_count = 0;
            for (i = 0; i <= 10; i++) {
                u8 location = DUEL_FIELD->select.field[TURN_PLAYER][i];

                if (!IS_FACE_UP_CARD(location)) continue;
                if (CanActivateInStandbyPhase(TURN_PLAYER, location)) {
                    ORDER_CARD(location);
                }
            }
            for (i = 0; i < Duelist[TURN_PLAYER].graveyard_count; i++) {
                u8 location = Duelist[TURN_PLAYER].graveyard[i];
                s32 activates = 0;

                switch (card_number_to_id[LOCATION_U8_CARD(location).card]) {
                    case CARD_SINISTER_SERPENT:
                    case CARD_MARIE_THE_FALLEN_ONE:
                        activates = 1;
                        break;
                    case CARD_RETURN_ZOMBIE:
                        if (Duelist[TURN_PLAYER].hand_count == 0 && Duelist[TURN_PLAYER].life_points >= 500)
                            activates = 1;
                        break;
                }
                if (activates) {
                    ORDER_CARD(location);
                }
            }
            for (i = 0; i <= 10; i++) {
                u8 location = DUEL_FIELD->select.field[1 - TURN_PLAYER][i];

                if (!IS_FACE_UP_CARD(location)) continue;
                if (CanActivateInStandbyPhase(1 - TURN_PLAYER, location)) {
                    ORDER_CARD(location);
                }
            }
            if (EffectContext.order_count == 0) {
                TriggerCardEffectEvent(TURN_PLAYER, STANDBY_PHASE, 0);
                STATE = 10;
                break;
            }
            for (i = 0; i < EffectContext.order_count; i++) {
                s32 location = EffectContext.order_locations[i];

                switch (PLACE_ZONE(LOCATION_CARD(location).zone)) {
                    case ZONE_GRAVEYARD:
                        TRIGGER(ORIGIN_GRAVEYARD);
                        break;
                    case ZONE_MONSTER:
                        TRIGGER(ORIGIN_MONSTER);
                        break;
                    case ZONE_SPELL_TRAP:
                    case ZONE_FIELD:
                        TRIGGER(ORIGIN_FACE_UP);
                        break;
                }
            }
            STATE = 10;
            break;
        case 10:
        case 11:
        case 12:
            STATE++;
            break;
        /* the player puts the costs in order */
        case 100:
            StartEffectCardList(EFFECT_LIST_EMPTY, 0);
            for (i = 0; i < EffectContext.order_count; i++)
                AddLocationToCardList(EffectContext.order_locations[i]);
            OpenEffectCardList(EffectContext.order_count, LIST_PUT_IN_ORDER);
            STATE++;
            break;
        case 101:
            for (i = 0; i < EffectContext.order_count; i++)
                EffectContext.order_locations[i] = DuelState.chosen[i].location;
            STATE = 2;
            break;
        /* paying them one by one */
        case 110:
            DUEL_FIELD->select.upkeep_step = 0;
            UPKEEP = 0;
            STATE++;
        case 111:
            if (UPKEEP < EffectContext.order_count) {
                if (!RunUpkeepCost(EffectContext.order_locations[UPKEEP])) return 0;
                DUEL_FIELD->select.upkeep_step = 0;
                UPKEEP++;
                break;
            }
            UPKEEP = 0;
            STATE = 3;
            break;
        case 200:
            AskQuestion(str_skip_the_standby_phase);
        default:
            goto over;
    }
    return 0;
over:
    return 1;
}
