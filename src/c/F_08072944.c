#include "global.h"

typedef struct
{
    u32 f0;
    u16 f4;
    u16 f6;
    u32 f8;
} T12;
extern T12 deck_story_reserved_row[];

extern u32 UnkRam_02019EF0;
extern s32 ai_group_handler_ptrs[];
extern s32 D_097E1558[];

struct Off0
{
    u8 m0;
    u8 m1;
    u8 m2;
    u8 m3;
    u8 m4;
    u8 m5;
    u8 m6;
    u8 m7;
    u8 m8;
    u8 m9;
    u8 mA;
};

s32 CallFunctionBxR0(void);
s32 F_080734AC(s32);
void F_0800557C(s32, s32, u16);
void F_08072378(s32, void *);
void F_08072598(void *);
void F_080724B0(s32, void *, s32);
void F_080728A4(s32);

s32 AiRunStep(void);

s32 F_08074A4C(void);

void F_08072944(s32 arg0) {
    u8 buf[0x30];
    F_0800557C(1, deck_story_reserved_row[arg0].f0, deck_story_reserved_row[arg0].f4);
    F_08072378(0, buf);
    F_08072598(buf);
    F_080724B0(1, buf, arg0);
    F_080728A4(arg0);
    F_080724B0(1, buf, arg0);
}
