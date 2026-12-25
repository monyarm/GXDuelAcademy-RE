#include "global.h"
#include "structs/LinkQueue.h"

#if REGION_JP
typedef u32 Value; /* JP leaves the second argument and the result untruncated */
#else
typedef u16 Value;
#endif

Value SendLinkRecord(const void *record);

/* `answered`: the other player's card, 0 while it is not known */
Value SendTradedCards(u16 card, Value answered) {
    u16 record[8];

    record[0] = LINK_RECORD_TRADE | 6;
    record[1] = card;
    record[2] = answered;
    return SendLinkRecord(record);
}
