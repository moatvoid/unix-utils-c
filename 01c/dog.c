// Dog program, Similar to cat (Now you get it..)

// I guess keep printing tell the EOF (if its a file) or print directly if its a
// text args.

// For open() POSIX
#include <fcntl.h>
#include <unistd.h>
#include <stdio.h>
#include <stdlib.h>
#include <stdbool.h>

int main(int argc, char *argv[]) {
    if(argc <2) return  EXIT_FAILURE;

int fdescriptor = open(argv[1], O_RDONLY);
  if (fdescriptor == -1)
    return  EXIT_FAILURE;

  char buf[4096];
    while(true){
        ssize_t n_read = read(fdescriptor,  buf, sizeof(buf));

            if(n_read==-1) {close(fdescriptor); return  EXIT_FAILURE;}
            else if(n_read==0){close(fdescriptor); return 0;}
            else {
                if (write(1, buf, n_read) != n_read) {
                    close(fdescriptor);
                    return EXIT_FAILURE;
                }
            }
    }
return 0;
}
