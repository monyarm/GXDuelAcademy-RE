#include "global.h"
#include "structs/EventQueue.h"
#include "structs/SysState.h"

s32 Mod(s32, s32);

/* puts a record into the first free place after the current one; 0 if the ring is full */
s32 QueueMapRecord(u32 a0, u32 a1, u32 a2, u32 a3) {
    struct EventQueue *queue = SysState.unk_1C4;

    if (queue != NULL) {
        s32 i;

        for (i = queue->current + 1; i < queue->current + 8; i++) {
            u32 *record = &queue->records[Mod(i, 8)].unk_0;

            if (record[2] == 0) {
                record[0] = a0;
                record[1] = a1;
                record[2] = a2;
                record[3] = a3;
                return 1;
            }
        }
        return 0;
    }
}
