#include "global.h"
#include "card_ids.h"
#include "card_predicates/is_spirit_monster_cases.inc"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

void QueueAction(u16 action);
void QueueActionParam(u16 action, u16 param);
void QueueActionParams(u16 action, u16 a, u16 b);
void CleanupCardActions(void);
void ProcessCardActions(void);
void SendCardToGraveyard(s32 location, u16 move, u16 source);
void QueueShowSummonFromHand(u32 player, u32 location);
u16 TestCardFlagAt(u32 location, enum CardFlag flag);
s32 CanActivateOnEvent(u32 player, u32 location, u16 event);
void TriggerCardEffectEvent(u32 player, u16 event, u32 cards);
void TriggerCardEffectEventAtLocation(u32 trigger, u32 cards);
s32 GetOriginalAtk(u32 location);
s32 GetCardLocationAtSlot(u32 player, enum Zone zone, u32 index);
void InflictDamage(s32 player, s32 amount);
void RequestDiscard(u32 player, u32 count, u16 unused, u16 by_opponent);

#define STATE       DUEL_FIELD->select.phase_state
#define TURN_PLAYER DUEL_FIELD->select.turn_player

/* of the card at location, in the first step's loop */
#define IS_FACE_UP LOCATION_CARD(location).face_up
#define SEND_BY_CONTROLLER(move)                                                                        \
    SendCardToGraveyard(location, CARD_MOVE_BY(LOCATION_PLAYER(LOCATION_CARD(location).zone)) | (move), \
                        location)
#define DESTROY()          SEND_BY_CONTROLLER(CARD_MOVE_DESTROYED | CARD_DESTINATION_GRAVEYARD)
#define COUNT_TURN(player) QueueActionParam(PLAYER_ACTION(player, ACTION_INCREMENT_TURN_COUNTER), location)

/* one frame of the End Phase; 1 when it is over, with the discard down to the hand size limit asked for */
s32 RunEndPhase(void) {
    s32 player = TURN_PLAYER;
    s32 i;
    s32 slot;
    s32 limit;

    switch (STATE) {
        case 0:
            if (Duelist[player].skip_battle) QueueActionParam(PLAYER_ACTION(player, ACTION_SKIP_BATTLE), 0);
            QueueAction(PLAYER_ACTION(player, ACTION_ENTER_END_PHASE));
            DUEL_FIELD->select.upkeep_step = 0;
            DUEL_FIELD->select.unused_28_7 = 0;
            STATE++;
            return 0;
        case 1:
            CleanupCardActions();
            for (i = 0; i <= 1; i++) {
                for (slot = 0; slot <= 10; slot++) {
                    s32 location = DUEL_FIELD->select.field[i][slot];
                    s32 controller;
                    s32 zone;
                    u32 card;
                    s32 turns;

                    if (location == LOCATION_NONE) continue;
                    controller = LOCATION_PLAYER(LOCATION_CARD(location).zone);
                    zone = LOCATION_CARD(location).zone & 0x7F;
                    card = LOCATION_CARD(location).card;
                    turns = LOCATION_CARD(location).turn_counter;
                    switch (card_number_to_id[card]) {
                        IS_SPIRIT_MONSTER_CASES
                        if (zone != ZONE_MONSTER) break;
                        if (!IS_FACE_UP) break;
                        SEND_BY_CONTROLLER(CARD_DESTINATION_HAND);
                        break;
                        case CARD_ORD_4029:
                            if (controller != player || zone != ZONE_MONSTER || !IS_FACE_UP) break;
                            SEND_BY_CONTROLLER(CARD_DESTINATION_HAND);
                            break;
                        case CARD_SWORDS_OF_REVEALING_LIGHT:
                            if (controller != 1 - player || zone != ZONE_SPELL_TRAP || !IS_FACE_UP) break;
                            switch (turns) {
                                case 0:
                                case 1:
                                case 3:
                                    COUNT_TURN(1 - player);
                                    break;
                                case 2:
                                    COUNT_TURN(1 - player);
                                    if (TestCardFlagAt(location, CARD_FLAG_NEGATED)) break;
                                    DESTROY();
                                    break;
                            }
                            break;
                        case CARD_INSECT_QUEEN:
                            if (!TestCardFlagAt(location, CARD_FLAG_ONCE_PER_TURN_EFFECT)) break;
                            if ((LOCATION_CARD(location).zone & 0x7F) != ZONE_MONSTER) break;
                            TriggerCardEffectEventAtLocation(
                                EFFECT_TRIGGER(LOCATION_PLAYER(LOCATION_CARD(location).zone), END_PHASE,
                                               ORIGIN_MONSTER, location),
                                0);
                            break;
                        case CARD_SATELLITE_CANNON:
                            if (controller != player) break;
                            if (!IS_FACE_UP) break;
                            COUNT_TURN(player);
                            QueueActionParam(PLAYER_ACTION(player, ACTION_REFRESH_SELECTED_CARD), location);
                            QueueShowSummonFromHand(player, location);
                            break;
                        case CARD_KARATE_MAN:
                            if (controller != player || zone != ZONE_MONSTER ||
                                TestCardFlagAt(location, CARD_FLAG_ONCE_PER_TURN_EFFECT))
                                break;
                            DESTROY();
                            break;
                        case CARD_NIGHTMARES_STEELCAGE:
                            if (controller != 1 - player || zone != ZONE_SPELL_TRAP || !IS_FACE_UP) break;
                            switch (turns) {
                                case 0:
                                case 2:
                                    COUNT_TURN(1 - player);
                                    break;
                                case 1:
                                    COUNT_TURN(1 - player);
                                    if (TestCardFlagAt(location, CARD_FLAG_NEGATED)) break;
                                    DESTROY();
                                    break;
                            }
                            break;
                        case CARD_GARUDA_THE_WIND_SPIRIT:
                            if (zone != ZONE_MONSTER || controller != 1 - TURN_PLAYER || !IS_FACE_UP) break;
                            if (!CanActivateOnEvent(controller, location, END_PHASE)) break;
                            TriggerCardEffectEventAtLocation(
                                EFFECT_TRIGGER(controller, END_PHASE, ORIGIN_MONSTER, location), 0);
                            break;
                        case CARD_DARK_SNAKE_SYNDROME:
                            if (controller != player || zone != ZONE_SPELL_TRAP || !IS_FACE_UP) break;
                            COUNT_TURN(player);
                            break;
                        case CARD_MIRAGE_KNIGHT:
                            if (controller != player || zone != ZONE_MONSTER ||
                                !TestCardFlagAt(location, CARD_FLAG_ONCE_PER_TURN_EFFECT))
                                break;
                            SEND_BY_CONTROLLER(CARD_DESTINATION_REMOVED);
                            break;
                        case CARD_GOBLIN_ATTACK_FORCE:
                        case CARD_TOON_GOBLIN_ATTACK_FORCE:
                        case CARD_GIANT_ORC:
                        case CARD_GOBLIN_ELITE_ATTACK_FORCE:
                        case CARD_INDOMITABLE_FIGHTER_LEI_LEI:
                            if (controller != player || zone != ZONE_MONSTER ||
                                !TestCardFlagAt(location, CARD_FLAG_POSITION_FIXED_AFTER_ATTACK))
                                break;
                            /* the first End Phase is that of the attack, the second that of the next turn */
                            if (TestCardFlagAt(location, CARD_FLAG_ONCE_PER_TURN_EFFECT))
                                QueueActionParams(ACTION_PLAYER_1 | ACTION_CLEAR_CARD_FLAG, location,
                                                  CARD_FLAG_ONCE_PER_TURN_EFFECT);
                            else
                                QueueActionParams(ACTION_PLAYER_1 | ACTION_CLEAR_CARD_FLAG, location,
                                                  CARD_FLAG_POSITION_FIXED_AFTER_ATTACK);
                            break;
                        case CARD_DESTINY_BOARD:
                        case CARD_BOTTOMLESS_SHIFTING_SAND:
                        case CARD_THE_FIRST_SARCOPHAGUS:
                            if (controller != 1 - player || zone != ZONE_SPELL_TRAP || !IS_FACE_UP) break;
                            if (TestCardFlagAt(location, CARD_FLAG_NEGATED)) break;
                            TriggerCardEffectEventAtLocation(
                                EFFECT_TRIGGER(controller, END_PHASE, ORIGIN_FACE_UP, location), 0);
                            break;
                        case CARD_LABYRINTH_OF_NIGHTMARE:
                            if (zone != ZONE_SPELL_TRAP || !IS_FACE_UP ||
                                TestCardFlagAt(location, CARD_FLAG_NEGATED))
                                break;
                            TriggerCardEffectEventAtLocation(
                                EFFECT_TRIGGER(controller, END_PHASE, ORIGIN_FACE_UP, location), 0);
                            break;
                    }
                }
            }
            ProcessCardActions();
            if (!EffectContext.unused_2D4[1].unused_14) TriggerCardEffectEvent(TURN_PLAYER, END_PHASE, 0);
            STATE++;
            return 0;
        case 2:
            if (Duelist[TURN_PLAYER].power_bond_count) {
                s32 damage = 0;

                for (i = 0; i < Duelist[TURN_PLAYER].power_bond_count; i++)
                    damage += GetOriginalAtk(Duelist[TURN_PLAYER].power_bond_monsters[i]);
                for (i = 0; i <= 4; i++) {
                    s32 location = GetCardLocationAtSlot(TURN_PLAYER, ZONE_SPELL_TRAP, i);

                    if (location != LOCATION_NONE &&
                        card_number_to_id[LOCATION_CARD(location).card] == CARD_POWER_BOND) {
                        QueueShowSummonFromHand(TURN_PLAYER, location);
                        break;
                    }
                }
                InflictDamage(TURN_PLAYER, damage);
                Duelist[TURN_PLAYER].power_bond_count = 0;
            }
            STATE++;
            return 0;
        case 3:
            STATE++;
            return 0;
    }
    limit = 6;
    if (Duelist[player].hieroglyph_lithograph_active) limit = 7;
    if (!CountCardInZones(CARD_INFINITE_CARDS, LOCATION_NONE, PLAYER_MASK_BOTH, ZONE_MASK_SPELL_TRAP,
                          STATE_FACE_UP | STATE_ATTACK | STATE_DEFENSE | STATE_IN_EFFECT, 1) &&
        Duelist[player].hand_count > limit)
        RequestDiscard(player, Duelist[player].hand_count - limit, 0, 0);
    return 1;
}
