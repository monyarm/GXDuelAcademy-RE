#include "global.h"
#include "structs/CardListParams.h"

s32 HandBackListEntries(void);
s32 HandBackEntryCounts(void);
s32 ConfirmListChoice(void);

u16 FinishListChoice(void) {
    enum CardListPurpose type = CardListParams.purpose;
    s32 v;

    switch (type) {
        case LIST_PUT_IN_ORDER:
            v = HandBackListEntries();
            break;
        case LIST_ADD_COUNTERS:
        case LIST_REMOVE_COUNTERS:
            v = HandBackEntryCounts();
            break;
        default:
            v = ConfirmListChoice();
            break;
    }
    return (u16)v;
}
