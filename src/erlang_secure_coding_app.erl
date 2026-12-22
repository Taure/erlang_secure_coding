-module(erlang_secure_coding_app).
-behaviour(application).

-export([start/2, prep_stop/1, stop/1]).

start(_StartType, _StartArgs) ->
    esc_progress:init(),
    erlang_secure_coding_sup:start_link().

%% OTP stops erlang_secure_coding before nova, so without this its tree is gone while
%% Nova still accepts requests. Only on node shutdown: `nova:drain/0` leaves the
%% listeners stopped, which would break a suite that stops and restarts
%% erlang_secure_coding.
-spec prep_stop(term()) -> term().
prep_stop(State) ->
    case init:get_status() of
        {stopping, _} -> ok = nova:drain();
        _ -> ok
    end,
    State.

stop(_State) ->
    ok.
