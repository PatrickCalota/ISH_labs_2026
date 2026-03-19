// SPDX-License-Identifier: BSD-3-Clause

#include <stdio.h>

#include "vector_max.h"

int vector_max(int *v, int len)
{
	int max = v[0];
	unsigned int i = 1;

while_label:
	if (i < len) {
	  goto cond_label;
	} else {
	   goto return_label;
	}

cond_label:
        if (max < v[i])
          max = v[i];
        i ++;
        goto while_label;

return_label:
	return max;
}
