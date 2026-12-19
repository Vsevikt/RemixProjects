// SPDX-License-Identifier: MIT
pragma solidity ^0.8.39;

contract SolidityFundamentals {
    event LogVariable(string name, uint value);
    event LogIntVariable(string name, int value);
    event LogGasPrice(uint gasPrice);
    event LogEtherUnits(string name, uint value);

    constructor() {
        uint8 catAge = 3;
        uint16 u16 = 500;
        uint24 u24 = 100_000;
        uint32 u32 = 1_000_000;

        emit LogVariable("catAge", catAge);
        emit LogVariable("u16", u16);
        emit LogVariable("u24", u24);
        emit LogVariable("u32", u32);

        int16 temperature = 50;
        uint24 usersCount = 1_000_000;
        uint96 tokenBalance = 10**27;
        uint8 userAge = 80;
        int8 rating = 50;

        emit LogIntVariable("temperature", temperature);
        emit LogVariable("usersCount", usersCount);
        emit LogVariable("tokenBalance", tokenBalance);
        emit LogVariable("userAge", userAge);
        emit LogIntVariable("rating", rating);

        emit LogEtherUnits("wei", 1 wei);
        emit LogEtherUnits("gwei", 1 gwei);
        emit LogEtherUnits("ether", 1 ether);

        emit LogGasPrice(tx.gasprice);
    }
}