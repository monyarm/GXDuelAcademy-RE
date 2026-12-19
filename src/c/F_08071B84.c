#include "global.h"
#include "structs/Duelist.h"

extern u32 UnkRam_0201A664;

void F_08071B84(void) {
    LoadDataInWordChuncks(&Duelist, &UnkRam_0201A664, 22060);
}
