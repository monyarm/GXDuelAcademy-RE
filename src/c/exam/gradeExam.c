#include "global.h"
#include "structs/SysState.h"
#include "structs/Unk1DC.h"

struct Work
{
    u16 result:2; /* 1 passed, 2 failed */
    u16 correct:7;
    u16 unk_0_9:7;
    u8 unk_2[2];
    void (*vblank_callback)(void);
    u8 unk_8[6];
    u16 needed;
};
s32 F_080A7BF4(void);
void F_080A553C(void);
void UpdateHeadChecksum(void);
#define WORK ((struct Work *)SysState.unk_1DC)

u32 GradeExam(void) {
    struct Work *work = WORK;

    WORK->correct = F_080A7BF4();
    if (WORK->correct >= work->needed) WORK->result = 1;
    else WORK->result = 2;
    SysState.vblank_callback = work->vblank_callback;
    F_080A553C();
    UpdateHeadChecksum();
    return 1;
}
