#include "global.h"
#include "structs/ScreenWork.h"

s32 F_080A8810(void) {
    return *(u8 *)&ScreenWork |= 1;
}
