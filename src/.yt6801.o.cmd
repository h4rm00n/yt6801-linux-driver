savedcmd_yt6801.o := ld -m elf_x86_64 -z noexecstack --no-warn-rwx-segments   -r -o yt6801.o @yt6801.mod  ; /usr/src/kernels/6.15.9-201.fc42.x86_64/tools/objtool/objtool --hacks=jump_label --hacks=noinstr --hacks=skylake --ibt --orc --retpoline --rethunk --sls --static-call --uaccess --prefix=16  --link  --module yt6801.o

yt6801.o: $(wildcard /usr/src/kernels/6.15.9-201.fc42.x86_64/tools/objtool/objtool)
