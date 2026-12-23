#include "global.h"

typedef struct
{
    u32 f0;
    u16 f4;
    u16 f6;
    u32 f8;
} T12;
extern T12 deck_story_table[];

void F_0800557C(s32, s32, u16);
void F_08072378(s32, void *);
void F_08072598(void *);
void FillDeckWithRandomMonsters(s32, void *, s32);
void DropCardsOverLimit(s32);

void F_08072944(s32 arg0) {
    u8 buf[0x30];
    F_0800557C(1, deck_story_table[arg0].f0, deck_story_table[arg0].f4);
    F_08072378(0, buf);
    F_08072598(buf);
    FillDeckWithRandomMonsters(1, buf, arg0);
    DropCardsOverLimit(arg0);
    FillDeckWithRandomMonsters(1, buf, arg0);
}
