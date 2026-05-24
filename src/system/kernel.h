
#ifndef KERNEL_H
#define KERNEL_H

#include "types.h"

extern void read_sector(void* address, uint_32 lba_addr, uint_32 size);

#endif

