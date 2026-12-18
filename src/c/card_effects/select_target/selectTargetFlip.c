#include "global.h"

// name: low confidence, shared by Golem Sentry; Guardian Statue; Medusa Worm; Swarm of Scarabs

typedef struct {
    u32 field_0;
    u32 field_4;
    s8 field_8;
    u8 pad[3];
} Unk_08055A30;

typedef struct {
    u8 field_0;
    u8 field_1;
} Unk_08057FBC;

s32 SelectTargetOpponentMonster(void *a0, s32 a1);
s32 SelectTargetSpellTrap(void *a0);

extern u16 ritual_table[];
extern u16 card_number_to_id[];

s32 SelectTargetFlip(Unk_08055A30 *a0, s32 a1) {
    s32 v0;
    if ((a0->field_0 & 252 << 11) == 224 << 8) {
        v0 = (u16)SelectTargetOpponentMonster(a0, a1);
    } else {
        a0->field_8 = a0->field_8 & -0x10;
        v0 = 1;
    }
    return v0;
}

s32 SelectTargetHarpiesHuntingGround(Unk_08057FBC *a0);

#define ID_08059E90(x) (((u32)(x) << 19) >> 19)

s32 F_08059E90(u16 arg0);
