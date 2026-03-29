// SPDX-License-Identifier: BSD-3-Clause

#include <stdio.h>
#include <string.h>
#include <stdlib.h>

#include "find_max.h"

void *find_max(void *arr, int n, size_t element_size,
				int (*compare)(const void *, const void *))
{
	char *ptr_mx = (char *)arr;
	for (int i = 1; i < n; i++) {
        	if (compare(ptr_mx, arr + i * element_size) < 0)
			ptr_mx = arr + i * element_size;
	}
	return (void *)ptr_mx;
}

int compare(const void *a, const void *b)
{
	int first = *(const int *)a;
	int second = *(const int *)b;
	if (first < second) return -1;
	if (first > second) return 1;
	return 0;
}
