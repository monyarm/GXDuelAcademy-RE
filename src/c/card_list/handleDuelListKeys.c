#include "global.h"
#include "game/card_list.h"
#include "structs/SysState.h"

/* clang-format off */
DEFINE_CARD_LIST_KEYS(HandleDuelListKeys,
    DuelCardListHoldKeys, /* every frame */
    DuelListPressL, /* L */
    DuelListReleaseR, /* R released */
    DuelListPressR, /* R */
    DuelListHoldR, /* R held */
    DuelListPressA, /* A */
    DuelListReleaseB, /* B released */
    DuelListHoldB, /* B held */
    DuelListPressB, /* B */
    DuelListPressStart, /* Start */
    DuelListPressUp, /* Up */
    DuelListPressDown, /* Down */
    DuelListPressLeft, /* Left */
    DuelListPressRight) /* Right */
/* clang-format on */
