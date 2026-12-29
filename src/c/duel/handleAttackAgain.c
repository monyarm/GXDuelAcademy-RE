#include "global.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/AttackPlan.h"
#include "structs/BattleState.h"
#include "structs/DuelField.h"
#include "structs/PromptState.h"

void AskYesOrNoQuestion(const char *text);
s32 CanMonsterAttack(s32 location);
u16 CardHasAttribute(u32 location, enum Attribute attribute);
s32 FindBestAttack(struct AttackPlan *best, u32 attacker);
void QueueShowSummonFromHand(u32 player, u32 location);
void RestoreDuelistsForAi(void);
void SaveDuelistsForAi(void);
u16 TestCardFlag(u32 player, u32 slot, enum CardFlag flag);

/* step 6 of the Battle Phase: Black Luster Soldier - Envoy of the Beginning, or Element Dragon with a WIND monster on
   the field, may attack once more after destroying a monster */
u16 HandleAttackAgain(s32 player) {
    s32 i, k;

    switch (DUEL_FIELD->select.phase_substep) {
        case 0:
            switch (card_number_to_id[LOCATION_CARD(BattleState.attacker).card]) {
                case CARD_BLACK_LUSTER_SOLDIER_ENVOY_OF_THE_BEGINNING:
                    if (LOCATION_CARD(BattleState.attacker).zone == PLAYER_ZONE(player & 1, ZONE_MONSTER) &&
                        !LOCATION_CARD(BattleState.attacker).defense_position &&
                        LOCATION_CARD(BattleState.attacker).face_up &&
                        TestCardFlagAt(BattleState.attacker, CARD_FLAG_ONCE_PER_TURN_EFFECT_2)) {
                        DUEL_FIELD->select.phase_substep = 3;
                        return 0;
                    }
                    break;
                case CARD_ELEMENT_DRAGON:
                    if (LOCATION_CARD(BattleState.attacker).zone == PLAYER_ZONE(player & 1, ZONE_MONSTER) &&
                        !LOCATION_CARD(BattleState.attacker).defense_position &&
                        LOCATION_CARD(BattleState.attacker).face_up &&
                        TestCardFlagAt(BattleState.attacker, CARD_FLAG_ONCE_PER_TURN_EFFECT_2)) {
                        s32 found = 0;
                        for (i = 0; i < 2 && found == 0; i++)
                            for (k = 0; k < 5 && found == 0; k++) {
                                u8 location = DUEL_FIELD->select.field[i][k];
                                if (location != LOCATION_NONE && LOCATION_U8_CARD(location).face_up &&
                                    CardHasAttribute(location, ATTR_WIND))
                                    found++;
                            }
                        if (found > 0) {
                            DUEL_FIELD->select.phase_substep = 3;
                            return 0;
                        }
                    }
                    break;
            }
            DUEL_FIELD->select.phase_substep++;
            return 0;
        case 1:
            for (i = 0; i < 2; i++)
                for (k = 0; k < 5; k++) {
                    s32 location = DUEL_FIELD->select.field[player][i]; /* sic: not [i][k] */
                    if (location != LOCATION_NONE && TestCardFlag(i, k, CARD_FLAG_CAN_ATTACK) &&
                        !CanMonsterAttack(location))
                        QueueActionParam(PLAYER_ACTION(player, ACTION_FORBID_ATTACK), location);
                }
            DUEL_FIELD->select.phase_substep++;
            return 0;
        case 3:
            if (player) PromptState.answer = 1;
            else AskYesOrNoQuestion(str_this_card_destroyed_your_opponents_mons);
            DUEL_FIELD->select.phase_substep++;
            return 0;
        case 4:
            if (PromptState.answer) {
                QueueShowSummonFromHand(player, BattleState.attacker);
                QueueActionParams(PLAYER_ACTION(player, ACTION_SET_CARD_FLAG), BattleState.attacker,
                                  CARD_FLAG_CAN_ATTACK);
                QueueActionParams(PLAYER_ACTION(player, ACTION_CLEAR_CARD_FLAG), BattleState.attacker,
                                  CARD_FLAG_CANNOT_ATTACK);
                QueueActionParams(PLAYER_ACTION(player, ACTION_CLEAR_CARD_FLAG), BattleState.attacker,
                                  CARD_FLAG_ONCE_PER_TURN_EFFECT_2);
                BattleState.target_battle_effect = 0;
                BattleState.target = LOCATION_NONE;
                for (i = 0; i < 5; i++) BattleState.monsters[i] = DUEL_FIELD->select.field[1 - player][i];
                DUEL_FIELD->select.phase_step = BATTLE_PHASE_DECLARE_ATTACK;
                DUEL_FIELD->select.phase_substep = 0;
                BattleState.attack_again = 1;
                if (player) {
                    struct AttackPlan plan;
                    SaveDuelistsForAi();
                    FindBestAttack(&plan, plan.attacker);
                    RestoreDuelistsForAi();
                    BattleState.target = plan.target;
                    BattleState.direct_attack = plan.direct;
                }
            } else {
                QueueActionParams(PLAYER_ACTION(player, ACTION_CLEAR_CARD_FLAG), BattleState.attacker,
                                  CARD_FLAG_CAN_ATTACK);
                QueueActionParams(PLAYER_ACTION(player, ACTION_SET_CARD_FLAG), BattleState.attacker,
                                  CARD_FLAG_CANNOT_ATTACK);
                DUEL_FIELD->select.phase_substep = 1;
            }
            return 0;
        default:
            DUEL_FIELD->select.phase_step = BATTLE_PHASE_CHOOSE_ATTACKER;
            DUEL_FIELD->select.phase_substep = 0;
            return 0;
    }
}
