#include "global.h"
#include "structs/SysState.h"

extern const u8 ui_password_ui_password_digits_pal_glow_0[];
void LoadDataInWordChuncks(void *dst, const void *src, u32 size);

void CyclePasswordGlow(u16 frames) {
    u16 time = SysState.vblank_count;

    if (time % frames == 0) {
        const u8 *src;
        u16 step = time / frames;

        step %= 8;
        src = ui_password_ui_password_digits_pal_glow_0;
        src += step * 32;
        LoadDataInWordChuncks((u8 *)&OBJ_PLTT + 0x80, src, 32);
    }
}
