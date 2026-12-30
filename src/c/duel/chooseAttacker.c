#include "global.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/card_commands.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/AttackPlan.h"
#include "structs/BattleState.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/DuelProgress.h"
#include "structs/Duelist.h"
#include "structs/PromptState.h"
#include "structs/SysState.h"

void RunCardCommand(void);
u16 RunFieldCommands(u32 timing, struct CardEffectArgs *trigger);
void AskMultiple(const char *question, const char *a, const char *b, const char *c);
void AskYesOrNoQuestion(const char *text);
void SaveDuelistsForAi(void);
void RestoreDuelistsForAi(void);
u16 ChooseAttack(struct AttackPlan *best);
s32 CanMonsterAttack(u32 location);
u16 TestCardFlagAt(u32 location, enum CardFlag flag);
const char *GetCardName(u32 location);
void ReplaceStringInTemplate2(char *dst, const char *template, const char *text);
void OnAttackNegated(u32 location);
void SurrenderDuel(void);

#define SUBSTEP DUEL_FIELD->select.phase_substep
#define END_BATTLE_PHASE(skips_main_phase_2)                \
    DUEL_FIELD->select.phase_step = BATTLE_PHASE_END_EVENT; \
    SUBSTEP = 0;                                            \
    DUEL_FIELD->select.skip_main_phase_2 = skips_main_phase_2
#define TAKE_PLAN(plan)                   \
    BattleState.attacker = plan.attacker; \
    BattleState.target = plan.target;     \
    BattleState.direct_attack = plan.direct

/* step 1 of the Battle Phase: the attacker and, for the AI, its target; 1 when they are known. Substep 10 is the
   question whether to end the phase, 20 the one after RewindBattleIfInvalid, 30 nothing sets */
s32 ChooseAttacker(s32 player) {
    struct AttackPlan plan;
    char text[256];
    struct AttackPlan new_plan;

    switch (SUBSTEP) {
        case 0:
            BattleState.attack_again = 0;
            BattleState.direct_attack = 0;
            BattleState.target_battle_effect = 0;
            BattleState.attacker_atk_zeroed = 0;
            SUBSTEP++;
            return 0;
        case 1:
            if (player == 0) {
                if (DUEL_FIELD->select.command_running) {
                    RunCardCommand();
                    return 0;
                }
                switch (RunFieldCommands(TIMING_UNK_0 | TIMING_FREE, NULL)) {
                    case 2:
                        DUEL_FIELD->select.command_running = 1;
                        DUEL_FIELD->select.command_step = 0;
                        DUEL_FIELD->select.summon_cost_step = 0;
                        DUEL_FIELD->select.summon_cost_paid = 0;
                        return 0;
                    case 1:
                        if (!DuelProgress.demo) {
                            const char *end = str_end_turn;

                            if (SysState.duel_kind == DUEL_KIND_POOL) end = str_surrender_2;
                            if (Duelist[player].end_battle_phase) {
                                AskMultiple(str_will_you_end_the_battle_phase,
                                            str_temporarily_end_battle_phase, end, str_continue_battle_phase);
                            } else {
                                AskMultiple(str_will_you_end_the_battle_phase, str_go_to_main_phase_2, end,
                                            str_continue_battle_phase);
                            }
                            SUBSTEP = 10;
                        }
                        return 0;
                }
                return 0;
            } else {
                u16 attacks;

                SaveDuelistsForAi();
                attacks = ChooseAttack(&plan);
                RestoreDuelistsForAi();
                if (BattleState.attacker != LOCATION_NONE &&
                    CountCardInZones(CARD_THE_DARK_DOOR, LOCATION_NONE, PLAYER_MASK_BOTH,
                                     ZONE_MASK_SPELL_TRAP,
                                     STATE_FACE_UP | STATE_ATTACK | STATE_DEFENSE | STATE_IN_EFFECT, 1)) {
                    attacks = 0;
                }
                if (attacks) {
                    TAKE_PLAN(plan);
                    SUBSTEP++;
                    return 0;
                }
                DUEL_FIELD->select.phase_step = BATTLE_PHASE_END_EVENT;
                SUBSTEP = 0;
                return 0;
            }
        case 10:
            switch (PromptState.answer) {
                case 0:
                    END_BATTLE_PHASE(0);
                    return 0;
                case 1:
                    if (SysState.duel_kind == DUEL_KIND_POOL) {
                        SurrenderDuel();
                        END_BATTLE_PHASE(0);
                        return 0;
                    }
                    END_BATTLE_PHASE(1);
                    return 0;
                case 2:
                    SUBSTEP = 1;
                    return 0;
            }
            return 0;
        case 20:
            if ((LOCATION_CARD(BattleState.attacker).zone & 0x7F) != ZONE_MONSTER) {
                SUBSTEP = 0;
                return 0;
            }
            if (!CanMonsterAttack(BattleState.attacker)) {
                SUBSTEP = 0;
                return 0;
            }
            if (!TestCardFlagAt(BattleState.attacker, CARD_FLAG_ATTACK_DECLARED)) {
                SUBSTEP = 0;
                return 0;
            }
            if (player == 0) {
                ReplaceStringInTemplate2(text, str_the_battle_has_been_rewound_will_you_con,
                                         GetCardName(BattleState.attacker));
                AskYesOrNoQuestion(text);
            } else {
                SaveDuelistsForAi();
                PromptState.answer = ChooseAttack(&new_plan);
                RestoreDuelistsForAi();
                if (PromptState.answer) {
                    if (BattleState.attacker != new_plan.attacker) {
                        PromptState.answer = 0;
                    } else {
                        TAKE_PLAN(new_plan);
                    }
                }
            }
            SUBSTEP++;
            return 0;
        case 21:
            if (!PromptState.answer) {
                OnAttackNegated(BattleState.attacker);
                SUBSTEP = 0;
                return 0;
            }
            BattleState.direct_attack = 0;
            BattleState.target_battle_effect = 0;
            break;
        case 30:
            if ((LOCATION_CARD(BattleState.attacker).zone & 0x7F) != ZONE_MONSTER) {
                SUBSTEP = 0;
                return 0;
            }
            if (!CanMonsterAttack(BattleState.attacker)) {
                SUBSTEP = 0;
                return 0;
            }
            if (!TestCardFlagAt(BattleState.attacker, CARD_FLAG_ATTACK_DECLARED)) {
                SUBSTEP = 0;
                return 0;
            }
            QueueActionParam(PLAYER_ACTION(player, ACTION_FORBID_ATTACK), BattleState.attacker);
            QueueActionParams(PLAYER_ACTION(player, ACTION_SET_CARD_FLAG), BattleState.attacker,
                              CARD_FLAG_POSITION_FIXED);
            SUBSTEP = 0;
            return 0;
    }
    QueueActionParam(PLAYER_ACTION(player, ACTION_REFRESH_SELECTED_CARD), BattleState.attacker);
    BattleState.unused_1_2 = 0;
    BattleState.unused_0_4 = 0;
    return 1;
}
