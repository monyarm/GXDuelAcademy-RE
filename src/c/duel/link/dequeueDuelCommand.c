#include "global.h"
#include "game/gfx.h"
#include "structs/LinkQueue.h"
#include "structs/SysState.h"

u16 IsLinkPacketComplete(s32 first);

#define QUEUE SysState.link_queue
#define NEXT_RECORD()      \
    QUEUE->records_read++; \
    QUEUE->records_read &= 63

/* the next packet of the other GBA; returns its size in bytes, 0 if none is there */
s32 DequeueDuelCommand(u16 *data) {
    u16 *record;
    u32 size;

    QUEUE->reading = 1;
    if (!QUEUE->packet_arrived) {
        QUEUE->reading = 0;
        return 0;
    }
    QUEUE->packet_arrived = 0;
    if (QUEUE->records_end != QUEUE->records_read) {
        record = QUEUE->records[QUEUE->records_read];
        switch (LINK_RECORD_KIND(record)) {
            case HIGH_BYTE(LINK_RECORD_SINGLE):
                LoadDataInWordChuncks(data, record + 1, LINK_RECORD_DATA_SIZE);
                NEXT_RECORD();
                QUEUE->reading = 0;
                return (u8)record[0] * 2;
            case HIGH_BYTE(LINK_RECORD_PART):
                if (!IsLinkPacketComplete(QUEUE->records_read)) {
                    QUEUE->reading = 0;
                    return 0;
                }
                while (1) {
                    switch (LINK_RECORD_KIND(record)) {
                        case HIGH_BYTE(LINK_RECORD_LAST):
                            size = (u8)record[0];
                            LoadDataInWordChuncks(data, record + 1, LINK_RECORD_DATA_SIZE);
                            NEXT_RECORD();
                            QUEUE->reading = 0;
                            return size * 2;
                        case HIGH_BYTE(LINK_RECORD_PART):
                            LoadDataInWordChuncks(data + (u8)record[0], record + 1, LINK_RECORD_DATA_SIZE);
                            NEXT_RECORD();
                            break;
                    }
                    record = QUEUE->records[QUEUE->records_read];
                }
            default:
                NEXT_RECORD();
                break;
        }
    }
    QUEUE->reading = 0;
    return 0;
}
