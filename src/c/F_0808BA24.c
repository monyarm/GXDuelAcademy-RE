#include "global.h"
#include "structs/SaveData.h"

extern u8 UnkRam_02028210;

s32 F_0808BA24(void) {
    if ((1 & UnkRam_02028210) != 0) PlayMusic(11);
    F_0808973C();
    return (u16)F_080E2634(SaveData.unk_0_3 + 1);
}
