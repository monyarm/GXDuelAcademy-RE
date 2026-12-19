#include "global.h"
#include "structs/ScreenWork.h"

struct SW
{
    u8 pad[0x2C];
    u16 f2C;
};
extern struct SW ScreenWork_ asm("ScreenWork");
struct Pk
{
    u32 f0;
    u32 f4;
    u32 f8;
};
extern struct Pk shop_string_offsets[];
extern u8 shop_pack_basic_1_a_name[];
s32 __umodsi3(u16, s32);
s32 __modsi3(s32, s32);
s32 F_080B64E8(s32, s32, s32);
void F_080BEBA0(void);
void F_080BE9C0(void) {
    s32 i;
    s32 j;
    s16 *p;
    s16 v;
    s32 *new_var;
    goto dummy_label_227653;
dummy_label_227653:;
    p = (s16 *)&VRAM[0x181E];
    v = 0;
    for (i = 0x13; i >= 0; i--) {
        j = 0xE;
        do {
            *p = v;
            p++;
            j--;
        } while (j >= 0);
        p += 0x11;
    }

    p = (s16 *)&VRAM[0x1800];
    i = 0;
    v = 2 ^ 0;
outer2:
    i = i + 1;

    j = 0xE;
inner2:
    *p = v;

    p++;
    j--;
    new_var = &i;
    if (j >= 0) {
        goto inner2;
    }
    p += 0x11;
    if ((*new_var) <= 0x13) {
        goto outer2;
    }
}

void F_080BF094(void);
void F_080BF0D4(void);
s32 ShopShowPacks(u16 arg0, u16 arg1);
