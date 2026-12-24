#include "global.h"
#include "rooms.h"
#include "characters.h"
#include "flags.h"
#include "structs/SaveData.h"

s32 GetDuelStatByType(u32 character, u32 kind);
u16 GetFlag(u32);
s32 Mod(s32, s32);
s32 Random(void);

/* the event of talking to Brier, 0 for none */
u32 GetBrierEvent(s32 room) {
    u32 event = 0;

    if (!SaveData.characters[CHARACTER_BRIER].met) event = 313;
    if (event == 0) {
        if (GetDuelStatByType(CHARACTER_BRIER, DUEL_STAT_WINS) > 4 &&
            GetDuelStatByType(CHARACTER_BEAUREGARD, DUEL_STAT_WINS) > 4 &&
            room == ROOM_DUEL_ACADEMY_DUEL_ARENA && SaveData.period == 2 &&
            !GetFlag(FLAG_COWARD_BROTHERS_GOT_SERIOUS)) {
            if (!GetFlag(FLAG_COWARD_BROTHERS_GOT_SERIOUS)) event = 589;
            else if (Mod(Random() & 65535, 3) == 0) event = 589;
        }
        if (event == 0) {
            if (SaveData.player.rank <= 2u) event = 400;
            else if (SaveData.player.rank <= 10u) event = 240;
        }
    }
    return event;
}
