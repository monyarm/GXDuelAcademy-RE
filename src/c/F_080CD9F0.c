#include "global.h"
#include "structs/SaveData.h"

s32 F_080CD860(void);
s32 F_080CD88C(void);
s32 F_080CD8B8(void);
s32 F_080CD8E4(void);
s32 F_080CD910(void);
s32 F_080CD93C(void);
s32 F_080CD968(void);
s32 F_080CD994(void);
s32 F_080CD998(void);
s32 F_080CD99C(void);
s32 F_080CD9A0(void);
s32 F_080CD9A4(void);
s32 F_080CD9A8(void);
s32 F_080CD9AC(void);
s32 F_080CD9B0(void);
s32 F_080CD9B4(void);
s32 F_080CD9B8(void);
s32 F_080CD9BC(void);
s32 F_080CD9C0(void);
s32 F_080CD9C4(void);
s32 F_080CD9C8(void);
s32 F_080CD9CC(void);
s32 F_080CD9D0(void);
s32 F_080CD9D4(void);
s32 F_080CD9D8(void);
s32 F_080CD9DC(void);
s32 F_080CD9E0(void);
s32 F_080CD9E4(void);
s32 F_080CD9E8(void);
s32 F_080CD9EC(void);

s32 F_080CD9F0(s32 mail, s32 index) {
    s32 text = 0;

    switch (mail) {
        case 1:
            text = F_080CD860();
            break;
        case 2:
            text = F_080CD88C();
            break;
        case 3:
            text = F_080CD8B8();
            break;
        case 4:
            text = F_080CD8E4();
            break;
        case 5:
            text = F_080CD910();
            break;
        case 6:
            text = F_080CD93C();
            break;
        case 7:
            text = F_080CD968();
            break;
        case 8:
            text = F_080CD994();
            break;
        case 9:
            text = F_080CD998();
            break;
        case 10:
            text = F_080CD99C();
            break;
        case 11:
            text = F_080CD9A0();
            break;
        case 12:
            text = F_080CD9A4();
            break;
        case 13:
            text = F_080CD9A8();
            break;
        case 14:
            text = F_080CD9AC();
            break;
        case 15:
            text = F_080CD9B0();
            break;
        case 16:
            text = F_080CD9B4();
            break;
        case 17:
            text = F_080CD9B8();
            break;
        case 18:
            text = F_080CD9BC();
            break;
        case 19:
            text = F_080CD9C0();
            break;
        case 20:
            text = F_080CD9C4();
            break;
        case 21:
            text = F_080CD9C8();
            break;
        case 23:
            text = F_080CD9CC();
            break;
        case 24:
            text = F_080CD9D0();
            break;
        case 25:
            text = F_080CD9D4();
            break;
        case 26:
            text = F_080CD9D8();
            break;
        case 27:
            text = F_080CD9DC();
            break;
        case 31:
            text = F_080CD9E0();
            break;
        case 32:
            text = F_080CD9E4();
            break;
        case 33:
            text = F_080CD9E8();
            break;
        case 35:
            text = F_080CD9EC();
            break;
    }
    SaveData.unk_4E9C[index].unk_2 = text;
    return text;
}
