#include "global.h"
#include "structs/AiWork.h"

s32 ClearAiWork(void) {
    FastClearMemory(&AiWork, sizeof(AiWork));
    return 1;
}
