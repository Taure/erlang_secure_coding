-module(erlang_secure_coding_app_tests).

-include_lib("eunit/include/eunit.hrl").

prep_stop_outside_shutdown_test() ->
    ?assertEqual(state, erlang_secure_coding_app:prep_stop(state)).
