#include "global.h"
#include "structs/CardListParams.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"

extern u8 CardListScreen_[] asm("CardListScreen");
extern u16 CardListParams_[] asm("CardListParams");
extern u8 D_0200AAA0[];
extern u16 SysState_[] asm("SysState");

void FastClearMemory(void *dst, s32 size);
s32 F_080B2508(s32 a, s32 b, s32 c, s32 d);
s32 F_08088850(void);
s32 F_08088AB4(void);
s32 F_08089524(void);
void F_08088760(void);
void F_08088B58(void);

s32 F_08087420(void);

u16 F_08087BA8(void);

void F_080861A8(void) {
    u16 *p = CardListParams_;
    s32 type = (((u32)p[4]) << 20) >> 20;

    switch (type) {
        case 7:
            F_08088760();
            break;
        case 0:
        case 8:
        case 9:
            break;
        default:
            if (0x7FE & p[0]) {
                F_08088B58();
            }
            break;
    }
}

void F_08085940(void);
