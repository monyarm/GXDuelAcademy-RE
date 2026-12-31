#include "global.h"
#include "game/unlink_card.h"

#define KINDS                      \
    case CARD_LINK_EQUIP:          \
    case CARD_LINK_UNION:          \
    case CARD_LINK_WHILE_ON_FIELD: \
    case CARD_LINK_THIS_TURN:      \
    case CARD_LINK_ABSORBED:       \
    case CARD_LINK_FOR_GOOD:       \
    case CARD_LINK_SERKET_GAIN:    \
    case CARD_LINK_ZOMBYRA_LOSS:   \
    case CARD_LINK_UNK_14:         \
    case CARD_LINK_POWER_BOND:

DEFINE_UNLINK_CARD(UnlinkCardWithTemporaryLinks, KINDS)
