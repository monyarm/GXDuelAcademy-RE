#include "global.h"

/* key bits matched against the input history by IsKonamiCodeEntered (WereKeysPressed), 10 used */
const u16 konami_code[14] = {KEY_UP,    KEY_UP,   KEY_DOWN,  KEY_DOWN, KEY_LEFT,
                             KEY_RIGHT, KEY_LEFT, KEY_RIGHT, KEY_B,    KEY_A};
