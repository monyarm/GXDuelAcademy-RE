#include "global.h"
#include "game/link_duel.h"
#include "duels.h"
#include "game/duel.h"
#include "structs/ActionQueue.h"
#include "structs/DuelField.h"
#include "structs/LinkMatch.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"
#include "structs/DuelProgress.h"

s32 FadeInDuelDisplay(void);
u16 FadeOutDuelDisplay(void);
s32 HandleWinCondition(void);
void QueueAction(enum Action action);
void QueueActionParam(Action16 action, u16 param);
void QueueDuelCommandOneArg(u16 command, u16 value);
void StopSong(void);
void UpdateHeadChecksum(void);

static inline u32 GetDuelKind(void) {
    return SysState.duel_kind;
}

s32 FinishDuel(void) {
    u8 result;

    switch (DUEL_FIELD->select.phase_state) {
        case 0:
            if (DuelProgress.demo ||
                (GetDuelKind() == DUEL_KIND_CHARACTER && SysState.duel == SCRIPTED_DUEL)) {
                DuelProgress.phase_step = DUEL_STEP_END_DEMO;
                return 0;
            }
            if (!FadeInDuelDisplay()) return 0;
            HandleWinCondition();
            DUEL_FIELD->select.phase_state++;
            return 0;
        case 1:
            DUEL_FIELD->select.unused_20_2 = 0;
            switch (SysState.win_reason) {
                case WIN_REASON_EXODIA:
                    QueueAction(ACTION_SHOW_EXODIA);
                    break;
                case WIN_REASON_TIME_UP:
                    QueueAction(ACTION_SHOW_TIME_UP);
                    break;
                case 0:
                case WIN_REASON_LIFE_POINTS:
                case WIN_REASON_NO_CARD_TO_DRAW:
                case WIN_REASON_DESTINY_BOARD:
                case WIN_REASON_FINAL_COUNTDOWN:
                    break;
            }
            if (SysState.duel_kind == DUEL_KIND_POOL) {
                switch (DUEL_FIELD->select.duel_result) {
                    case DUEL_LOST:
                    case DUEL_DRAWN:
                        DUEL_FIELD->select.duel_result = DUEL_TIMED_LOST;
                        break;
                    case DUEL_WON:
                        DUEL_FIELD->select.duel_result = DUEL_TIMED_WON;
                        SaveData.timed_duels[SysState.duel].won = 1;
                        UpdateHeadChecksum();
                        break;
                }
            }
            QueueActionParam(ACTION_END_DUEL, DUEL_FIELD->select.duel_result);
            if (LinkMatch.match_length == 3) QueueAction(ACTION_SHOW_MATCH_RESULT);
            DUEL_FIELD->select.phase_state++;
            return 0;
        case 2:
            if (ActionQueue.count) return 0;
            if (SysState.duel_linked) {
                QueueDuelCommandOneArg(DUEL_COMMAND_DUEL_RESULT, DUEL_FIELD->select.duel_result);
                DUEL_FIELD->select.phase_frames = 0;
                DUEL_FIELD->select.phase_state++;
                return 0;
            }
            DUEL_FIELD->select.phase_state = 10;
            return 0;
        case 3:
            DUEL_FIELD->select.phase_frames++;
            if (DUEL_FIELD->select.phase_frames >= 30u) {
                DUEL_FIELD->select.phase_state = 10;
                DUEL_FIELD->select.phase_frames = 0;
            }
            return 0;
        case 10:
            SysState.duel_result = result = DUEL_FIELD->select.duel_result;
            if (LinkMatch.duel_count <= 2u) LinkMatch.results[LinkMatch.duel_count] = result;
            LinkMatch.duel_count++;
            StopSong();
            DUEL_FIELD->select.phase_state++;
            return 0;
        case 12: {
            s32 state = DUEL_FIELD->select.phase_state;
            DUEL_FIELD->select.phase_state = (u16)(state - 1);
        }
            return 0;
        default:
            return FadeOutDuelDisplay();
    }
}
