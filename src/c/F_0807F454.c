#include "global.h"

struct Unk28240
{
    u8 unk_0[6];
    u8 unk_6;
    u8 unk_7[3];
    u8 unk_A_0:1;
    u8 unk_A_1:7;
};
extern struct Unk28240 UnkRam_02028240;

u32 F_0807F454(u8 a0) {
    u32 result = 0;

    switch (a0) {
        case 0:
        case 1:
            if (UnkRam_02028240.unk_6 != 1) result = 1;
            break;
        case 2:
            if (UnkRam_02028240.unk_6 == 3) result = 2;
            break;
        case 3:
            if (UnkRam_02028240.unk_6 == 1) result = 2;
            break;
        case 4:
        case 5:
            if (UnkRam_02028240.unk_6 != 3) result = 3;
            break;
    }
    if (result != 0) UnkRam_02028240.unk_A_0 = 1;
    return result;
}
