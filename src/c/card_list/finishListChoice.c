#include "global.h"
#include "structs/CardListParams.h"

typedef struct
{
    u16 f0;
    u16 f1;
    u16 f2;
    u16 f3;
    u16 type:12;
    u16 rest:4;
} CardListParamsT;

extern CardListParamsT CardListParams_ asm("CardListParams");

s32 HandBackListEntries(void);
s32 HandBackEntryCounts(void);
s32 ConfirmListChoice(void);

u16 FinishListChoice(void) {
    s32 type = CardListParams_.type;
    s32 v;

    switch (type) {
        case 7:
            v = HandBackListEntries();
            break;
        case 8:
        case 9:
            v = HandBackEntryCounts();
            break;
        default:
            v = ConfirmListChoice();
            break;
    }
    return (u16)v;
}
