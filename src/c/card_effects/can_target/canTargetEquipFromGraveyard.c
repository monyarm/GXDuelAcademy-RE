#include "global.h"

// name: low confidence, shared by Horn of Light; Horn of the Unicorn; Malevolent Nuzzler; Sword of Deep-Seated

s32 CanTargetEquipFromGraveyard(s32 *a0, u16 a1) {
    s32 v0;
    if ((*a0 & 523776) != 228 << 9) {
        v0 = (u16)CanTargetEquip(a0, a1, a0, a1);
    } else {
        v0 = 1;
    }
    return v0;
}
