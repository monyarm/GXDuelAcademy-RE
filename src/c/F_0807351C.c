#include "global.h"
#include "structs/AiWork.h"

s32 F_0807351C(void) {
    FastClearMemory(&AiWork, sizeof(AiWork));
    return 1;
}
