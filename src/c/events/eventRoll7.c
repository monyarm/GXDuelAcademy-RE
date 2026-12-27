#include "global.h"
#include "counters.h"
#include "structs/TextState.h"
#include "game/event.h"
#include "game/random.h"
#include "structs/SaveData.h"

u32 AddToCounter(u32 id, s32 count);
void UpdateHeadChecksum(void);

/* 0: draws a number 0..6 (the first seven times in order) and saves it; 1: gives the saved one */
s32 EventRoll7(const u16 *args) {
    u32 number;

    switch (*args) {
        case 0:
            number = SaveData.counters[COUNTER_EXAM_TOPICS_SEEN].count;
            if (number <= 6) {
                EventWork.result = number;
                AddToCounter(1, 1);
            } else number = RANDOM(7);
            EventWork.result = number;
            SaveData.roll7_result = number;
            UpdateHeadChecksum();
            break;
        case 1:
            EventWork.result = SaveData.roll7_result;
            break;
    }
    return 1;
}
