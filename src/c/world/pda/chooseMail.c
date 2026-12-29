#include "global.h"
#include "mail_rules.h"
#include "event_ids.h"
#include "structs/Date.h"
#include "characters.h"
#include "counters.h"
#include "flags.h"
#include "game/calendar.h"
#include "game/plan.h"
#include "rooms.h"
#include "schedule.h"
#include "structs/PdaMail.h"
#include "structs/SaveData.h"

u16 GetFlag(Flag16 flag);
void SetFlag(Flag16 flag);
s32 GetDuelStatByType(u32 character, enum DuelStat stat);
void UpdateHeadChecksum(void);

/* the mail, and who tells its event where (MAIL_RULES, from pda_mails.json) */
#define TELL(mail_, character_, room_) \
    out->mail = mail_;                 \
    out->character = character_;       \
    out->room = room_

/* the mail that arrives now, if any: returns the event it tells about, or 1 for a hint without one, or 0 */
u32 ChooseMail(struct NewMail *out) {
    enum Event event = 0;
    u32 rank = SaveData.player.rank;
    enum Dorm dorm = SaveData.player.dorm;

    if (SaveData.characters[CHARACTER_ZANE].mail_unlocked && dorm == DORM_OBELISK &&
        GetDuelStatByType(CHARACTER_ZANE, DUEL_STAT_WINS) > 0 &&
        SaveData.room == ROOM_DUEL_ACADEMY_DUEL_ACADEMY && !GetFlag(FLAG_BEAT_ZANE) &&
        !GetFlag(FLAG_CROWLER_DOUBT_PLANNED) && !FindSaveDay(SaveData.today, SaveData.period)) {
        struct SaveDay plan;

        event = EVENT_CROWLERS_DOUBT;
        TELL(2, CHARACTER_ZANE, ROOM_DUEL_ACADEMY_DUEL_ARENA);
        SetFlag(FLAG_CROWLER_DOUBT_PLANNED);
        plan.day = TODAY;
        plan.period = SaveData.period;
        SET_EVENT(plan, CHARACTER_ZANE, ROOM_DUEL_ACADEMY_DUEL_ARENA, EVENT_CROWLERS_DOUBT);
        AddSaveDay(&plan);
    }
    MAIL_RULES
    UpdateHeadChecksum();
    return event;
}
