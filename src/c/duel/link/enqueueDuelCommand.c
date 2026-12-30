#include "global.h"
#include "game/irq.h"
#include "structs/LinkQueue.h"
#include "structs/SysState.h"

#define QUEUE     SysState.link_queue
#define RECORD    QUEUE->waiting[QUEUE->waiting_count]
#define PART_SIZE 6 /* halfwords of a record behind its head */

/* a duel command of `size` bytes for the link, in records of 6 halfwords: a longer one goes from its end to its
   start, each part with its place in the head, the last with the whole size. Returns 0 when the queue is full
   or no link runs. */
s32 EnqueueDuelCommand(const u16 *command, u32 size) {
    const u16 *data = command;
    s32 i;
    u32 total;

    size = (size + 1) / 2;
    if (IrqHandlerTable[IRQ_TIMER2] != 0 && QUEUE->waiting_count <= 63) {
        u32 offset = QUEUE->waiting_count * sizeof(QUEUE->waiting[0]);

        total = size;
        if (size <= PART_SIZE) {
            *(u16 *)((u8 *)QUEUE->waiting + offset) = (u32)(u8)size | LINK_RECORD_SINGLE;
            for (i = 0; i < 6u; i++) {
                if (i < (s32)size) RECORD[i + 1] = *data++;
                else RECORD[i + 1] = 0;
            }
            QUEUE->waiting_count++;
            return 1;
        }
        while (1) {
            if (size <= PART_SIZE) {
                RECORD[0] = (u32)(u8)total | LINK_RECORD_LAST;
                for (i = 0; i < 6u; i++) RECORD[i + 1] = data[i];
                QUEUE->waiting_count++;
                return 1;
            }
            size -= PART_SIZE;
            RECORD[0] = (u32)(u8)size | LINK_RECORD_PART;
            for (i = 0; i < 6u; i++) RECORD[i + 1] = data[size + i];
            QUEUE->waiting_count++;
        }
    }
    return 0;
}
