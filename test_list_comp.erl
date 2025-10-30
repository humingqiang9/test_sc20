-module(test_list_comp).
-export([generate_and_save/0, generate_sequence/0]).

generate_sequence() ->
    % Generate a sequence using list comprehension (list comprehension in Erlang is called LC)
    % For example, generating squares of numbers from 1 to 10
    [X * X || X <- lists:seq(1, 10)].

% Function to generate a random filename
random_filename() ->
    % Get current time for randomness
    {MegaSecs, Secs, MicroSecs} = os:timestamp(),
    % Create a filename based on timestamp
    Filename = io_lib:format("sequence_~p_~p_~p.txt", [MegaSecs, Secs, MicroSecs]),
    lists:flatten(Filename).

generate_and_save() ->
    % Generate the sequence
    Sequence = generate_sequence(),
    
    % Convert the sequence to string format
    SequenceStr = io_lib:format("~p~n", [Sequence]),
    
    % Generate a random filename
    Filename = random_filename(),
    
    % Write the sequence to the file
    case file:write_file(Filename, SequenceStr) of
        ok ->
            io:format("Sequence ~p saved to file: ~s~n", [Sequence, Filename]);
        {error, Reason} ->
            io:format("Error writing file ~s: ~p~n", [Filename, Reason])
    end.