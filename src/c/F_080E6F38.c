#include "global.h"

extern u32 SaveData;

void F_080E6F38(void) {
    F_080E6EA8();
    F_080E6F18();
    F_080F2398(&SaveData, 224 << 20, 24968);
}
