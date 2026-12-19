#include "global.h"

extern u8 UnkRam_02028210;

extern u8 UnkRam_02028218;

typedef s32 M2C_UNK;

typedef s8 M2C_UNK8;

typedef s16 M2C_UNK16;

typedef s32 M2C_UNK32;

M2C_UNK ObjAnimeSetAnim(s32, s32, s32);

M2C_UNK ObjAnimeDraw(s32, s32, s32, s32);

void F_0808973C(void) {
    int temp_r2;
    unsigned char new_var;
    new_var = 2;
    temp_r2 = *((u16 *)(((s8 *)((void *)((u32)(&UnkRam_02028210)))) + new_var));
    if (1 & (*((u8 *)(((s8 *)((void *)((u32)(&UnkRam_02028210)))) + 0)))) {
        if (((s32)temp_r2) <= 0x60) {
            do {
            } while (0);
            return;
        }
        goto block_4;
    }
    if (((s32)temp_r2) > 0x80) {
    block_4:
        ObjAnimeDraw((u32)(&UnkRam_02028218), 0x900001, 0, 0);

        ObjAnimeDraw((u32)(&UnkRam_02028218), 0x9000DF, 0, 0);
        ObjAnimeSetAnim((u32)(&UnkRam_02028218), 0, 1);
    }
}
