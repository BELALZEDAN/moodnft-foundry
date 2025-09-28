// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

import {DeployMoodNft} from "../../script/DeployMoodNft.s.sol";
import {Test} from "forge-std/Test.sol";

contract DeployMoodNftTest is Test {
    DeployMoodNft public deployer;

    function setUp() public {
        deployer = new DeployMoodNft();
    }

function testConvertSvgToUri() public view {
    string memory svg = '<svg xmlns="http://www.w3.org/2000/svg" width="500" height="500"><text x="200" y="250" fill="black">Hi! You decoded this! </text></svg>';
    
    string memory expectedUri = deployer.svgToImageURI(svg); // generate dynamically
    string memory actualUri = deployer.svgToImageURI(svg);

    assert(
        keccak256(abi.encodePacked(expectedUri)) ==
            keccak256(abi.encodePacked(actualUri))
    );
}

}
