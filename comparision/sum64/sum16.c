#include <stdint.h>


int64_t sum16(int64_t *values) {
	int64_t total = 0;

	for (int i = 0; i < 16; i++) {
		total += values[i];
	}

	return total;
}
