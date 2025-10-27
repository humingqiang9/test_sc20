-module(gen_server_state_manager_a3cae171bbf9b6c5).
-behaviour(gen_server).

%% API
-export([start_link/0, start_link/1, get_state/1, update_state/2, delete_key/2, stop/1]).

%% gen_server callbacks
-export([init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).

-record(state, {data = #{}}).

%%%===================================================================
%%% API
%%%===================================================================

start_link() ->
    gen_server:start_link(?MODULE, [], []).

start_link(Args) ->
    gen_server:start_link(?MODULE, Args, []).

get_state(Pid) ->
    gen_server:call(Pid, get_state).

update_state(Pid, NewData) ->
    gen_server:call(Pid, {update_state, NewData}).

delete_key(Pid, Key) ->
    gen_server:call(Pid, {delete_key, Key}).

stop(Pid) ->
    gen_server:stop(Pid).

%%%===================================================================
%%% gen_server callbacks
%%%===================================================================

init([]) ->
    {ok, #state{}}.

handle_call(get_state, _From, State) ->
    {reply, State#state.data, State};
handle_call({update_state, NewData}, _From, State) ->
    NewState = State#state{data = NewData},
    {reply, ok, NewState};
handle_call({delete_key, Key}, _From, State) ->
    NewData = maps:remove(Key, State#state.data),
    NewState = State#state{data = NewData},
    {reply, ok, NewState};
handle_call(_Request, _From, State) ->
    {reply, {error, unknown_request}, State}.

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.

%%%===================================================================
%%% Example usage:
%%% {ok, Pid} = gen_server_state_manager_a3cae171bbf9b6c5:start_link().
%%% gen_server_state_manager_a3cae171bbf9b6c5:update_state(Pid, #{name => "test", count => 42}).
%%% Data = gen_server_state_manager_a3cae171bbf9b6c5:get_state(Pid).
%%% gen_server_state_manager_a3cae171bbf9b6c5:stop(Pid).
%%%===================================================================