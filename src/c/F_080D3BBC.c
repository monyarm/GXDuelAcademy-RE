#include "global.h"
#include "structs/CardListScreen.h"
#include "structs/PackOpening.h"

extern struct
{
    u8 unk_0[0x18DE];
    u16 unk_18DE;
} CardListScreenWord asm("CardListScreen");

u16 F_080D2D44(void);
void F_080D3130(void);
u16 F_080D3D58(void);
void F_080D3850(void);
void F_080D40A8(void);
void F_080D3AF4(void);
void F_080D3750(void);
void F_080D36AC(void);
void F_080D4374(void);

s32 F_080D3BBC(void) {
    switch (PackOpening.unk_17A4_9) {
        case 1:
            return F_080D2D44();
        case 0:
            F_080D3130();
            break;
        case 3:
            F_080D3850();
            break;
        case 4:
            F_080D40A8();
            break;
        case 7:
            F_080D3AF4();
            break;
        case 9:
            F_080D36AC();
            break;
        case 2:
            if (CardListScreenWord.unk_18DE <= 1) return F_080D3D58();
            break;
        case 8:
            if (CardListScreenWord.unk_18DE <= 1) F_080D3750();
            break;
        case 10:
            F_080D4374();
            break;
        default:
            return 1;
    }
    return 0;
}
