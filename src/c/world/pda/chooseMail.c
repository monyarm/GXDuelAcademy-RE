#include "global.h"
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

u16 GetFlag(u16 flag);
void SetFlag(u16 flag);
s32 GetDuelStatByType(u32 character, u32 stat);
void UpdateHeadChecksum(void);

#define TELL(mail_, character_, room_) \
    out->mail = mail_;                 \
    out->character = character_;       \
    out->room = room_

/* the mail that arrives now, if any: returns the event it tells about, or 1 for a hint without one, or 0 */
u32 ChooseMail(struct NewMail *out) {
    u32 event = 0;
    u32 rank = SaveData.player.rank;
    u32 dorm = SaveData.player.dorm;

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
    if (event == 0 && GetFlag(FLAG_HINT_RA_UNLOCKED) == 1 && !GetFlag(FLAG_HEARD_DORM_SWITCH)) {
        if (dorm == DORM_SLIFER) {
            event = 1;
            TELL(6, CHARACTER_ALEXIS, ROOM_DUEL_ACADEMY_CLASSROOM);
        }
        SetFlag(FLAG_HEARD_DORM_SWITCH);
    }
    if (event == 0 && SaveData.today >= DateToDays(0, 11, 3) && GetFlag(FLAG_HINT_RA_UNLOCKED) == 1 &&
        !GetFlag(FLAG_HEARD_WIN_DUELS)) {
        if (SaveData.characters[CHARACTER_BASTION].met && rank > 10) {
            event = 1;
            TELL(8, CHARACTER_BASTION, ROOM_RA_YELLOW_DORM_FRONT_OF_DORM);
        }
        SetFlag(FLAG_HEARD_WIN_DUELS);
    }
    if (event == 0 && SaveData.today >= DateToDays(1, 1, 10) && GetFlag(FLAG_HINT_OBELISK_UNLOCKED) == 1 &&
        !GetFlag(FLAG_HEARD_PREPARE_FOR_TESTS)) {
        if (rank > 8) {
            event = 1;
            TELL(9, CHARACTER_BANNER, ROOM_SLIFER_RED_DORM_HEADMASTERS_ROOM);
        }
        SetFlag(FLAG_HEARD_PREPARE_FOR_TESTS);
    }
    if (event == 0 && SaveData.today >= DateToDays(1, 10, 1) &&
        !GetFlag(FLAG_HEARD_BLAIR_LOOKS_LIKE_A_GIRL)) {
        if (!SaveData.characters[CHARACTER_BLAIR_1].present &&
            !SaveData.characters[CHARACTER_BLAIR].present) {
            event = EVENT_MEET_BLAIR_1;
            TELL(10, CHARACTER_CHUMLEY, ROOM_SLIFER_RED_DORM_FRONT_OF_DORM);
        }
        SetFlag(FLAG_HEARD_BLAIR_LOOKS_LIKE_A_GIRL);
    }
    if (event == 0 && SaveData.today >= DateToDays(1, 10, 1) && !GetFlag(FLAG_HEARD_GERARD_LOOKS_OLD)) {
        if (!SaveData.characters[CHARACTER_GERARD].present) {
            event = EVENT_MEET_GERARD;
            TELL(11, CHARACTER_CHUMLEY, ROOM_DUEL_ACADEMY_FRONT_OF_SCHOOL);
        }
        SetFlag(FLAG_HEARD_GERARD_LOOKS_OLD);
    }
    if (event == 0 && rank == 13 && !GetFlag(FLAG_HEARD_FONTAINE_IS_KIND)) {
        event = EVENT_FONTAINE_IS_KIND;
        TELL(13, CHARACTER_CHUMLEY, ROOM_SLIFER_RED_DORM_CAFETERIA);
        SetFlag(FLAG_HEARD_FONTAINE_IS_KIND);
    }
    if (event == 0 && SaveData.today > 30 && !GetFlag(FLAG_SAW_POWER_BOND) &&
        !GetFlag(FLAG_HEARD_SYRUS_IN_THE_MORNING)) {
        event = EVENT_POWER_BOND;
        TELL(14, CHARACTER_JADEN, ROOM_SLIFER_RED_DORM_JADENS_ROOM);
        SetFlag(FLAG_HEARD_SYRUS_IN_THE_MORNING);
    }
    if (event == 0 && SaveData.counters[5].running && SaveData.counters[5].count == 0 &&
        !GetFlag(FLAG_HEARD_SARTYR_GETS_LONELY) && SaveData.characters[CHARACTER_BASTION].met) {
        event = EVENT_LONELY_SARTYR;
        TELL(17, CHARACTER_BASTION, ROOM_RA_YELLOW_DORM_FRONT_OF_DORM);
        SetFlag(FLAG_HEARD_SARTYR_GETS_LONELY);
    }
    if (event == 0 && SaveData.characters[CHARACTER_BRIER].met &&
        SaveData.characters[CHARACTER_BEAUREGARD].met && SaveData.characters[CHARACTER_BASTION].met &&
        !GetFlag(FLAG_COWARD_BROTHERS_GOT_SERIOUS) && !GetFlag(FLAG_HEARD_BRIER_AND_BEAUREGARD)) {
        event = EVENT_COWARD_BROTHERS;
        TELL(18, CHARACTER_BASTION, ROOM_RA_YELLOW_DORM_CAFETERIA);
        SetFlag(FLAG_HEARD_BRIER_AND_BEAUREGARD);
    }
    if (event == 0 && SaveData.characters[CHARACTER_BLAIR_1].present && SaveData.counters[8].count <= 9u &&
        !GetFlag(FLAG_SAW_HEROES_SCOLDED) && !GetFlag(FLAG_HEARD_BLAIR_AT_HARBOR)) {
        event = EVENT_HEROES_SCOLDED;
        TELL(19, CHARACTER_JADEN, ROOM_SLIFER_RED_DORM_FRONT_OF_DORM);
        SetFlag(FLAG_HEARD_BLAIR_AT_HARBOR);
    }
    if (event == 0 && SaveData.today > 29 && dorm == DORM_SLIFER && !GetFlag(FLAG_SAW_THE_REAL_HEADMASTER) &&
        !GetFlag(FLAG_HEARD_REAL_HEADMASTER)) {
        event = EVENT_REAL_HEADMASTER;
        TELL(21, CHARACTER_SYRUS, ROOM_SLIFER_RED_DORM_CAFETERIA);
        SetFlag(FLAG_HEARD_REAL_HEADMASTER);
    }
    if (event == 0 && GetFlag(FLAG_BEAT_OBELISK_QUEENS) == 1 && !GetFlag(FLAG_HEARD_SHADOW_GAMES)) {
        event = EVENT_SHADOW_DUELIST_1;
        TELL(22, CHARACTER_JADEN, ROOM_DUEL_ACADEMY_GYM);
        SetFlag(FLAG_HEARD_SHADOW_GAMES);
    }
    if (event == 0 && GetFlag(FLAG_BEAT_OBELISK_QUEENS) == 1 && !GetFlag(FLAG_HEARD_THIEF_MEET_EVERYONE)) {
        event = EVENT_GERARD_INTERVIEW;
        TELL(23, CHARACTER_SYRUS, ROOM_SLIFER_RED_DORM_JADENS_ROOM);
        SetFlag(FLAG_HEARD_THIEF_MEET_EVERYONE);
    }
    if (event == 0 && GetFlag(FLAG_SAW_HEROES_SCOLDED) == 1 && GetFlag(FLAG_BEAT_YUGIS_DECK) == 1 &&
        !GetFlag(FLAG_KNOWS_BLAIRS_SECRET) && !GetFlag(FLAG_HEARD_BLAIR_AT_BOYS_DORM)) {
        if (rank <= 5) {
            event = EVENT_BLAIRS_SECRET;
            TELL(29, CHARACTER_CHUMLEY, ROOM_DUEL_ACADEMY_TEST_ROOM);
        }
        SetFlag(FLAG_HEARD_BLAIR_AT_BOYS_DORM);
    }
    if (event == 0 && rank <= 9 && dorm <= DORM_RA && !GetFlag(FLAG_CROWLER_HIRED_SHADOW_DUELIST) &&
        !GetFlag(FLAG_HEARD_CROWLER_REVENGE) &&
        GetDuelStatByType(CHARACTER_ALEXIS, DUEL_STAT_WINS) +
                GetDuelStatByType(CHARACTER_CHAZZ, DUEL_STAT_WINS) +
                GetDuelStatByType(CHARACTER_ZANE, DUEL_STAT_WINS) +
                GetDuelStatByType(CHARACTER_JASMINE, DUEL_STAT_WINS) +
                GetDuelStatByType(CHARACTER_MINDY, DUEL_STAT_WINS) +
                GetDuelStatByType(CHARACTER_DAMON, DUEL_STAT_WINS) +
                GetDuelStatByType(CHARACTER_TORREY, DUEL_STAT_WINS) >
            2u) {
        event = EVENT_CROWLERS_REVENGE;
        TELL(31, CHARACTER_SYRUS, ROOM_DUEL_ACADEMY_FRONT_OF_SCHOOL);
        SetFlag(FLAG_HEARD_CROWLER_REVENGE);
    }
    if (event == 0 && GetFlag(FLAG_KNOWS_BLAIRS_SECRET) == 1 && !GetFlag(FLAG_BASTION_SEVENTH_DECK_DONE) &&
        !GetFlag(FLAG_HEARD_BASTION_ANTI_JADEN_DECK)) {
        event = EVENT_BASTION_SEVENTH_DECK;
        TELL(32, CHARACTER_JADEN, ROOM_SLIFER_RED_DORM_FRONT_OF_DORM);
        SetFlag(FLAG_HEARD_BASTION_ANTI_JADEN_DECK);
    }
    if (event == 0 && SaveData.today > 14 && SaveData.today <= 28 && !GetFlag(FLAG_HEARD_FESTIVAL)) {
        event = EVENT_FESTIVAL;
        TELL(33, CHARACTER_SYRUS, ROOM_DUEL_ACADEMY_CLASSROOM);
        SetFlag(FLAG_HEARD_FESTIVAL);
    }
    if (event == 0 && !GetFlag(FLAG_HEARD_FESTIVAL_NEXT_MONTH)) {
        struct Date date;

        DaysToDate(SaveData.today, &date);
        if (date.year != 0 && date.month == 10 && date.day >= 15 && date.day <= 31) {
            event = EVENT_FESTIVAL;
            out->room = ROOM_DUEL_ACADEMY_CLASSROOM;
            switch (SaveData.player.dorm) {
                case DORM_RA:
                    out->mail = 34;
                    out->character = CHARACTER_FONTAINE;
                    break;
                case DORM_SLIFER:
                    out->mail = 35;
                    out->character = CHARACTER_BANNER;
                    break;
                case DORM_OBELISK:
                    out->mail = 36;
                    out->character = CHARACTER_CROWLER;
                    break;
            }
            SetFlag(FLAG_HEARD_FESTIVAL_NEXT_MONTH);
        }
    }
    if (event == 0 && !GetFlag(FLAG_FESTIVAL_OVER) && SaveData.today > 55 &&
        GetFlag(FLAG_GERARD_INTERVIEW_DONE) == 1 && !GetFlag(FLAG_HEARD_GERARD_CHEERING)) {
        event = EVENT_FESTIVAL_GERARD_TALKS;
        TELL(39, CHARACTER_CHUMLEY, ROOM_SLIFER_RED_DORM_CAFETERIA);
        SetFlag(FLAG_HEARD_GERARD_CHEERING);
    }
    if (event == 0 &&
        (GetFlag(FLAG_WALKED_HOME_WITH_JADEN) == 1 || GetFlag(FLAG_WALKED_HOME_WITH_SYRUS) == 1 ||
         GetFlag(FLAG_WALKED_HOME_WITH_CHUMLEY) == 1 || GetFlag(FLAG_WALKED_HOME_WITH_BASTION) == 1 ||
         GetFlag(FLAG_WALKED_HOME_WITH_ALEXIS) == 1 || GetFlag(FLAG_WALKED_HOME_WITH_CHAZZ) == 1 ||
         GetFlag(FLAG_WALKED_HOME_WITH_ZANE) == 1) &&
        !GetFlag(FLAG_HEARD_GOING_HOME_TOGETHER)) {
        event = EVENT_WAY_HOME;
        TELL(40, CHARACTER_BANNER, ROOM_SLIFER_RED_DORM_HEADMASTERS_ROOM);
        SetFlag(FLAG_HEARD_GOING_HOME_TOGETHER);
    }
    if (event == 0 && WEEKDAY(SaveData.today) == SATURDAY && !GetFlag(FLAG_HEARD_NEW_YEAR)) {
        struct Date date;

        DaysToDate(SaveData.today, &date);
        if (date.month == 12 && date.day >= 8 && date.day <= 14) {
            event = EVENT_NEW_YEAR;
            TELL(44, CHARACTER_CHUMLEY, ROOM_SLIFER_RED_DORM_JADENS_ROOM);
            SetFlag(FLAG_HEARD_NEW_YEAR);
        }
    }
    if (event == 0 && WEEKDAY(SaveData.today) == SATURDAY && !GetFlag(FLAG_HEARD_GIFTS_FOR_THE_GIRLS)) {
        struct Date date;

        DaysToDate(SaveData.today, &date);
        if (date.month == 2 && date.day >= 25 && date.day <= 31) {
            event = EVENT_REVERSE_VALENTINE;
            TELL(49, CHARACTER_SYRUS, ROOM_DUEL_ACADEMY_SHOP);
            SetFlag(FLAG_HEARD_GIFTS_FOR_THE_GIRLS);
        }
    }
    UpdateHeadChecksum();
    return event;
}
