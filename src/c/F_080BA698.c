#include "global.h"
#include "structs/Tutorial.h"

void F_080BA5FC(u16 duelist, u32 expression);
void F_080BA36C(void);
void F_080BA538(void);

void F_080BA698(u16 duelist, void *unk) {
    Tutorial.unk_2_1 = (Tutorial.unk_2_1 & 0xF7F) | 0x80;
    Tutorial.unk_2_1 = (Tutorial.unk_2_1 & 0xF80) | (duelist & 0x7F);
    F_080BA5FC(duelist, 0);
    F_080BA36C();
    F_080BA538();
    Tutorial.hand_step = 0;
    Tutorial.running = 1;
    Tutorial.unk_C = unk;
}
