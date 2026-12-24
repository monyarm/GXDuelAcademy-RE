#include "global.h"
#include "structs/SysState.h"
#include "structs/ScreenWork.h"
struct SysStateOverlay
{
    u8 pad[0x174];
    u16 f174;
};
void ResetBgAffine(void);
void SetTextCanvas(void *);
void BgResetOffsets(void);
void SetScreenWhite(void);
s32 F_08000E58(void) {
    ((struct SysStateOverlay *)&SysState)->f174 = 0;
    ResetBgAffine();
    SetTextCanvas(&ScreenWork);
    BgResetOffsets();
    SetScreenWhite();
    return 1;
}
