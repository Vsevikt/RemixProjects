// SPDX-License-Identifier: MIT
pragma solidity ^0.8.39;

contract DzContract {
    event LogUint(uint);
    event LogInt(int);
    
    constructor() {
        uint u = 10; //uint256
        u = 1e77;
        emit LogUint(u);
        uint256 u256 = 1_000;
        u256 = 1e9;
        u256 = 1e18;
        // uint256 = uint = 256 бітів
        // 1 байт = 8 бітів 2^8 = 256 комб, Значення 0...255
        // Формула кількості комбінацій: Кількість Біт ^ 2
        uint8 u8;
        uint16 u16; // 65 536 значень
        uint24 u24; // 16 777 216
        uint32 u32;
        uint120 u120; // 1.3e36
        //INT   
        int i; // int256 = 2^256 = 1e77 кобінацій
        int256 i256;
        i = 1e77 / 2;
        int8 i8 = 127; // 2^8біт = 256 кобінацій = -128...-1 0...127
        i8 = -128;
        i8 = 0x0;
        emit LogInt(18);
        u8 = 0xFF; //255 = 0xFF =
        // 0...9 A...F // 0xF0 = 16
        // 0xFFFFFF
        u24 = 0xFFFFFF;
        u16 = u8;
        u16 = 258;
        u8 = uint8(u16); //Переповнення, немає захисту
        emit LogUint(u8);
        u8 = 255;
        unchecked {
            u8 += 1;
        }
        bool b = true;
    }
}