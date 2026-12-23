#ifndef GAME_DEBUG_H
#define GAME_DEBUG_H

void AgbAssert(const char *file, u32 line, const char *expression, u32 stop);
/* an assertion of the constant 0: `file` is the label of the source's name, followed by the "0" */
#define ASSERT_FAILED(file, line) AgbAssert(file, line, file##_1, 1)
void DebugPrintf(const char *format, ...);

#endif
