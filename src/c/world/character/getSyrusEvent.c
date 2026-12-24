#include "global.h"
#include "characters.h"
#include "game/character_event.h"
#include "flags.h"
#include "game/plan.h"
#include "game/random.h"
#include "gba/syscall.h"

s32 GetDuelStatByType(u32 character, u32 stat);
u16 GetFlag(u32 flag);

/* the event of talking to Syrus */
u32 GetSyrusEvent(void) {
    u32 event = 0;

    if (SaveData.player.rank <= 10 && SaveData.period == 0 &&
        GetDuelStatByType(CHARACTER_SYRUS, DUEL_STAT_DUELS) > 0 && !GetFlag(FLAG_SAW_POWER_BOND) &&
        !FindSaveDay(SaveData.week_day, 2) && !FindSaveDay(SaveData.week_day, 1) &&
        Mod(Random() & 65535, 3) == 0)
        event = 561;
    if (event == 0) {
        EVENT_BY_RANK(SaveData.player.rank, 30, 36, 42);
    }
    return event;
}
