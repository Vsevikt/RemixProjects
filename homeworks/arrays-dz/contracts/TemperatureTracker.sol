// SPDX-License-Identifier: MIT
pragma solidity ^0.8.39;

contract TemperatureTracker {
    int[7] temperature;
    bool[] temperatureBool;

    event LogTemperature(int[7]);
    event LogTemperatureBool(bool[]);
    event LogAverageTemperature(int);
    event LogCountHotDaysTemperature(uint);
    
    constructor() {
        temperature[0] = -22;
        temperature[1] = -14;
        temperature[2] = 8;
        temperature[3] = -18;
        temperature[4] = 30;
        temperature[5] = 27;
        temperature[6] = -2;

        temperature[2] = 40;
        
        // result temperature
        for (uint i = 0; i < temperature.length;) {
            temperatureBool.push(temperature[i] > 20);

            unchecked {
                i++;
            }
        }

        emit LogTemperature(temperature);
        emit LogTemperatureBool(temperatureBool);

        // average
        int sum = 0;

        for (uint i = 0; i < temperature.length;) {
            sum += temperature[i];

            unchecked {
                i++;
            }
        }

        int average = sum / int(temperature.length);

        emit LogAverageTemperature(average);

        // count more than normal
        uint count = 0;

        for (uint i = 0; i < temperature.length;) {
            if (temperature[i] > 20) {
                count++;
            }

            unchecked {
                i++;
            }
        }

        emit LogCountHotDaysTemperature(count);
    }
}