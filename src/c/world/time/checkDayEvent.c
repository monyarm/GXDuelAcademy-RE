#include "global.h"
#include "event_ids.h"
#include "characters.h"
#include "flags.h"
#include "game/random.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

u16 GetFlag(u32 flag);
void ClearFlag(u32 flag);

s32 CheckDayEvent(u32 day) {
    s32 starts = 0;
    u32 script = SaveData.days[day].event;

    switch (script) {
        case EVENT_WRITTEN_EXAM:
            if (GetFlag(FLAG_EXAM_EXEMPT)) break;
            if ((u32)Mod(Random() & 0xFFFF, 100) > 9) break;
            SysState.event = EVENT_DOROTHY_NEEDS_HELP;
            SaveData.room = 1;
            SysState.written_exam_correct = 0;
            SysState.timed_duel_score = 0;
            break;
        case EVENT_VALENTINE_TOURNAMENT:
        case EVENT_VALENTINE_SIGNUP:
            if (SaveData.characters[CHARACTER_FONTAINE].met && GetFlag(FLAG_BEAT_OBELISK_QUEENS) &&
                SaveData.characters[CHARACTER_BLAIR].met && SaveData.characters[CHARACTER_CHAZZ].present)
                break;
            ClearFlag(FLAG_VALENTINE_PLANNED);
            starts = 1;
            break;
        case EVENT_RAISE_YOUR_RANK_RUMOR:
        case EVENT_REVERSE_VALENTINE_RUMOR:
        case EVENT_CHAZZ_SMALL_TALK:
            if (SaveData.characters[CHARACTER_CHAZZ].present) break;
            starts = 1;
            break;
    }
    return starts;
}
