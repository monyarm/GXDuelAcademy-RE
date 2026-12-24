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
s32 F_08088AB4(void);
s32 ConfirmListChoice(void);

u16 F_08087BA8(void) {
    s32 type = CardListParams_.type;
    s32 v;

    switch (type) {
        case 7:
            v = HandBackListEntries();
            break;
        case 8:
        case 9:
            v = F_08088AB4();
            break;
        default:
            v = ConfirmListChoice();
            break;
    }
    return (u16)v;
}
