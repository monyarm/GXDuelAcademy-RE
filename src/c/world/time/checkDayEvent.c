#include "global.h"
#include "rooms.h"
#include "event_ids.h"
#include "characters.h"
#include "flags.h"
#include "game/random.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

#define HAS_MET(name)    SaveData.characters[CHARACTER_##name].met
#define IS_PRESENT(name) SaveData.characters[CHARACTER_##name].present

u16 GetFlag(enum Flag flag);
void ClearFlag(enum Flag flag);

/* 1 if the event planned for the day does not take place: who it needs is not there. Sometimes Dorothy needs
   help instead of an exam */
s32 CheckDayEvent(u32 day) {
    s32 cancelled = 0;
    enum Event event = SaveData.days[day].event;

    switch (event) {
        case EVENT_WRITTEN_EXAM:
            if (GetFlag(FLAG_EXAM_EXEMPT)) break;
            if ((u32)RANDOM(100) >= 10) break;
            SysState.event = EVENT_DOROTHY_NEEDS_HELP;
            SaveData.room = ROOM_DUEL_ACADEMY_FRONT_OF_SCHOOL;
            SysState.written_exam_correct = 0;
            SysState.timed_duel_score = 0;
            break;
        case EVENT_VALENTINE_TOURNAMENT:
        case EVENT_VALENTINE_SIGNUP:
            if (HAS_MET(FONTAINE) && GetFlag(FLAG_BEAT_OBELISK_QUEENS) && HAS_MET(BLAIR) && IS_PRESENT(CHAZZ))
                break;
            ClearFlag(FLAG_VALENTINE_PLANNED);
            cancelled = 1;
            break;
        case EVENT_RAISE_YOUR_RANK_RUMOR:
        case EVENT_REVERSE_VALENTINE_RUMOR:
        case EVENT_CHAZZ_SMALL_TALK:
            if (IS_PRESENT(CHAZZ)) break;
            cancelled = 1;
            break;
    }
    return cancelled;
}
