..=40014
pad=zero
pad:
zero=0
text=msg
mov $1,r0
sys 4.;text;3.
sys 1.
msg:<OK\n>
.byte pad
.even
