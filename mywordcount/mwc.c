#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define SIZE 1024


int main(int argc, char *argv[]) {
    if (argc != 2) {
        fprintf(stderr, "usage: %s file\n", argv[0]);
        return EXIT_FAILURE;
    }
    const char *filename = argv[1];
    FILE *file;
    char buffer[SIZE + 1];
    char lastline = '\n';
    size_t bytes;
    int line = 0;


    file = fopen (filename, "r");

    if (file == NULL ){
             perror(filename);
            return EXIT_FAILURE;
                  
    }
    while ((bytes = fread(buffer, 1 , sizeof(buffer) - 1, file))){
            lastline = buffer[bytes - 1];
            for (char *c = buffer; (c = memchr(c , '\n', bytes - (c - buffer))); c++){
                    line++;
            }
        }
    if (lastline != '\n'){
        line++;
    }

    if(ferror(file)){
        perror(filename);
        fclose(file);
        return EXIT_FAILURE;
     }
    fclose(file);
    printf(" %d %s\n", line, filename );

    return 0;
        

}

