#include "global.h"
#include "structs/ScreenWork.h"

s32 InitPasswordScreen(void) {
    FastClearMemory(PASSWORD_SCREEN, sizeof(struct PasswordScreen));
    F_080D6EDC();
    PASSWORD_SCREEN->screen_step = 1;
    return 1;
}
