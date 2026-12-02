.text
.globl target
target: alias; ext; 2+ext
alias = 12
. = .+400
9: .byte 377
.even
br 9b
.byte 1
