// SPDX-License-Identifier: MIT
pragma solidity ^0.8.39;

contract ArraysTypes {
    uint[5] public arr2; // storage - стан смартконтракту
    uint[] arr6;
    uint[] arr8 = new uint[](3);
    uint[] arr9 = [uint(10), 20, 30];
    uint[] arr10 = uint[3]([uint(10), 20, 30]);
    uint[] arr11;

    event LogUint8Arr(uint8[3]);
    event LogUintArr(uint[5]);
    event LogUintDinamyc(uint[]);

    constructor() {
        // Масиви статичні і динамічні

        // Статичні масиви:
        uint8[3] memory arr1;
        arr1[0] = 12;
        emit LogUint8Arr(arr1);
        arr2[0] = 10;
        uint[5] storage arr3 = arr2;
        arr3[1] = 20;
        emit LogUintArr(arr2);
        // Iніціалізація статичного масиву при створенні
        // Solidity автоматично підбирає найменший тип даних масиву
        // При ініціалізації.
        // Щоб встановити потрібний тип в ініціалізуючому масиві
        // можна зробити перетворення типу, для одного з елементів.
        uint[3] memory arr4 = [uint(10), 20, 30];

        //Динамічні масиви:
        uint[] memory arr5;
        // arr5[0]=12;
        // arr5.push();
        emit LogUintDinamyc(arr5);
        arr6.push(10);
        arr6.pop();
        // arr6.push();
        // push додає новий елемент в динамічний масив
        // повертає посилання на доданий елемент
        // можнна присвояти значення по триманому посиланню
        arr6.push() = 100;
        // delete встановлює дефолтне значення в певний позиції
        delete arr6[0];
        emit LogUintDinamyc(arr6);
        //
        uint[] memory arr7 = new uint[](3);
        // arr7.push(10);
        // arr7.pop();
        emit LogUintDinamyc(arr7);
        arr9.push(40);
        emit LogUintDinamyc(arr9);
        arr11 = new uint[](3);
        arr11 = [uint(111), 222];
        emit LogUintDinamyc(arr11);
        arr11 = arr7;
        emit LogUintDinamyc(arr7);
        uint[] storage arr12 = arr11;
        arr12.push(333);
        // Заборонено присвоювати динамічний тип memory
        // в посилання storage
        // uint[] storage arr13 = arr7;
        //
        uint8[5] memory arr14 = [10, 20, 30];
        for (uint i = 0; i < arr14.length; i++) {
            emit LogUint(arr14[i]);
            unchecked{
                i++;
            }
        }
    }
    event LogUint(uint);
}