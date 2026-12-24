#include "global.h"
#include "structs/SysState.h"

u32 F_08026250(void);
void F_0800624C(void);
void FadeOutAfterDuel(void);

u16 F_08005FDC(void) {
    u16 result = F_08026250();

    F_0800624C();
    if (result && !SysState.unk_224_23) FadeOutAfterDuel();
    return result;
}
