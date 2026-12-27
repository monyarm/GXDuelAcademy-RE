#include "global.h"

extern s32 card_password_keys[];
s32 GetCardPassword(u16 a0) {
    return DecodeCardPassword(card_password_keys[a0], a0, card_password_keys);
}
