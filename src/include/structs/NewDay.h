#ifndef NEW_DAY_H
#define NEW_DAY_H

/* an event to write into the calendar (F_080E63BC) */
struct NewDay
{
    u32 day:16;
    u32 period:2;
    u32 character:5;
    u32 unk_0_23:5;
    u32 unk_0_28:3;
    u32 unk_0_31:1;
    u32 kind:4;
    u32 unk_4_4:12;
    u32 unk_6_0:1;
    u32 unk_6_1:15;
};

#endif
