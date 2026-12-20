:- initialization(main).

main :-
    write('Enter a list of integers in the format [x,y,z,...]: '),
    read(Numbers),
    recursive_sum(Numbers, Sum),
    write('Sum = '),
    write(Sum),
    nl.

recursive_sum([], 0).
recursive_sum([Head|Tail], Sum) :-
    recursive_sum(Tail, TailSum),
    Sum is Head + TailSum.