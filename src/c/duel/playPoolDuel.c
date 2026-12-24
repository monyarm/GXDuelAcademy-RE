#include "global.h"
#include "structs/SysState.h"

u32 RunDuelFrame(void);
void RunDuelOverlay(void);
void FadeOutAfterDuel(void);

u16 PlayPoolDuel(void) {
    u16 result = RunDuelFrame();

    RunDuelOverlay();
    if (result && !SysState.unk_224_23) FadeOutAfterDuel();
    return result;
}
