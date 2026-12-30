#include "global.h"
#include "structs/ScreenWork.h"

s32 InitLanguageSelect(void) {
    s32 value;
    SetLanguage(0);
    FastClearMemory(LANGUAGE_SELECT_SCREEN, sizeof(struct LanguageSelectScreen));
    value = 1;
    return LANGUAGE_SELECT_SCREEN->card = value;
}
