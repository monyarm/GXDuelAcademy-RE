#ifndef LINK_QUEUE_H
#define LINK_QUEUE_H

/* a record sent over the link cable: its kind, number and size in halfwords, then 6 halfwords of data */
enum LinkRecordKind
{
    LINK_RECORD_TRADE = 0x8000,  /* the two cards of a trade */
    LINK_RECORD_SINGLE = 0x9000, /* a whole packet */
    LINK_RECORD_PART = 0xA000, /* of a longer packet, which comes from its end; size is where the data goes */
    LINK_RECORD_LAST = 0xB000, /* the start of that packet; size is the packet's */
    LINK_RECORD_REPEATED = 0xD000, /* the answer to a record with the number of the one before */
    LINK_RECORD_RESEND = 0xE000,   /* asks for the last record again */
    LINK_RECORD_EMPTY = 0xF000,    /* nothing is waiting */
};

/* the kind, to compare with `LINK_RECORD_X >> 8` */
#define LINK_RECORD_KIND(record)   (((record)[0] >> 8) & 0xF0)
#define LINK_RECORD_NUMBER(record) (HIGH_BYTE((record)[0]) & 15)
#define SET_LINK_RECORD_NUMBER(record, number) \
    do {                                       \
        (record)[0] &= 0xF0FF;                 \
        (record)[0] |= (number) << 8;          \
    } while (0)

#define LINK_RECORD_DATA_SIZE 12 /* bytes */

/* TM2CNT_L and _H in one store: an exchange every 364 ticks of 1024 cycles, about 22 ms */
#define LINK_TIMER_START() \
    (*(vu32 *)&REG_TM2CNT_L = 0xFE94 | (TMCNT_ENABLE | TMCNT_IRQ | TMCNT_FREQ_1024) << 16)

/* the records to send and the received ones */
struct LinkQueue
{
    u16 waiting[64][7];
    u16 last_sent[7];
    u16 waiting_count;
    u16 received[135]; /* the last record */
    u16 sent_number;   /* 0 to 15, of the next record */
    u16 received_number;
    u16 frames_without_record;
    u8 connection_lost:1;
    u8 unused_4A4_1:1;
    u8 exchanging:1;
    u8 reading:1;
    u8 unused_4A4_4:1;
    u8 packet_arrived:1;
    u16 received_size;
    u16 records_end;
    u16 records_read;
    u16 records[64][7];    /* a ring, from records_read to records_end */
    u16 offered_card;      /* what the other player trades */
    u16 answered_card;     /* and for which card */
    void (*handler)(void); /* after each exchange (LinkTimerInterrupt) */
    u16 unused_834[2];
    s32 i;
    u16 sending[8];
};

#endif
