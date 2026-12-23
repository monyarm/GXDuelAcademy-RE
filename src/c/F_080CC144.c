#include "global.h"

u32 GetPlayerRoom(void);

u32 F_080CC144(u32 room) {
    u32 text = 0;
    u32 here;

    switch (room) {
        case 1:
            text = 500;
            break;
        case 2:
            text = 501;
            break;
        case 3:
            text = 502;
            break;
        case 4:
            text = 503;
            break;
        case 5:
            text = 504;
            break;
        case 6:
            text = 505;
            break;
        case 7:
            text = 506;
            break;
        case 8:
            text = 507;
            break;
        case 9:
            text = 508;
            break;
        case 10:
            text = 509;
            break;
        case 11:
            here = GetPlayerRoom();
            text = 510;
            if (here == 11) text = 0;
            break;
        case 12:
            text = 511;
            break;
        case 13:
            text = 512;
            break;
        case 14:
            text = 513;
            break;
        case 15:
            text = 514;
            break;
        case 16:
            text = 515;
            break;
        case 17:
            here = GetPlayerRoom();
            text = 516;
            if (here == 17) text = 0;
            break;
        case 18:
            text = 517;
            break;
        case 19:
            text = 518;
            break;
        case 20:
            here = GetPlayerRoom();
            text = 519;
            if (here == 20) text = 0;
            break;
        case 21:
            text = 520;
            break;
        case 22:
            text = 521;
            break;
        case 23:
            text = 522;
            break;
        case 24:
            text = 523;
            break;
        case 25:
            text = 524;
            break;
    }
    return text;
}
