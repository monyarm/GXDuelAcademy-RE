#include "global.h"
#include "structs/ScreenWork.h"

s32 InitLanguageSelect(void) {
    s32 value;
    SetLanguage(0);
    FastClearMemory(&ScreenWork, 4);
    value = 1;
    return *(u16 *)&ScreenWork = value;
}
