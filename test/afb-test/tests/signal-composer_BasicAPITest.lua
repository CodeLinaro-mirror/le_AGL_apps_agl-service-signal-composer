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

_AFT.testVerb("signal_composer_BasicAPITest_subscribe","signal-composer","subscribe",{ event = "longitude"},nil,
    function()
        _AFT.callVerb("signal-composer","unsubscribe",{ event = "longitude"})
    end);
_AFT.testVerb("signal_composer_BasicAPITest_unsubscribe","signal-composer","unsubscribe",{ event = "heading"},nil,
    function()
        _AFT.callVerb("signal-composer","subscribe",{ event = "heading"})
    end);

_AFT.testVerb("signal_composer_BasicAPITest_getNoFilter","signal-composer","get",{signal= "fuel_level"});
_AFT.testVerb("signal_composer_BasicAPITest_getFilterAvg","signal-composer","get",{signal= "odometer", options= {average= 10}});
_AFT.testVerb("signal_composer_BasicAPITest_getFilterMin","signal-composer","get",{signal= "latitude", options= {minimum= 10}});
_AFT.testVerb("signal_composer_BasicAPITest_getFilterMax","signal-composer","get",{signal= "vehicle_speed", options= {maximum= 10}});

_AFT.testVerb("signal_composer_BasicAPITest_list","signal-composer","list");

_AFT.exitAtEnd();