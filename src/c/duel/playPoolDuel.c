#include "global.h"
#include "structs/SysState.h"

u32 RunDuelFrame(void);
void F_0800624C(void);
void FadeOutAfterDuel(void);

u16 PlayPoolDuel(void) {
    u16 result = RunDuelFrame();

    F_0800624C();
    if (result && !SysState.unk_224_23) FadeOutAfterDuel();
    return result;
}
