-module(threads_sum).
-export([main/1]).

main(_) ->
    Parent = self(),
    Ranges = [{1, 250}, {251, 500}, {501, 750}, {751, 1000}],
    [spawn(fun() -> Parent ! {done, sum_range(First, Last, 0)} end)
     || {First, Last} <- Ranges],
    Results = [receive {done, Value} -> Value end || _ <- Ranges],
    io:format("Sum from 1 to 1000 = ~p~n", [lists:sum(Results)]).

sum_range(Current, Last, Acc) when Current > Last ->
    Acc;
sum_range(Current, Last, Acc) ->
    sum_range(Current + 1, Last, Acc + Current).
