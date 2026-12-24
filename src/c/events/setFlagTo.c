#include "global.h"

void SetFlag(s32 flag);
void ClearFlag(s32 flag);
void UpdateHeadChecksum(void);

void SetFlagTo(s32 flag, u16 on) {
    if (on == 1) SetFlag(flag);
    else ClearFlag(flag);
    UpdateHeadChecksum();
}
