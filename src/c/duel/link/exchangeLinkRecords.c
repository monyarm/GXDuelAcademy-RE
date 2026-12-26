#include "global.h"
#include "game/debug.h"
#include "strings/debug_strings.h"
#include "structs/LinkQueue.h"
#include "structs/LinkState.h"
#include "structs/SysState.h"

void StoreLinkRecord(const void *record);
u16 ReceiveLinkRecord(s32 from, void *data, u32 size);
u16 SendLinkRecord(const void *record);
void SendQueuedLinkRecord(void);
void JustReturnsToo(void);
extern const u16 repeated_link_record[];
extern const u16 resend_link_record[];
extern const s8 other_gba_id[];

#define QUEUE SysState.link_queue

/* takes a record of the other GBA and sends one; returns 1 when a packet or the cards of a trade have come */
s32 ExchangeLinkRecords(void) {
    if (QUEUE->exchanging) return 0;
    if (QUEUE->reading) return 0;
    QUEUE->exchanging = 1;
    QUEUE->received[0] = 0;
    QUEUE->received_size =
        ReceiveLinkRecord(other_gba_id[LINK_ID], QUEUE->received, sizeof(QUEUE->records[0]));
    if (QUEUE->received_size != 0) {
        if (QUEUE->received_number == (HIGH_BYTE(QUEUE->received[0]) & 15)) {
            SendLinkRecord(repeated_link_record);
            QUEUE->received_size = 0;
            QUEUE->exchanging = 0;
            return 0;
        }
        QUEUE->received_number = HIGH_BYTE(QUEUE->received[0]) & 15;
        switch (LINK_RECORD_KIND(QUEUE->received)) {
            case HIGH_BYTE(LINK_RECORD_RESEND):
                SendLinkRecord(QUEUE->last_sent);
                QUEUE->frames_without_record = 0;
                QUEUE->exchanging = 0;
                return 0;
            case HIGH_BYTE(LINK_RECORD_REPEATED):
            case HIGH_BYTE(LINK_RECORD_EMPTY):
                SendQueuedLinkRecord();
                QUEUE->frames_without_record = 0;
                QUEUE->exchanging = 0;
                return 0;
            case HIGH_BYTE(LINK_RECORD_PART):
                StoreLinkRecord(QUEUE->received);
                QUEUE->frames_without_record = 0;
                QUEUE->exchanging = 0;
                return 0;
            case HIGH_BYTE(LINK_RECORD_SINGLE):
                StoreLinkRecord(QUEUE->received);
                QUEUE->packet_arrived = 1;
                QUEUE->frames_without_record = 0;
                QUEUE->exchanging = 0;
                return 1;
            case HIGH_BYTE(LINK_RECORD_LAST):
                StoreLinkRecord(QUEUE->received);
                QUEUE->packet_arrived = 1;
                QUEUE->frames_without_record = 0;
                QUEUE->exchanging = 0;
                return 1;
            case HIGH_BYTE(LINK_RECORD_TRADE):
                DebugPrintf(str_trade_04x_04d_04d_n, QUEUE->received[0], QUEUE->received[1],
                            QUEUE->received[2]);
                JustReturnsToo();
                QUEUE->offered_card = QUEUE->received[1];
                QUEUE->answered_card = QUEUE->received[2];
                QUEUE->frames_without_record = 0;
                QUEUE->exchanging = 0;
                return 1;
            default:
                SendLinkRecord(resend_link_record);
                break;
        }
    } else {
        SendQueuedLinkRecord();
    }
    QUEUE->frames_without_record++;
    if (QUEUE->frames_without_record > 240) {
        QUEUE->frames_without_record = 0;
        QUEUE->connection_lost = 1;
    }
    QUEUE->exchanging = 0;
    return 0;
}
