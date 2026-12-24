#include "global.h"
#include "flags.h"
#include "game/random.h"
#include "gba/syscall.h"
#include "structs/SaveData.h"
s32 GetDuelStatByType(u32 character, u32 stat);
u16 GetFlag(u32 flag);
s32 FindSaveDay(u32 day, u32);

/* the text a character says by the player's rank; a third of the time on some free mornings another one */
u32 F_080CB238(void) {
    u32 text = 0;

    if (SaveData.rank <= 10 && SaveData.period == 0 && GetDuelStatByType(2, 6) > 0 &&
        !GetFlag(FLAG_SAW_POWER_BOND) && !FindSaveDay(SaveData.week_day, 2) &&
        !FindSaveDay(SaveData.week_day, 1) && Mod(Random() & 0xFFFF, 3) == 0)
        text = 561;
    if (text == 0) {
        if (SaveData.rank <= 2) text = 30;
        else if (SaveData.rank <= 10) text = 36;
        else text = 42;
    }
    return text;
}
