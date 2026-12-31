        AREA    MY_CODE, CODE, READONLY

        IMPORT  init_products
        EXPORT  main

main
        BL      init_products

stop
        B       stop

        END