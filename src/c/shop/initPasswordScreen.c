#include "global.h"
#include "structs/ScreenWork.h"

s32 InitPasswordScreen(void) {
    FastClearMemory(PASSWORD_SCREEN, sizeof(struct PasswordScreen));
    LoadPasswordScreenGraphics();
    PASSWORD_SCREEN->screen_step = 1;
    return 1;
}
