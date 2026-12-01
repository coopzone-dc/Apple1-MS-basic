for i in bios; do

echo $i
ca65 $i.s -o $i.o &&
ld65 -C $i.cfg $i.o -o $i.bin -Ln $i.lbl

done

