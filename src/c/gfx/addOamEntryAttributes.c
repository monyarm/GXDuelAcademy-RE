#include "global.h"
#include "structs/SysState.h"

void AddOamEntryAttributes(const u16 *attributes) {
    u8 count = OAM_BUFFER->count;
    u16 *entry;

    if (count == OAM_ENTRIES) return;
    entry = (u16 *)(count * 8 + (u32)OAM_BUFFER);
    entry[0] = *attributes++;
    entry[1] = *attributes;
    entry[2] = attributes[1];
    OAM_BUFFER->count++;
}
