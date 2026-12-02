.globl unused,ext,entry
.text
entry: mov $ext+2,ext+4
mov 1234,2f
br 2f
.byte 1,2,3
.even
2: target+2
..; entry-target
mov ext-4(r1),*entry
clr *ext
entry+2
