#include "global.h"
#include "structs/CardListScreen.h"

extern struct
{
    u32 unk_0_0:1;
    u32 unk_0_1:1;
    u32 unk_0_2:1;
    u32 unk_0_3:8;
    u32 unk_0_11:8;
    u32 unk_0_19:13;
} UnkRam_0203B520;

void F_080B56F4(void);
void F_080AD104(void);
void F_080B58B4(void);
void F_080AC5E8(void);
void F_080B9598(void);
void F_080ACA14(void);
void F_080B6250(void);
void F_080B002C(void);

void F_080B5AA0(void) {
    switch (CardListScreen.unk_1818_1) {
        case 3:
            F_080B56F4();
            break;
        case 15:
            F_080AD104();
            break;
        case 10:
            F_080B58B4();
            break;
        case 14:
            F_080AC5E8();
            F_080B9598();
            break;
        case 13:
            F_080ACA14();
            F_080B9598();
            break;
        case 16:
            F_080B6250();
            F_080B9598();
            F_080B002C();
            break;
        default:
            UnkRam_0203B520.unk_0_1 = 0;
            UnkRam_0203B520.unk_0_11 = 0;
            UnkRam_0203B520.unk_0_3 = 0;
            break;
    }
}
