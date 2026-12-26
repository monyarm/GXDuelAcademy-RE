#include "global.h"
#include "structs/ScreenWork.h"

s32 InitLanguageSelect(void) {
    s32 v;
    SetLanguage(0);
    FastClearMemory(&ScreenWork, 4);
    v = 1;
    return *(u16 *)&ScreenWork = v;
}
