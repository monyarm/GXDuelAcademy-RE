#include "global.h"
#include "structs/CardListParams.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"

extern u16 CardListParams_[] asm("CardListParams");

void DrawEntryNumbers(void);
void DrawChosenMarks(void);

void DrawEntryMarks(void) {
    u16 *p = CardListParams_;
    s32 type = (((u32)p[4]) << 20) >> 20;

    switch (type) {
        case 7:
            DrawEntryNumbers();
            break;
        case 0:
        case 8:
        case 9:
            break;
        default:
            if (0x7FE & p[0]) {
                DrawChosenMarks();
            }
            break;
    }
}
