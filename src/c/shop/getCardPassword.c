#include "global.h"

extern s32 card_password_keys[];
s32 GetCardPassword(u16 card) {
    return DecodeCardPassword(card_password_keys[card], card, card_password_keys);
}
