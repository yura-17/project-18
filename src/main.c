
#include "kernel.h"
#include "types.h"

int run = 1;

int main()
{
	int* framebuffer = (int*) 0xFD000000;
	while (run) {
	for (int i = 0; i < (640*480); i++)
	{
		framebuffer[i] = 0xFFFFFFFF;

	}
	}

	while (1)
	{
	}

	return 0;
}
