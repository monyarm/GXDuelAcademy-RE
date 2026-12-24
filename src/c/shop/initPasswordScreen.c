#include "global.h"
#include "structs/ScreenWork.h"

s32 InitPasswordScreen(void) {
    FastClearMemory(PASSWORD_SCREEN, sizeof(struct PasswordScreen));
    F_080D6EDC();
    ((s32 *)&ScreenWork)[4] = ((s32 *)&ScreenWork)[4] & 4293922815 | 128 << 5;
    return 1;
}
