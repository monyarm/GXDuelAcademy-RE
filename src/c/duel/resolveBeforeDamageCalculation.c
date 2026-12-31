#include "global.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/link_duel.h"
#include "structs/BattleState.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelEngine.h"
#include "structs/DuelField.h"
#include "structs/DuelProgress.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"
#include "structs/SysState.h"
#include "strings/system_string.h"

u16 TestCardFlagAt(u32 location, enum CardFlag flag);
void QueueActionParams(enum Action action, u32 a, u32 b);
void QueueActionParams3(enum Action action, u16 a, u32 b, u32 c);

u16 RewindBattleIfInvalid(void);
void OnAttackNegated(u32 location);
u16 CardHasAttribute(u32 location, enum Attribute attribute);
void TriggerCardEffectEvent(s32 player, u32 event, u32 cards);
void TriggerCardEffectEventAtLocation(u32 trigger, u32 cards);
void EvaluateBattle(u32 player, u16 zero_atk);
void ReplaceStringInTemplate2(char *out, const char *template, const char *text);
char *GetCardName(u16 location);
void AskYesOrNoQuestion(const char *text);
u32 QueueDuelCommandOneArg(u16 command, u16 a);
void QueueShowSummonFromHand(u32 player, u32 location);
s32 HandleWinCondition(void);

/* the effect of the card at `location` counts in this battle */
#define TURN_EFFECT_ON(player, location, flag) \
    QueueActionParams(PLAYER_ACTION(player, ACTION_SET_CARD_FLAG), location, flag)
#define TURN_EFFECT_ON_SHOWN(player, location, flag) \
    TURN_EFFECT_ON(player, location, flag);          \
    QueueActionParam(PLAYER_ACTION(player, ACTION_REFRESH_SELECTED_CARD), location)
#define NUMBER(location) card_number_to_id[LOCATION_CARD(location).card]
#define CARDS            HALVES(BattleState.attacker, BattleState.target)
#define CARDS_OF_TARGET  HALVES(BattleState.target, BattleState.attacker)
/* what the battle display shows of `side`; without the damage, which is added when it is passed on */
#define SHOWN_OF(side, is_card_shown) \
    ((is_card_shown) | BattleState.sides[side].defense_position << 1 | BattleState.sides[side].destroyed << 2)

/* step of a battle: the effects that count during the damage calculation, the first evaluation of the battle and its
   display. The numbers from 10 on ask the attacked player about the card's effect that makes the attacker's ATK 0 */
u16 ResolveBeforeDamageCalculation(s32 player) {
    char text[256];

    switch (BattleState.substep) {
        case 0:
            if (BattleState.attack_negated) {
                OnAttackNegated(BattleState.attacker);
                QueueActionParams(PLAYER_ACTION(player, ACTION_SET_CARD_FLAG), BattleState.attacker,
                                  CARD_FLAG_POSITION_FIXED);
                return 1;
            }
            if (RewindBattleIfInvalid()) {
                BattleState.step = BATTLE_STEP_START;
                BattleState.substep = 0;
                return 0;
            }
            switch (NUMBER(BattleState.attacker)) {
                case CARD_INSECT_SOLDIERS_OF_THE_SKY:
                    if (!BattleState.direct_attack && CardHasAttribute(BattleState.target, ATTR_WIND)) {
                        TURN_EFFECT_ON_SHOWN(player, BattleState.attacker, CARD_FLAG_ONCE_PER_TURN_EFFECT);
                    }
                    break;
                case CARD_LUMINOUS_SOLDIER:
                    if (!BattleState.direct_attack && CardHasAttribute(BattleState.target, ATTR_DARK)) {
                        TURN_EFFECT_ON_SHOWN(player, BattleState.attacker, CARD_FLAG_ONCE_PER_TURN_EFFECT);
                    }
                    break;
                case CARD_INJECTION_FAIRY_LILY:
                    TriggerCardEffectEvent(player, CARD_EFFECT_EVENT_18, CARDS);
                    BattleState.substep++;
                    return 0;
                case CARD_MIRAGE_KNIGHT:
                    TURN_EFFECT_ON(player, BattleState.attacker, CARD_FLAG_ONCE_PER_TURN_EFFECT);
                    break;
                case CARD_PENUMBRAL_SOLDIER_LADY:
                    if (!BattleState.direct_attack && CardHasAttribute(BattleState.target, ATTR_LIGHT)) {
                        TURN_EFFECT_ON_SHOWN(player, BattleState.attacker, CARD_FLAG_ONCE_PER_TURN_EFFECT);
                    }
                    break;
                case CARD_STEAMROID:
                    if (!BattleState.direct_attack) {
                        TURN_EFFECT_ON_SHOWN(player, BattleState.attacker, CARD_FLAG_ATTACKS_MONSTER);
                    }
                    break;
                case CARD_GOBLIN_ATTACK_FORCE:
                case CARD_TOON_GOBLIN_ATTACK_FORCE:
                case CARD_GIANT_ORC:
                case CARD_GOBLIN_ELITE_ATTACK_FORCE:
                case CARD_INDOMITABLE_FIGHTER_LEI_LEI:
                    TURN_EFFECT_ON(player, BattleState.attacker, CARD_FLAG_ONCE_PER_TURN_EFFECT);
                    break;
                case CARD_SASUKE_SAMURAI_4:
                    TriggerCardEffectEventAtLocation(
                        EFFECT_TRIGGER(player, CARD_EFFECT_EVENT_18, ORIGIN_MONSTER, BattleState.attacker),
                        CARDS);
                    break;
            }
            QueueActionParam(PLAYER_ACTION(player, ACTION_REFRESH_CARD_STATS), BattleState.attacker);
            if (!BattleState.direct_attack) switch (NUMBER(BattleState.target)) {
                    case CARD_LUMINOUS_SOLDIER:
                        if (CardHasAttribute(BattleState.attacker, ATTR_DARK)) {
                            TURN_EFFECT_ON_SHOWN(OPPONENT(player), BattleState.target,
                                                 CARD_FLAG_ONCE_PER_TURN_EFFECT);
                        }
                        break;
                    case CARD_INJECTION_FAIRY_LILY:
                        TriggerCardEffectEvent(OPPONENT(player), CARD_EFFECT_EVENT_18, CARDS_OF_TARGET);
                        BattleState.substep++;
                        return 0;
                    case CARD_MIRAGE_KNIGHT:
                        TURN_EFFECT_ON(OPPONENT(player), BattleState.target, CARD_FLAG_ONCE_PER_TURN_EFFECT);
                        break;
                    case CARD_PENUMBRAL_SOLDIER_LADY:
                        if (CardHasAttribute(BattleState.attacker, ATTR_LIGHT)) {
                            TURN_EFFECT_ON_SHOWN(OPPONENT(player), BattleState.target,
                                                 CARD_FLAG_ONCE_PER_TURN_EFFECT);
                        }
                        break;
                    case CARD_SASUKE_SAMURAI_4:
                        if (LOCATION_CARD(BattleState.target).face_up) {
                            TriggerCardEffectEventAtLocation(
                                EFFECT_TRIGGER(OPPONENT(player), CARD_EFFECT_EVENT_18, ORIGIN_MONSTER,
                                               BattleState.target),
                                CARDS_OF_TARGET);
                            BattleState.substep++;
                            return 0;
                        }
                        break;
                    case CARD_STEAMROID:
                        TURN_EFFECT_ON_SHOWN(OPPONENT(player), BattleState.target, CARD_FLAG_IS_ATTACKED);
                        break;
                }
            QueueActionParam(PLAYER_ACTION(player, ACTION_REFRESH_CARD_STATS), BattleState.target);
            BattleState.substep++;
            return 0;
        case 1:
            if (RewindBattleIfInvalid()) {
                DUEL_FIELD->select.phase_substep = 30;
                BattleState.step = BATTLE_STEP_START;
                BattleState.substep = 0;
                return 0;
            }
            EvaluateBattle(player, 0);
            if (!BattleState.direct_attack && LOCATION_CARD(BattleState.target).face_up)
                switch (NUMBER(BattleState.target)) {
                    case CARD_ORD_4377:
                    case CARD_ORD_4378:
                    case CARD_ORD_4379:
                        if (TestCardFlagAt(BattleState.target, CARD_FLAG_ONCE_PER_TURN_EFFECT)) {
                            BattleState.substep = 10;
                            return 0;
                        }
                }
            BattleState.substep++;
            return 0;
        case 2:
            QueueActionParams(PLAYER_ACTION(player, ACTION_OPEN_BATTLE_DISPLAY),
                              (u8)(player ? BattleState.target : BattleState.attacker),
                              (u8)(player ? BattleState.attacker : BattleState.target));
            BattleState.substep++;
            return 0;
        case 3: {
            u32 action = PLAYER_ACTION(player, ACTION_RUN_BATTLE_DISPLAY);
            u16 value = BattleState.sides[0].battle_value;
            u16 other_value = BattleState.sides[1].battle_value;
            s32 other_shown = SHOWN_OF(1, player || !BattleState.direct_attack);
            s32 card_shown = SHOWN_OF(0, player != 1 || !BattleState.direct_attack);
            u32 shown = BattleState.sides[0].damage ? card_shown | BATTLE_SHOWS_DAMAGE : card_shown;

            QueueActionParams3(
                action, value, other_value,
                (BattleState.sides[1].damage ? other_shown | BATTLE_SHOWS_DAMAGE : other_shown) << 8 | shown);
            BattleState.substep++;
            return 0;
        }
        case 4:
            OnAttackNegated(BattleState.attacker);
            QueueActionParams(PLAYER_ACTION(player, ACTION_SET_CARD_FLAG), BattleState.attacker,
                              CARD_FLAG_POSITION_FIXED);
            switch (NUMBER(BattleState.attacker)) {
                case CARD_ZONE_EATER:
                case CARD_SWORDSMAN_FROM_A_FOREIGN_LAND:
                    TriggerCardEffectEventAtLocation(EFFECT_TRIGGER(player, CARD_EFFECT_EVENT_DAMAGE_STEP,
                                                                    ORIGIN_MONSTER, BattleState.attacker),
                                                     CARDS);
                    break;
                case CARD_SATELLITE_CANNON:
                    QueueActionParam(PLAYER_ACTION(player, ACTION_RESET_TURN_COUNTER), BattleState.attacker);
                    break;
            }
            BattleState.substep++;
            return 0;
        case 10:
            if (player) {
                ReplaceStringInTemplate2(text, str_5_s_7_has_been_selected_as_attack_target_3,
                                         GetCardName(BattleState.target));
                AskYesOrNoQuestion(text);
                BattleState.substep++;
            } else if (!SysState.duel_linked) {
                PromptState.answer = 1;
                BattleState.substep++;
            } else {
                QueueDuelCommandOneArg(DUEL_COMMAND_QUESTION, LOCATION_CARD(BattleState.target).card);
                DuelEngine.question_answered = 0;
            }
            BattleState.substep++;
            return 0;
        case 11:
            if (DuelEngine.question_answered) {
                PromptState.answer = DuelEngine.question_answer;
                BattleState.substep++;
            }
            return 0;
        case 12:
            if (PromptState.answer) {
                QueueShowSummonFromHand(OPPONENT(player), BattleState.target);
                QueueActionParams(PLAYER_ACTION(OPPONENT(player), ACTION_CLEAR_CARD_FLAG), BattleState.target,
                                  CARD_FLAG_ONCE_PER_TURN_EFFECT);
                QueueAction(PLAYER_ACTION(player, ACTION_ZERO_ATTACKER_ATK));
                BattleState.substep++;
            } else BattleState.substep = 2;
            return 0;
        case 13:
            EvaluateBattle(player, 1);
            BattleState.substep = 2;
            return 0;
    }
    if (HandleWinCondition()) {
        END_DUEL();
    }
    return 1;
}
