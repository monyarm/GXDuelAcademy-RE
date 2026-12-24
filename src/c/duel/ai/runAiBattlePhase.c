#include "global.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/AiState.h"
#include "structs/AiWork.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/SysState.h"

u16 CanChangePosition(u32 location);
void F_08076660(void);
s32 F_08079200(u32 player, u32 location);
s32 CanActivateOutsideChain(u32 player, u32 location);
s32 F_08061E2C(u32 player);
void F_080086EC(u32);
const char *GetCardName(u32 location);
void ShowEffectActivationDialogue(u32 character, u32 a1, const char *name, u32 a3);
void TriggerCardEffectEvent(u32 player, u16 event, u32 cards);
void TriggerCardEffectEventAtLocation(u32 trigger, u32 cards);
u16 RunBattlePhaseSteps(u32 player);
void RecordFlipSummon(u32 player, u32 location);
void ChangeBattlePosition(u32 player, u32 location, u32, u32);

u16 RunAiBattlePhase(void) {
    s32 i;
    u32 location;

    switch (AiState.step) {
        case 0:
            for (i = 0; i <= 4; i++) {
                location = DUEL_FIELD->select.field[1][i];

                if (location != LOCATION_NONE && CanChangePosition(location)) {
                    s32 atk = LOCATION_U8_CARD(location).atk;

                    F_08076660();
                    if (LOCATION_U8_CARD(location).defense_position) {
                        if ((s32)(AiWork.best_attacker[0] >> 16) < atk) {
                            if (!LOCATION_U8_CARD(location).face_up) {
                                s32 flips = 1;

                                switch (card_number_to_id[LOCATION_U8_CARD(location).card]) {
                                    case CARD_MAN_EATER_BUG:
                                    case CARD_HANE_HANE:
                                    case CARD_NEEDLE_WORM:
                                    case CARD_MORPHING_JAR:
                                    case CARD_PENGUIN_SOLDIER:
                                    case CARD_BLAST_SPHERE:
                                    case CARD_CYBER_JAR:
                                    case CARD_MORPHING_JAR_2:
                                    case CARD_KISEITAI:
                                    case CARD_4_STARRED_LADYBUG_OF_DOOM:
#if !REGION_JP
                                    case CARD_GIANT_KOZAKY:
#endif
                                        flips = 0;
                                        break;
                                }
                                if (flips) {
                                    RecordFlipSummon(1, location);
                                    QueueActionParams(ACTION_SET_CARD_FLAG, (u16)location,
                                                      CARD_FLAG_SUMMONED_THIS_TURN);
                                    return 0;
                                }
                            } else {
                                ChangeBattlePosition(1, location, 0, 0);
                                QueueActionParams(ACTION_SET_CARD_FLAG, (u16)location,
                                                  CARD_FLAG_SUMMONED_THIS_TURN);
                                return 0;
                            }
                        }
                    } else if ((s32)(AiWork.best_attacker[0] >> 16) > atk) {
                        ChangeBattlePosition(1, location, 0, 0);
                        QueueActionParams(ACTION_SET_CARD_FLAG, (u16)location, CARD_FLAG_SUMMONED_THIS_TURN);
                        return 0;
                    }
                }
            }
            AiState.step++;
            return 0;
        case 1:
            for (i = 0; i <= 4; i++) {
                location = DUEL_FIELD->select.field[1][i];

                if (location != LOCATION_NONE && F_08079200(1, location)) {
                    switch (card_number_to_id[LOCATION_U8_CARD(location).card]) {
                        case CARD_BARREL_DRAGON:
                        case CARD_BLOWBACK_DRAGON:
                            if (CanActivateOutsideChain(1, location)) {
                                u32 trigger;

                                QueueActionParams(PLAYER_ACTION(1, ACTION_REFRESH_SELECTED_CARD), location,
                                                  1);
                                F_080086EC(6);
                                ShowEffectActivationDialogue(SysState.duel_opponent, 6, GetCardName(location),
                                                             0);
                                trigger = 1u << 31 | 3 << 21; /* the opponent, no event, sub-event 3 */
                                trigger |= location;
                                TriggerCardEffectEventAtLocation(trigger, 0);
                                return 0;
                            }
                            break;
                    }
                }
            }
            AiState.step++;
            return 0;
        case 2:
            DUEL_FIELD->select.phase_step = 0;
            DUEL_FIELD->select.phase_substep = 0;
            if (!F_08061E2C(1)) return 1;
            TriggerCardEffectEvent(0, MAIN_PHASE_END, 0);
            AiState.step++;
            return 0;
        default:
            return RunBattlePhaseSteps(1);
    }
}
