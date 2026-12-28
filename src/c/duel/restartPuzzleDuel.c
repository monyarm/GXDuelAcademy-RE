#include "global.h"
#include "structs/Duelist.h"
#include "structs/TargetSelect.h"
#include "structs/DuelField.h"
#include "structs/SysState.h"

void ClearDuel(void);
void SetUpTimedDuel(u16 duel);
void InitDuelState(void);

/* a puzzle duel starts over: the timers go on, and it is counted */
void RestartPuzzleDuel(void) {
    s32 seconds_0 = Duelist[0].timer;
    s32 seconds_1 = Duelist[1].timer;
    s32 retries = TargetSelect.puzzle_retries;

    SysState.duel_step = 0;
    SysState.duel_substep = 1;
    DUEL_FIELD->select.phase_state = 0;
    DUEL_FIELD->select.phase_frames = 0;
    DUEL_FIELD->select.upkeep_step = 0;
    DUEL_FIELD->select.unused_28_7 = 0;
    DUEL_FIELD->select.unused_28_15 = 0;
    DUEL_FIELD->select.unused_28_23 = 0;
    ClearDuel();
    DUEL_FIELD->select.duel_music_enabled = 1;
    SetUpTimedDuel(SysState.duel);
    Duelist[0].timer = seconds_0;
    Duelist[1].timer = seconds_1;
    if (!SysState.timed_duel_selected) {
        retries++;
        if (retries > 10) retries = 10;
        TargetSelect.puzzle_retries = retries;
    }
    InitDuelState();
}
