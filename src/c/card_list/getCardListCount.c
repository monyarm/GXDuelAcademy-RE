#include "global.h"
#include "structs/CardListData.h"

u16 GetCardListCount(void) {
    return CardListData.lists[0].count;
}
