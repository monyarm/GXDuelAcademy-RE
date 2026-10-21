#include "global.h"

extern s32 card_password_keys[];
s32 F_080DD860(u16 a0) {
    return F_080DD84C(card_password_keys[a0], a0, card_password_keys);
}
