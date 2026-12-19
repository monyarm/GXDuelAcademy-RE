#include "global.h"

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
s32 F_08074A4C(void) {
    s32 v0;
    v0 = ai_group_handler_ptrs[((struct Off0 *)(&UnkRam_02019EF0))->m1];
    if (v0 != 0) {
        v0 = CallFunctionBxR0();
        if ((v0 << 16) != 0) {
            ((struct Off0 *)(&UnkRam_02019EF0))->m2 = 0;
            ((struct Off0 *)(&UnkRam_02019EF0))->m3 = 0;
            ((struct Off0 *)(&UnkRam_02019EF0))->m4 = 0;
            ((struct Off0 *)(&UnkRam_02019EF0))->m5 = 0;
            ((struct Off0 *)(&UnkRam_02019EF0))->mA = 0;
            ((struct Off0 *)(&UnkRam_02019EF0))->m6 = 0;
            ((struct Off0 *)(&UnkRam_02019EF0))->m1 = ((struct Off0 *)(&UnkRam_02019EF0))->m1 + 1;
        }
        return 0;
    } else {
        if ((F_080734AC(1) << 16) == 0) {
            ((struct Off0 *)(&UnkRam_02019EF0))->m0 = ((struct Off0 *)(&UnkRam_02019EF0))->m0 + 2;
        }
        return 1;
    }
}

void F_08072944(s32 arg0);
