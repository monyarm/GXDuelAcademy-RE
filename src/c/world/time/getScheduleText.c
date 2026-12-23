#include "global.h"
#include "strings/text_pool.h"
#include "structs/SaveData.h"

/* the text of an entry of the schedule, by its kind; NULL for another kind */
const char *GetScheduleText(u32 record) {
    const char *text;

    switch (SaveData.days[record].kind) {
        case 0:
            text = str_schedule_none;
            break;
        case 1:
            text = str_schedule_exclamation_mark;
            break;
        case 2:
            text = str_schedule_question_mark;
            break;
        case 3:
            text = str_schedule_duel;
            break;
        case 4:
            text = str_schedule_shop;
            break;
        case 5:
            text = str_schedule_lesson;
            break;
        case 6:
            text = str_schedule_exam;
            break;
        case 7:
            text = str_schedule_allowance;
            break;
        case 8:
            text = str_schedule_new_pack;
            break;
        case 9:
            text = str_schedule_card_limits_changed;
            break;
        default:
            text = NULL;
    }
    return text;
}
