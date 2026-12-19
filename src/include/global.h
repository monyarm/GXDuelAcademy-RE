#ifndef GLOBAL_H
#define GLOBAL_H

/* Types and hardware names only: a C file includes the RAM struct headers it uses
   (structs/<Name>.h; src/include/ram.h has them all), so a header edit rebuilds only its
   users. */

typedef unsigned char u8;
typedef unsigned short u16;
typedef unsigned int u32;
typedef signed char s8;
typedef signed short s16;
typedef signed int s32;

#define NULL ((void *)0)

#include "gba/gba.h"
#include "gba/syscall.h"

#endif
