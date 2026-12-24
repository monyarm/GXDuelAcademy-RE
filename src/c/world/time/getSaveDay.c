#include "global.h"
#include "structs/SaveData.h"

void GetSaveDay(u32 day, struct SaveDay *out) {
    u32 first = 1;

    if (day < first) day = first;
    if (day > 383) day = 383;
    *out = SaveData.days[day];
}
