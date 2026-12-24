#include "global.h"
#include "structs/SaveData.h"
void SortSaveDays(void); /* sorts the days */
void UpdateHeadChecksum(void);

/* the last record that lies after the current day and period; 0 if there is none */
u32 F_080E65F0(void) {
    struct SaveData *save = &SaveData;
    u32 i, found;

    if (save->unk_5B04 & 0x8000) {
        SortSaveDays();
        UpdateHeadChecksum();
    }
    found = 0;
    for (i = save->unk_5B04 & 0x7FFF; i != 0; i--) {
        if (save->days[i].day > 63 && save->days[i].period != 3 &&
            (save->days[i].day != 64 || save->days[i].period > save->period)) {
            found = i;
            break;
        }
    }
    return found;
}
