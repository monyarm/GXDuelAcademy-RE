#include "global.h"
#include "structs/TextState.h"

extern u16 (*const D_097F3AF0[])(void);
extern struct
{
    u8 step;
    u8 unk_1;
    u8 unk_2;
    u8 unk_3;
} UnkRam_02019E60;

/* runs a list of steps, each until it returns non-zero; returns 1 when all are done */
s32 F_080DBB84(void) {
    u16 (*step)(void) = D_097F3AF0[UnkRam_02019E60.step];

    if (step) {
        if (step()) {
            UnkRam_02019E60.step++;
            UnkRam_02019E60.unk_2 = 0;
            UnkRam_02019E60.unk_3 = 0;
        }
        return 0;
    }
    return 1;
}
