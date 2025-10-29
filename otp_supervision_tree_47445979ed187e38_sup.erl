%% Supervisor module for the OTP supervision tree

-module(otp_supervision_tree_47445979ed187e38_sup).
-behaviour(supervisor).

%% API
-export([start_link/0]).

%% Supervisor callbacks
-export([init/1]).

%% Helper macro for declaring children
-define(CHILD(I, Type), {I, {I, start_link, []}, permanent, 5000, Type, [I]}).

%%====================================================================
%% API functions
%%====================================================================

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

%%====================================================================
%% Supervisor callbacks
%%====================================================================

init([]) ->
    SupFlags = #{strategy => one_for_one,
                 intensity => 1,
                 period => 5},
    
    ChildSpecs = [
        #{id => worker1,
          start => {otp_supervision_tree_47445979ed187e38_worker, start_link, []},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [otp_supervision_tree_47445979ed187e38_worker]},
        #{id => worker2,
          start => {otp_supervision_tree_47445979ed187e38_worker, start_link, []},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [otp_supervision_tree_47445979ed187e38_worker]}
    ],
    {ok, {SupFlags, ChildSpecs}}.

%%====================================================================
%% Internal functions
%%====================================================================