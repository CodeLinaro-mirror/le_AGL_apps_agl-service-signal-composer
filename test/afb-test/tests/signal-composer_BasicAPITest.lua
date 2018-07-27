 --[[
    Copyright (C) 2018 "IoT.bzh"
    Author Clément Malléjac <clementmallejac@gmail.com>

    Licensed under the Apache License, Version 2.0 (the "License");
    you may not use this file except in compliance with the License.
    You may obtain a copy of the License at

      http://www.apache.org/licenses/LICENSE-2.0

    Unless required by applicable law or agreed to in writing, software
    distributed under the License is distributed on an "AS IS" BASIS,
    WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
    See the License for the specific language governing permissions and
    limitations under the License.


    NOTE: strict mode: every global variables should be prefixed by '_'
--]]


_AFT.testVerbStatusSuccess("signal_composer_BasicAPITest_list","signal-composer","list", {});

_AFT.testVerbStatusSuccess("signal_composer_BasicAPITest_subscribe","signal-composer","subscribe",{ signal = "longitude"},nil,
    function()
        _AFT.callVerb("signal-composer","unsubscribe",{ signal = "longitude"})
    end);

_AFT.testVerbStatusSuccess("signal_composer_BasicAPITest_unsubscribe","signal-composer","unsubscribe",{ signal = "heading"},
    function()
        _AFT.callVerb("signal-composer","subscribe",{ signal = "heading"})
    end, nil);

_AFT.testVerbStatusSuccess("signal_composer_BasicAPITest_doubleUnsubscribe","signal-composer","unsubscribe",{ signal = "latitude"},
    function()
        _AFT.callVerb("signal-composer","unsubscribe",{ signal = "latitude"})
    end,nil);

_AFT.testVerbStatusSuccess("signal_composer_BasicAPITest_getNoFilter","signal-composer","get",{signal= "fuel_level"});
_AFT.testVerbStatusSuccess("signal_composer_BasicAPITest_getFilterAvg","signal-composer","get",{signal= "odometer", options= {average= 10}});
_AFT.testVerbStatusSuccess("signal_composer_BasicAPITest_getFilterMin","signal-composer","get",{signal= "latitude", options= {minimum= 10}});
_AFT.testVerbStatusSuccess("signal_composer_BasicAPITest_getFilterMax","signal-composer","get",{signal= "vehicle_speed", options= {maximum= 10}});

-- Adding object
--_AFT.testVerbStatusSuccess("signal_composer_BasicAPITest_getFilterMax","signal-composer","addObjects",{file = "sig_test.json"});
--_AFT.testVerbStatusSuccess("signal_composer_BasicAPITest_getFilterMax","signal-composer","addObjects",{});

--





_AFT.testVerbStatusError("signal_composer_BasicAPITest_getNoFilterInvalidSignal","signal-composer","get",       {signal= "notAValidSignal"});
_AFT.testVerbStatusError("signal_composer_BasicAPITest_getFilterOptionInvalidValue","signal-composer","get",    {signal= "odometer", options= {average= -1}});
_AFT.testVerbStatusError("signal_composer_BasicAPITest_getFilterInvalid","signal-composer","get",               {signal= "latitude", options= {notValid= 10}});
_AFT.testVerbStatusError("signal_composer_BasicAPITest_getFilterInvalidFirstArgument","signal-composer","get",       {notValidAtAll= "vehicule_speed", options= {average= 10}});
_AFT.testVerbStatusError("signal_composer_BasicAPITest_getFilterInvalidSecondArgument","signal-composer","get",       {signal= "vehicule_speed", notValidAtAll= {average= 10}});

_AFT.exitAtEnd();