#include "global.h"
#include "packs.h"
#include "structs/SaveData.h"

/* at rank 8, for a solved puzzle or for having used such cards */
s32 IsCollectionPackForSale(u16 pack) {
    if (RANK_AT_LEAST(SaveData.player.rank, RANK_SUPERIOR_DUELIST)) return 1;
    switch (pack) { COLLECTION_PACK_SALE_CASES }
    return 0;
}
