#include "global.h"
#include "flags.h"

void SetFlag(enum Flag flag);
void ClearFlag(enum Flag flag);
void UpdateHeadChecksum(void);

void SetFlagTo(s32 flag, u16 on) {
    if (on == 1) SetFlag(flag);
    else ClearFlag(flag);
    UpdateHeadChecksum();
}
