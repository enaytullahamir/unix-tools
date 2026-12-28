/*Written by - Md Enaytullah Amir
 *what it does like you can read any file without opening it like it will print contents of file to your screen.
 yeah thats it !!
 * */

#include <stdio.h>
#include <stdlib.h>

int main (int argc , char *argv[]) {
    if (argc <= 1) {
        fprintf(stderr, "usage: %s file\n", argv[0]);
          return EXIT_FAILURE;
      }
   const char *filename = argv[1];

    FILE *ptr;
    char buffer[256];



    ptr = fopen(filename , "r");

    if (ptr == NULL){
            printf("sorry enter a valid name.\n");
            return 1;
    }
         printf ("=========================contents of %s===========================\n", filename);

         while (fgets(buffer, sizeof (buffer), ptr) != NULL){
                    printf ("%s", buffer);
         }
         fclose(ptr);

         return 0;
}
