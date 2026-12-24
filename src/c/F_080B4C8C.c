#include "global.h"
#include "game/card_list.h"
#include "structs/SysState.h"

/* clang-format off */
DEFINE_CARD_LIST_KEYS(F_080B4C8C,
    F_080B3C08, /* every frame */
    F_080B49C8, /* L */
    F_080B4B78, /* R released */
    F_080B4A8C, /* R */
    F_080B4AD8, /* R held */
    HandleListStartKey, /* A */
    F_080B4934, /* B released */
    F_080B48A0, /* B held */
    HandleListBKey, /* B */
    F_080B4C58, /* Start */
    F_080B3D88, /* Up */
    F_080B3FC8, /* Down */
    F_080B4200, /* Left */
    F_080B440C) /* Right */
/* clang-format on */
