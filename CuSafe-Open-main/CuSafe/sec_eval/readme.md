1. double_free1:
    - alloc ptr1
    - free ptr1
    - alloc ptr2
    - free ptr1
    - *ptr1

2. double_free2:
    - alloc ptr1[5000]
    - free ptr1[rand]
    - alloc ptr2[5000]
    - free ptr1[rand]
    - ptr1[rand]

3. double_free3:
    - same as double_free2
    - except it uses a copied_ptr=*ptr[rand] to dereference

4. double_free4:
    - alloc ptr1
    - free ptr1
    - free ptr1
    - *ptr1

5. invalid_free1:
    - ptr = 0x123458
    - *ptr

6. invalid_free2:
    - alloc struct1 { int a; float *b; }
    - alloc struct1.b
    - struct1.b += rand
    - free struct1.b

7. global1:
    - alloc ptr1[10]
    - ptr[11]

8. global2:
    - alloc ptr1[0x200], ptr2[0x200] // they are adjacent
    - ptr1[0x204]

9. global3:
    - alloc ptr1[1025] // 1024 + 1
    - ptr1[1028]

10. global4:
    - alloc ptr1[0x200] ptr2[0x200] ptr3[0x200]
    - ptr1[0x400] // ptr1 -> ptr3 overflow

11. uaf1:
    - alloc ptr1
    - free ptr1
    - *ptr1

12. uaf2:
    - alloc ptr1
    - free ptr1
    - alloc ptr2
    - *ptr1

13. uaf3:
    - alloc ptr1
    - free ptr1
    - alloc ptr2[10000]
    - *ptr1

14. uaf4:
    - alloc ptr1[10000]
    - free ptr1[rand]
    - ptr1[rand]

15. uaf5:
    - alloc ptr1
    - free ptr1
    - alloc ptr2[5]
    - *ptr1

16. uaf6:
    - same as uaf5 except allocating ptr2[100]

16. uaf7:
    - same as uaf1 except using copied_ptr

17. uaf8:
    - same as uaf6 except allocating ptr[10000] and using copied_ptr

18. uas1:
    - creates a ptr1 in funcA, return ptr1
    - *ptr1

19. uas2:
    - same as uas1 except funcA recurses 4 times before returning

20. uas3:
    - same as uas1 except funcA recurses 7 times before returning

21. uas4:
    - same as uas3 except it returns at 3rd recursion instead of all the way down

22. local1:
    - local ptr1[11]
    - ptr1[11] // off-by-one

23. local2:
    - local ptr1[11] ptr2[11] // they are adjacent
    - ptr1[11]

24. local3:
    - outer ptr1[11] // @ func outer
    - inner ptr1[11] // @ func inner
    - OOB ptr = inner ptr1 + off
    - *OOB

25. local4:
    - same as local1 with a buffer size of 16384

26. local5:
    - same as local2 with a buffer size of 16384

27. local6:
    - same as local3 with a buffer size of 16384

28. local7:
    - same as local2 with three buffers + non-adjacent

29. local8:
    - same as local3 with three function + non-adjacent

30. shared1:
    - same as local1 but with __shared__ annotation

31. shared2:
    - same as local5 but with __shared__ annotation

32. shared3:
    - same as local7 but with __shared__ annotation
