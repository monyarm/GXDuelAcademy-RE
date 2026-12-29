#include "global.h"
#include "structs/SysState.h"

void KeyHandling(void) {
    u16 held = ~REG_KEYINPUT;

    SysState.keys_pressed = held & (held ^ SysState.keys_held);
    SysState.keys_released = (held ^ SysState.keys_held) & SysState.keys_held;
    SysState.keys_held = held;
    if (SysState.keys_held != SysState.repeat_keys_held) {
        SysState.repeat_timer = 0;
        SysState.repeat_keys_held = SysState.keys_held;
        SysState.keys_repeated = 0;
    } else {
        SysState.repeat_timer++;
        if (SysState.repeat_timer > SysState.repeat_delay) {
            SysState.repeat_timer--;
            SysState.keys_pressed |= SysState.keys_held & SysState.repeat_mask;
            SysState.keys_repeated = SysState.keys_held;
        }
    }
    if (SysState.keys_pressed != 0) {
        SysState.key_log[SysState.key_log_next] = SysState.keys_pressed;
        SysState.key_log_next++;
        SysState.key_log_next &= 15;
    }
}
