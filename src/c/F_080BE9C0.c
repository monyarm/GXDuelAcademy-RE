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
void F_080BE9C0(void) {
    s32 i;
    s32 j;
    s16 *p;
    s16 v;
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
    if (j >= 0) {
        goto inner2;
    }
    p += 0x11;
    if ((*(&i)) <= 0x13) {
        goto outer2;
    }
}
