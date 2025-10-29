%% OTP Supervision Tree Example
%% This module demonstrates a complete OTP supervision tree structure

-module(otp_supervision_tree_47445979ed187e38).
-behaviour(application).

%% Application callbacks
-export([start/2, stop/1]).

%% API
-export([start_link/0]).

%%====================================================================
%% Application callbacks
%%====================================================================

start(_StartType, _StartArgs) ->
    otp_supervision_tree_47445979ed187e38_sup:start_link().

stop(_State) ->
    ok.

%%====================================================================
%% API
%%====================================================================

start_link() ->
    application:start(otp_supervision_tree_47445979ed187e38).

%%====================================================================
%% Internal functions
%%====================================================================