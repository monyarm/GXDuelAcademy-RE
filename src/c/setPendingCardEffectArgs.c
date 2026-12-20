#include "global.h"

typedef struct
{
    u32 field_0;
    u32 field_4;
    u8 field_8;
    u8 pad[3];
} Unk_08055A30;

typedef struct
{
    u8 field_0;
    u8 field_1;
} Unk_08057FBC;

s32 SelectTargetOpponentMonster(void *a0, s32 a1);
s32 SelectTargetSpellTrap(void *a0);
void FastClearMemory(void *dst, s32 size);
void LoadDataInWordChuncks(void *dst, void *src, s32 size);

extern u8 UnkRam_0202048C[];
extern u16 ritual_table[];
extern u16 card_number_to_id[];

s32 SelectTargetFlip(Unk_08055A30 *a0, s32 a1);

s32 SelectTargetHarpiesHuntingGround(Unk_08057FBC *a0);

void SetPendingCardEffectArgs(void *a0, void *a1) {
    if (a0 == NULL) {
        FastClearMemory(UnkRam_0202048C, 0x18);
        FastClearMemory(UnkRam_0202048C + 0x18, 0x18);
    } else {
        LoadDataInWordChuncks(UnkRam_0202048C, a0, 0x18);
        if (a1 == NULL) {
            FastClearMemory(UnkRam_0202048C + 0x18, 0x18);
        } else {
            LoadDataInWordChuncks(UnkRam_0202048C + 0x18, a1, 0x18);
        }
    }
}

s32 F_08059E90(u16 arg0);
