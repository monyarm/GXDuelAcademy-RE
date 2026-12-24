#include "global.h"
#include "characters.h"
#include "flags.h"
#include "game/random.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

u16 GetFlag(u32 flag);
void ClearFlag(u32 flag);

/* whether the event of a day starts on its own */
s32 CheckDayEvent(u32 day) {
    s32 starts = 0;
    u32 script = SaveData.days[day].script;

    switch (script) {
        case 350:
            if (GetFlag(FLAG_EXAM_EXEMPT)) break;
            if ((u32)Mod(Random() & 0xFFFF, 100) > 9) break;
            SysState.unk_212 = 1009;
            SaveData.room = 1;
            SysState.written_exam_correct = 0;
            SysState.timed_duel_score = 0;
            break;
        case 715:
        case 1142:
            if (SaveData.characters[CHARACTER_FONTAINE].met && GetFlag(FLAG_BEAT_OBELISK_QUEENS) &&
                SaveData.characters[CHARACTER_BLAIR].met && SaveData.characters[CHARACTER_CHAZZ].present)
                break;
            ClearFlag(FLAG_VALENTINE_PLANNED);
            starts = 1;
            break;
        case 453:
        case 494:
        case 830:
            if (SaveData.characters[CHARACTER_CHAZZ].present) break;
            starts = 1;
            break;
    }
    return starts;
}
