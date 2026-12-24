#include "global.h"

extern u32 demo_cyber_end_setup_2;

void SetUpCyberEndDemo2(void) {
    F_08007F58(&demo_cyber_end_setup_2, 18);
}
