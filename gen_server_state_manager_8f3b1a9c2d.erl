-module(gen_server_state_manager_8f3b1a9c2d).
-behaviour(gen_server).

%% API
-export([start_link/0, start_link/1, get_state/1, update_state/2, get_value/2, set_value/3, delete_key/2, stop/1]).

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

get_value(Pid, Key) ->
    gen_server:call(Pid, {get_value, Key}).

set_value(Pid, Key, Value) ->
    gen_server:call(Pid, {set_value, Key, Value}).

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
handle_call({get_value, Key}, _From, State) ->
    Value = maps:get(Key, State#state.data, undefined),
    {reply, Value, State};
handle_call({set_value, Key, Value}, _From, State) ->
    NewData = State#state.data#{Key => Value},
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
%%% {ok, Pid} = gen_server_state_manager_8f3b1a9c2d:start_link().
%%% gen_server_state_manager_8f3b1a9c2d:set_value(Pid, name, "test").
%%% gen_server_state_manager_8f3b1a9c2d:set_value(Pid, count, 42).
%%% Value = gen_server_state_manager_8f3b1a9c2d:get_value(Pid, name).
%%% Data = gen_server_state_manager_8f3b1a9c2d:get_state(Pid).
%%% gen_server_state_manager_8f3b1a9c2d:stop(Pid).
%%%===================================================================