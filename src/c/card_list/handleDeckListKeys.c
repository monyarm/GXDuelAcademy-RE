#include "global.h"
#include "game/card_list.h"
#include "structs/SysState.h"

/* clang-format off */
DEFINE_CARD_LIST_KEYS(HandleDeckListKeys,
    DeckListHoldKeys, /* every frame */
    DeckListPressL, /* L */
    DeckListReleaseR, /* R released */
    DeckListPressR, /* R */
    DeckListHoldR, /* R held */
    DeckListPressA, /* A */
    DeckListReleaseB, /* B released */
    DeckListHoldB, /* B held */
    DeckListPressB, /* B */
    DeckListPressStart, /* Start */
    DeckListPressUp, /* Up */
    DeckListPressDown, /* Down */
    DeckListPressLeft, /* Left */
    DeckListPressRight) /* Right */
/* clang-format on */
