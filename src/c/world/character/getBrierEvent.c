#include "global.h"
#include "event_ids.h"
#include "rooms.h"
#include "characters.h"
#include "flags.h"
#include "structs/SaveData.h"

s32 GetDuelStatByType(u32 character, u32 kind);
u16 GetFlag(u32);
s32 Mod(s32, s32);
s32 Random(void);

u32 GetBrierEvent(s32 room) {
    u32 event = 0;

    if (!SaveData.characters[CHARACTER_BRIER].met) event = EVENT_MEET_BRIER;
    if (event == 0) {
        if (GetDuelStatByType(CHARACTER_BRIER, DUEL_STAT_WINS) > 4 &&
            GetDuelStatByType(CHARACTER_BEAUREGARD, DUEL_STAT_WINS) > 4 &&
            room == ROOM_DUEL_ACADEMY_DUEL_ARENA && SaveData.period == 2 &&
            !GetFlag(FLAG_COWARD_BROTHERS_GOT_SERIOUS)) {
            if (!GetFlag(FLAG_COWARD_BROTHERS_GOT_SERIOUS)) event = EVENT_COWARD_BROTHERS;
            else if (Mod(Random() & 65535, 3) == 0) event = EVENT_COWARD_BROTHERS;
        }
        if (event == 0) {
            if (SaveData.player.rank <= 2u) event = EVENT_BRIER_DUEL_TOP;
            else if (SaveData.player.rank <= 10u) event = EVENT_BRIER_DUEL_MIDDLE;
        }
    }
    return event;
}
