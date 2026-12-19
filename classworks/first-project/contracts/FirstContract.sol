// SPDX-License-Identifier: MIT
pragma solidity ^0.8.39;

contract FirstContract {
    event LogStr(string);

    constructor() {
        //рядковий коментар
        /*
        блочний коментар, коментар в рядку
        */
        emit LogStr("Hello Solidity");
    }
}