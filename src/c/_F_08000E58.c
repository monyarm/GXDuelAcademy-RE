#include "global.h"
#include "structs/SysState.h"
#include "structs/ScreenWork.h"

void ResetBgAffine(void);
void SetTextCanvas(void *canvas);
void BgResetOffsets(void);
void SetScreenWhite(void);

s32 F_08000E58(void) {
    SysState.unk_174 = 0;
    ResetBgAffine();
    SetTextCanvas(&ScreenWork);
    BgResetOffsets();
    SetScreenWhite();
    return 1;
}
