#include "global.h"
#include "game/event.h"
#include "structs/RoomState.h"
#include "structs/SaveData.h"

void ClearScreenFade(void);
u32 GetHighestOpenTimedDuelTier(void);
u32 GetTimedDuelTier(u32 duel);
s32 GetTimedDuelTimeLimit(u32 duel);
s32 Random(void);
void OpenTimedDuelNotice(u32 number, u32 time_limit, u32 tier);
s32 RunTimedDuelNotice(void);
void ResetRoomWindows(void);
void UpdateHeadChecksum(void);

#define TIMED_DUELS 100

/* adds the timed duels i with this property to the list */
#define LIST_TIMED_DUELS(condition)            \
    do {                                       \
        for (i = 0; i < TIMED_DUELS; i++) {    \
            if (condition) duels[count++] = i; \
        }                                      \
    } while (0)

/* a random timed duel: of the highest open tier with one never played, else with one not won, else any open one */
s32 EventDeckPoolScreen(void) {
    s32 done = 0;
    u16 args[8];
    u8 duels[TIMED_DUELS];
    u32 i;
    u32 count;

    if (!RoomState.work_cleared) {
        CLEAR_COMMAND_WORK();
    }
    switch (CommandWork.step) {
        case 0:
            ClearScreenFade();
            CommandWork.step++;
            break;
        case 1: {
            u32 highest = GetHighestOpenTimedDuelTier();
            u32 tier = highest;

        next_tier:
            count = 0;
            LIST_TIMED_DUELS(GetTimedDuelTier(i) == tier && !SaveData.timed_duels[i].played);
            if (count != 0) goto listed;
            LIST_TIMED_DUELS(GetTimedDuelTier(i) == tier && !SaveData.timed_duels[i].won);
            if (count != 0) goto listed;
            if (--tier != 0) goto next_tier;
            LIST_TIMED_DUELS(GetTimedDuelTier(i) <= highest);
        listed:
            CommandWork.values[0] = duels[Mod(Random() & 0xFFFF, count)];
            CommandWork.values[1] = 0;
            CommandWork.values[2] = 0;
            CommandWork.step++;
            break;
        }
        case 2:
            if (CommandWork.values[2] == 0) {
                OpenTimedDuelNotice(CommandWork.values[0] + 1, GetTimedDuelTimeLimit(CommandWork.values[0]),
                                    GetTimedDuelTier(CommandWork.values[0]));
                CommandWork.values[2] = 1;
            }
            if (RunTimedDuelNotice() == 1) {
                ResetRoomWindows();
                CommandWork.values[2] = 0;
                CommandWork.step++;
            }
            break;
        case 3: {
            const u16 *script = RoomState.script;

            args[0] = CommandWork.values[0];
            args[1] = 0;
            args[2] = 0;
            if (RunSubCommand(COMMAND_TIMED_DUEL, args) == 1) CommandWork.step++;
            RoomState.script = script;
            RoomState.script_jumped = 0;
            break;
        }
        case 4:
            CommandWork.values[1]++;
            if (CommandWork.values[1] <= 0) {
                CommandWork.values[2] = 0;
                CommandWork.step = 2;
            } else {
                CommandWork.step++;
            }
            break;
        case 5:
            UpdateHeadChecksum();
            CommandWork.step++;
            break;
        default:
            done = 1;
            break;
    }
    return done;
}
