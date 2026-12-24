#include "global.h"
#include "structs/ShopState.h"
#include "structs/SysState.h"

void PlaySfx(u32 id);
void F_080D7190(u16 choice);

s32 F_080D87D8(void) {
    if (SysState.keys_pressed & KEY_UP) {
        if (ShopState.yes_no_choice != 0) PlaySfx(0);
        ShopState.yes_no_choice = 0;
        F_080D7190(0);
    }
    if (SysState.keys_pressed & KEY_DOWN) {
        if (ShopState.yes_no_choice != 1) PlaySfx(0);
        ShopState.yes_no_choice = 1;
        F_080D7190(1);
    }
    if (SysState.keys_pressed & KEY_A) {
        if (ShopState.yes_no_choice == 0) ShopState.next_step = 8;
        else ShopState.next_step = 0;
        PlaySfx(1);
        return 1;
    }
    return 0;
}
