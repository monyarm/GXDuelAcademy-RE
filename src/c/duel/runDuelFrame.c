#include "global.h"
#include "game/link_duel.h"
#include "structs/Duelist.h"
#include "structs/EndingScreen.h"
#include "strings/system_string.h"
#include "game/duel.h"
#include "game/steps.h"
#include "structs/ActionQueue.h"
#include "structs/DuelEngine.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"
#include "structs/DuelProgress.h"

extern const StepFunc duel_phase_steps[];

s32 QueueDuelCommandNoArgs(u16 command);
void RunDuelTimer(void);
s32 RunActionQueue(void);
s32 RunReceivedAction(void);
u16 RefreshCardStatsWhenDue(void);
u16 RunMessageOverDuel(void);
u16 IsDuelTimed(void);
u16 HandleWinCondition(void);
s32 ProcessTargetSelectRequest(void);
s32 RunMonsterRecord(void);
s32 RunPendingEffects(void);
s32 IsPracticalExamPassed(void);
void ExamDialogueShow(const char *text);

/* 1 when the duel is over */
s32 RunDuelFrame(void) {
    if (duel_phase_steps[DuelProgress.phase_step] != NULL) {
        SysState.vblank_timer_on = 0;
        if (SysState.duel_linked && DuelEngine.received_action_pending && DuelEngine.action_step == 1 &&
            ActionQueue.running < 0) {
            DuelEngine.action_frames++;
            if (!(DuelEngine.action_frames & 1)) QueueDuelCommandNoArgs(DUEL_COMMAND_ACTION_RUNNING);
        }
        if (DuelState.screen_running) return 0;
        if (DuelState.overlay) {
            SysState.vblank_timer_on = 1;
            RunDuelTimer();
            return 0;
        }
        if (RunActionQueue()) return 0;
        if (SysState.duel_linked && DuelEngine.received_action_pending && RunReceivedAction()) return 0;
        if (!RefreshCardStatsWhenDue()) return 0;
        SysState.vblank_timer_on = 1;
        RunDuelTimer();
        if (RunMessageOverDuel()) return 0;
        if (IsDuelTimed() && DuelProgress.phase_step >= (u32)DUEL_STEP_BEGIN_TURN &&
            DuelProgress.phase_step <= (u32)DUEL_STEP_OPPONENT_TURN &&
            (Duelist[0].timer == 0 || Duelist[1].timer == 0) && HandleWinCondition()) {
            END_DUEL();
            return 0;
        }
        if (ProcessTargetSelectRequest()) return 0;
        if (RunMonsterRecord()) return 0;
        if (RunPendingEffects()) return 0;
        if (DuelProgress.phase_step >= 2 && DuelProgress.phase_step <= 8 && HandleWinCondition()) {
            END_DUEL();
            return 0;
        }
        switch (DuelProgress.phase_step) {
            case 3 ... 6:
                if (SysState.duel_linked && DUEL_FIELD->select.link_phase_paused) return 0;
        }
        if (SysState.duel_kind == DUEL_KIND_EXAM && IsPracticalExamPassed() && Duelist[1].life_points != 0) {
            Duelist[1].life_points = 0;
            ExamDialogueShow(str_okay_nits_so_enough_for_the_examination);
            return 0;
        }
        if (duel_phase_steps[DuelProgress.phase_step]()) {
            DuelProgress.phase_step++;
            DUEL_FIELD->select.phase_state = 0;
            DUEL_FIELD->select.phase_frames = 0;
        }
        return 0;
    }
    return 1;
}
