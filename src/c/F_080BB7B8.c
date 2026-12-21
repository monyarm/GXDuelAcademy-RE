#include "global.h"

/* Event records start at SaveData+0x4F04 (8 bytes each); byte +4 of a record holds
   the event kind in its low nibble.  Return the short label shown for that kind. */
extern u8 SaveData__u8[] asm("SaveData");

extern u32 text_113;
extern u32 text_114;
extern u32 text_115;
extern u32 text_116;
extern u32 text_118;
extern u32 text_119;
extern u32 text_120;
extern u32 text_121;
extern u32 text_122;
extern u32 text_123;

s32 F_080BB7B8(u32 event_id) {
    u8(*records)[];
    s32 text;

    records = &SaveData__u8;
    switch (((u32)((*records)[(event_id << 3) + 0x4F08] << 28)) >> 28) {
        case 0:
            text = &text_113;
            break;
        case 1:
            text = &text_114;
            break;
        case 2:
            text = &text_115;
            break;
        case 3:
            text = &text_116;
            break;
        case 4:
            text = &text_118;
            break;
        case 5:
            text = &text_119;
            break;
        case 6:
            text = &text_120;
            break;
        case 7:
            text = &text_121;
            break;
        case 8:
            text = &text_122;
            break;
        case 9:
            text = &text_123;
            break;
        default:
            text = 0;
    }
    return text;
}
