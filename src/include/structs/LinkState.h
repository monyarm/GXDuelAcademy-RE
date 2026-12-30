#ifndef LINK_STATE_H
#define LINK_STATE_H

/* the first halfword of a packet: its kind and a size in bytes */
enum LinkPacketKind
{
    LINK_PACKET_EMPTY = 0x1000,
    LINK_PACKET_FIRST = 0x2000, /* with the size of the record */
    LINK_PACKET_LAST = 0x3000,  /* of a record of one packet also with its size */
    LINK_PACKET_MIDDLE = 0x4000,
    LINK_PACKET_RESEND = 0x5000,
};
#define LINK_PACKET_KIND(header) ((header) & 0xF000)
#define LINK_PACKET_SIZE(header) ((header) & 0x1FF)

/* the number of this GBA, 0 or 1 */
#define LINK_ID ((REG_SIOCNT & SIOCNT_MULTI_ID_MASK) >> SIOCNT_MULTI_ID_SHIFT)

/* REG_SIOCNT in multi-player mode */
struct SioMulti
{
    u8 baud:2;
    u8 is_child:1;
    u8 connected:1; /* every GBA is ready */
    u8 id:2;
    u8 error:1;
    u8 busy:1;
    u8 unused_1_0:6;
    u8 irq:1;
    u8 unused_1_7:1;
    u8 data[2]; /* REG_SIODATA8 */
};

/* the state of the link cable code (0x080DDxxx..0x080DExxx) */
struct LinkState
{
    u32 *serial_handler; /* these two are cleared when the link ends (EndLink) */
    u32 *timer_handler;
    /* the record to send, its first packet with a kind and size before it */
    u16 outgoing_header;
    u16 outgoing[81];
    u16 incoming[2][2][81]; /* two buffers that take turns, each with a record of both players */
    u8 unused_334[4];
    u8 incoming_read[2]; /* which of the two */
    u8 incoming_filled[2];
    u8 unused_33C[2];
    u8 leader;       /* 8 for the player whose GBA times the transfers, else 0 */
    u8 step;         /* 0 connecting, 1 connected */
    u8 packets_seen; /* packets_checked of every frame so far */
    u8 has_new_packets;
    u16 packets_checked; /* bits 0 and 1: the player's packet is whole; 4 and 5: it is not */
    u8 sync_enabled;     /* the leader sends the sync marker */
    u8 unused_345;
    u16 unused_346;
    u8 unused_348[2];
    u8 unused_34A[2];
    s32 position; /* halfwords of the packet received, 10 in all */
    /* the packets of both players, in three buffers that take turns: the one being received, the last one received and
       the one ReceiveLinkPackets reads */
    u16 (*receiving)[12];
    u16 (*received)[12];
    u16 (*checking)[12];
    struct
    {
        u16 unused_0; /* a leading zero halfword, included in the checksum */
        u16 checksum; /* the complement of the sum of the first 10 halfwords, itself taken as 0 (FillLinkPacket) */
        u16 data[10];
    } packet;
    u16 buffers[3][2][12]; /* what the three point at */
    u32 serial_data;       /* REG_SIODATA32 and the next register, as the interrupt read them */
    u32 unused_408;
    u16 (*swapped)[12];
    u16 packet_count[2];  /* that the record being sent takes */
    u16 packet_index[2];  /* of them */
    u16 transfer_size[2]; /* of the record in bytes, and 1; 0 when none is being sent */
    /* the counters and pointers of the loops over the packets */
    s32 player;
    u32 halfword;
    u8 unused_424[4];
    u16 *packet_read;
    union
    {
        u32 word;
        u8 control; /* the low byte of REG_SIOCNT, for its SIOCNT_ flags */
        struct SioMulti multi;
    } sio;       /* as it was read last */
    u16 scratch; /* had_new_packets in ReceiveLinkPackets, the player in ReceiveLinkRecord */
    u16 sum;
    u16 status;        /* packets_checked, bit 7 for the leader */
    u16 packets[2][8]; /* the last ones that came, of each player */
    u8 unused_456[2];
};
ASSERT_SIZE(LinkState, 0x458);

extern struct LinkState LinkState;

#endif
