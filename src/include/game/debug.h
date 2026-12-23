#ifndef GAME_DEBUG_H
#define GAME_DEBUG_H

void AgbAssert(const char *file, u32 line, const char *expression, u32 stop);
void DebugPrintf(const char *format, ...);

#endif
