#include "global.h"
#include "game/event.h"
#include "game/save.h"
#include "structs/RoomState.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

u32 StartDuel(u32 kind, u32 duel);
void ClearScreenFade(void);
s32 FadeOut(s32 speed);
s32 FadeIn(s32 speed);
void RoomCleanupForMenu(u32);
s32 RoomMenuTransitionUpdate(u32, u32);
void FadeScreenToBlack(void);
void UpdateHeadChecksum(void);

/* args: the duel, the events to go on with if it is won and if not */
s32 EventTimedDuelMatch(const u16 *args) {
    s32 done = 0;
    u32 duel = args[0];
    u32 event;
    s32 i;

    switch (SysState.duel_result) {
        case DUEL_TIMED_WON:
            event = args[1];
            break;
        case DUEL_TIMED_LOST:
            event = args[2];
            break;
        default:
            event = 0;
            break;
    }
    if (!RoomState.command_started) {
        for (i = 0; i < 8; i++) RoomState.counters[i] = 0;
        RoomState.wait_frames = 0;
        if (!StartDuel(DUEL_KIND_POOL, duel)) return 1;
        SysState.duel_opponent = 0;
        SaveData.timed_duels[duel].open = 1;
        ClearScreenFade();
        RoomState.step = 0;
        RoomState.command_started = 1;
    }
    switch (RoomState.step) {
        case 0:
            if (FadeOut(SAVE_ANIMATION_SPEED + 1) == 1) {
                RoomCleanupForMenu(0);
                RoomState.step++;
            }
            break;
        case 1:
            if (SysState.run_duel) {
                RoomState.wait_frames = 0;
                if (SysState.run_duel()) {
                    u32 result = SysState.duel_result;

                    if (result == DUEL_TIMED_WON) SaveData.timed_duels[duel].won = 1;
                    SaveData.timed_duels[duel].played = 1;
                    SaveData.timed_duels[duel].open = 1;
                    RoomState.step++;
                }
            } else RoomState.step++;
            break;
        case 2:
            if (RoomMenuTransitionUpdate(event, 1) == 1) {
                FadeScreenToBlack();
                RoomState.step++;
            }
            break;
        case 3:
            if (FadeIn(SAVE_ANIMATION_SPEED + 1) == 1) {
                done = 0;
                RoomState.step++;
            }
            break;
        case 4:
            if (event) {
                RoomState.script = GetEventScript(event);
                RoomState.script_jumped = 1;
            }
            UpdateHeadChecksum();
            done = 1;
            break;
    }
    return done;
}
