#include "global.h"
#include "structs/BanlistEntry.h"

const struct BanlistEntry *GetBanlistEntry(u16 index) {
    s32 place = index;

    if (place > BANLIST_LAST) return NULL;
    return &banlist[index];
}
