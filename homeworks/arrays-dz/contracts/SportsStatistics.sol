// SPDX-License-Identifier: MIT
pragma solidity ^0.8.39;

contract SportsStatistics {
    uint[5][3] public scores;
    uint[][] public trainingResults;

    event LogStatistics(uint team, uint matchNumber, uint score);
    event LogTrainingResults(uint athlete, uint exercise, uint result);

    event LogTotalTeamScores(uint total);
    event LogTotalTrainingScores(uint total);

    constructor() {
        // scores
        scores[0] = [10, 15, 20, 12, 18];
        scores[1] = [14, 11, 17, 19, 13];
        scores[2] = [8, 16, 21, 14, 20];

        // change score
        scores[0][0] = 25;

        for (uint i = 0; i < 3;) {
            for (uint j = 0; j < 5;) {
                emit LogStatistics(i + 1, j + 1, scores[i][j]);

                unchecked {
                    j++;
                }
            }

            unchecked {
                i++;
            }
        }

        // sportsmans
        trainingResults.push([10, 15, 20]);
        trainingResults.push([12, 18]);
        trainingResults.push([8, 14, 19, 22]);

        // new sportsman
        trainingResults.push([25, 30, 28, 35]);

        for (uint i = 0; i < trainingResults.length;) {
            for (uint j = 0; j < trainingResults[i].length;) {
                emit LogTrainingResults(i + 1, j + 1, trainingResults[i][j]);

                unchecked {
                    j++;
                }
            }

            unchecked {
                i++;
            }
        }

        // total sum of all team
        uint totalTeamScores = 0;

        for (uint i = 0; i < 3;) {
            for (uint j = 0; j < 5;) {
                totalTeamScores += scores[i][j];

                unchecked {
                    j++;
                }
            }

            unchecked {
                i++;
            }
        }

        emit LogTotalTeamScores(totalTeamScores);

        // total sum of all sportsmans
        uint totalTrainingScores = 0;

        for (uint i = 0; i < trainingResults.length;) {
            for (uint j = 0; j < trainingResults[i].length;) {
                totalTrainingScores += trainingResults[i][j];

                unchecked {
                    j++;
                }
            }

            unchecked {
                i++;
            }
        }

        emit LogTotalTrainingScores(totalTrainingScores);
    }
}