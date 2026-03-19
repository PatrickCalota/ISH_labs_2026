// SPDX-License-Identifier: BSD-3-Clause

#include <stdio.h>

#include "binary_search.h"

int binary_search(int *v, int len, int dest)
{
	int low = 0, high = len - 1;
	int mid; int ret = -1;

while_label:
	if (low <= high) {
	  mid = low + (high - low) / 2;
	  goto check_label;  
	} 
	goto ret_label;    



check_label:
	if (v[mid] == dest) {
	  ret = mid;
	  goto ret_label;
	} 
	if (v[mid] < dest) {
	    low = mid + 1;
            goto while_label;
	}  
       	high = mid - 1;
	goto while_label;
ret_label:
	return ret;
}
