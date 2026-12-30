#include "global.h"
#include "duels.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/AiState.h"
#include "structs/DuelField.h"
#include "structs/LinkMatch.h"
#include "structs/SysState.h"
#include "structs/DuelProgress.h"

void QueueAction(enum Action action);
void QueueActionParams(enum Action action, u16 a, u16 b);
void QueueActionParams3(enum Action action, u16 a, u16 b, u16 c);
void ExamDialogueShow(const char *text);
s32 GetTimedDuelActionCount(u32 duel);
void QueueTimedDuelAction(s32 duel, s32 i);

static inline u32 GetDuelKind(void) {
    return SysState.duel_kind;
}

s32 RunDuelOpening(void) {
    s32 i;

    switch (DUEL_FIELD->select.phase_state) {
        case 0:
            QueueActionParams3(ACTION_SET_LIFE_POINTS, DuelProgress.shown_life_points[0],
                               HIGH_HALF(DuelProgress.shown_life_points[0]),
                               DuelProgress.shown_life_points[1]);
            QueueActionParam(ACTION_FADE_IN, 0);
            if (LinkMatch.match_length == 3) QueueActionParam(ACTION_SHOW_DUEL_NUMBER, LinkMatch.duel_count);
            DUEL_FIELD->select.phase_state++;
            break;
        case 1:
            switch (SysState.duel_kind) {
                case DUEL_KIND_CHARACTER:
                    if (SysState.duel == SCRIPTED_DUEL) {
                        DUEL_FIELD->select.phase_state = 0;
                        DUEL_FIELD->select.phase_frames = 0;
                        DuelProgress.phase_step = DUEL_STEP_START_DEMO;
                        return 0;
                    }
                    break;
                case DUEL_KIND_POOL:
                    DUEL_FIELD->select.phase_state = 5;
                    DUEL_FIELD->select.phase_frames = 0;
                    return 0;
                case DUEL_KIND_DEMO:
                    DUEL_FIELD->select.phase_state = 10;
                    DUEL_FIELD->select.phase_frames = 0;
                    return 0;
            }
            DUEL_FIELD->select.phase_state++;
            return 0;
        case 2:
            QueueAction(PLAYER_ACTION(DUEL_FIELD->select.turn_player, ACTION_SHUFFLE_DECK));
            QueueAction(PLAYER_ACTION(!DUEL_FIELD->select.turn_player, ACTION_SHUFFLE_DECK));
            DUEL_FIELD->select.phase_state++;
            return 0;
        case 3:
            QueueActionParams(PLAYER_ACTION(DUEL_FIELD->select.turn_player, ACTION_DRAW), 0, 5);
            QueueActionParams(PLAYER_ACTION(!DUEL_FIELD->select.turn_player, ACTION_DRAW), 0, 5);
            DUEL_FIELD->select.phase_state++;
            return 0;
        case 5:
            if (DUEL_FIELD->select.phase_frames < GetTimedDuelActionCount(SysState.duel)) {
                QueueTimedDuelAction(SysState.duel, DUEL_FIELD->select.phase_frames++);
                return 0;
            }
            DUEL_FIELD->select.turn = 1;
            DUEL_FIELD->select.phase_state = 3;
            DUEL_FIELD->select.phase_frames = 0;
            for (i = 0; i < 2; i++) {
                if (DUEL_FIELD->select.field[i][10] != LOCATION_NONE &&
                    LOCATION_CARD(DUEL_FIELD->select.field[i][10]).face_up)
                    QueueActionParam(ACTION_CHANGE_FIELD, DUEL_FIELD->select.field[i][10]);
            }
            QueueAction(ACTION_START_DUEL);
            return 1;
        default:
            if (GetDuelKind() == DUEL_KIND_EXAM) ExamDialogueShow(str_begin_the_practical_exam);
            QueueAction(ACTION_START_DUEL);
            if (DuelProgress.demo) {
                DUEL_FIELD->select.phase_state = 0;
                DUEL_FIELD->select.phase_frames = 0;
                DuelProgress.phase_step = DUEL_STEP_START_DEMO;
                return 0;
            }
            if (!DUEL_FIELD->select.turn_player) return 1;
            AiState.phase = 0;
            AiState.step = 0;
            DuelProgress.phase_step = DUEL_STEP_OPPONENT_TURN;
            return 0;
    }
    return 0;
}
