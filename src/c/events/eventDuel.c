#include "global.h"
#include "characters.h"
#include "counters.h"
#include "duels.h"
#include "flags.h"
#include "rooms.h"
#include "game/event.h"
#include "game/save.h"
#include "structs/RoomState.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

extern const u16 duel_id_pair_index[];
extern const u16 duel_id_pairs[]; /* DuelKind << 12 | character or deck, number */

u32 StartDuel(enum DuelKind kind, u32 duel);
void SetFlag(enum Flag flag);
void AddToCounter(enum Counter counter, u32 count);
void CountDuelResult(u32 character, u32 result);
void ClearScreenFade(void);
s32 FadeOut(s32 speed);
s32 FadeIn(s32 speed);
void LeaveRoomForScreen(u32);
void ClearRoomNpcs(void);
void InitRoomLayers(void);
s32 ReturnToRoom(u32, u32);
void FadeScreenToBlack(void);

/* args: the duel, the events to go on with if it is won, lost or drawn */
s32 EventDuel(const u16 *args) {
    enum Duel duel = args[0];
    s32 done = 0;
    enum DuelKind kind = duel_id_pairs[duel_id_pair_index[duel]] >> 12;
    enum Character opponent = duel_id_pairs[duel_id_pair_index[duel]] & 0xFFF;
    u32 number, event;
    enum DuelResult result;
    s32 i;

    switch (kind) {
        case DUEL_KIND_CHARACTER:
            number = duel;
            break;
        case DUEL_KIND_POOL:
        case DUEL_KIND_DEMO:
        case DUEL_KIND_EXAM:
            number = duel_id_pairs[duel_id_pair_index[duel] + 1];
            break;
    }
    switch (SysState.duel_result) {
        case DUEL_WON:
            event = args[1];
            break;
        case DUEL_LOST:
            event = args[2];
            break;
        case DUEL_DRAWN:
            event = args[3];
            break;
        default:
            event = 0;
            break;
    }
    if (!RoomState.command_started) {
        for (i = 0; i < 8; i++) RoomState.counters[i] = 0;
        RoomState.wait_frames = 0;
        if (!StartDuel(kind, number)) return 1;
        SysState.duel_opponent = opponent;
        ClearScreenFade();
        if (SaveData.room == ROOM_HARBOR_HARBOR) SetFlag(FLAG_DUELED_AT_HARBOR);
        if (SaveData.room == ROOM_VOLCANO_NEAR_CRATER) SetFlag(FLAG_DUELED_AT_VOLCANO);
        RoomState.step = 0;
        RoomState.command_started = 1;
    }
    switch (RoomState.step) {
        case 0:
            if (FadeOut(SAVE_ANIMATION_SPEED + 1) == 1) {
                LeaveRoomForScreen(0);
                RoomState.step++;
            }
            break;
        case 1:
            if (SysState.run_duel) {
                RoomState.wait_frames = 0;
                if (SysState.run_duel()) {
                    result = SysState.duel_result;
                    if ((kind < DUEL_KIND_POOL || kind > DUEL_KIND_EXAM) && duel != SCRIPTED_DUEL &&
                        duel != CYBER_END_DUEL && duel != POWER_BOND_DUEL) {
                        CountDuelResult(opponent, result);
                        if (result == DUEL_WON) {
                            if (opponent == CHARACTER_JADEN) AddToCounter(COUNTER_WINS_AGAINST_JADEN, 1);
                            if (opponent == CHARACTER_SYRUS) AddToCounter(COUNTER_WINS_AGAINST_SYRUS, 1);
                            if (opponent == CHARACTER_CHUMLEY) AddToCounter(COUNTER_WINS_AGAINST_CHUMLEY, 1);
                            if (opponent == CHARACTER_BANNER) AddToCounter(COUNTER_WINS_AGAINST_BANNER, 1);
                        }
                        if (opponent == CHARACTER_CHAZZ && result == DUEL_WON)
                            AddToCounter(COUNTER_WINS_AGAINST_CHAZZ, 1);
                    }
                    RoomState.step++;
                }
            } else RoomState.step++;
            break;
        case 2:
            ClearRoomNpcs();
            InitRoomLayers();
            RoomState.step++;
            break;
        case 3:
            if (ReturnToRoom(event, 1) == 1) {
                FadeScreenToBlack();
                RoomState.step++;
            }
            break;
        case 4:
            if (FadeIn(SAVE_ANIMATION_SPEED + 1) == 1) {
                done = 0;
                RoomState.step++;
            }
            break;
        case 5:
            if (event) {
                RoomState.script = GetEventScript(event);
                RoomState.script_jumped = 1;
            }
            done = 1;
            break;
    }
    return done;
}
