// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {EIP191} from "../src/EIP191.sol";

contract EIP191Test is Test {
    EIP191 eip191;

    uint256 privateKey = 0xA11CE;
    address signer;

    function setUp() public {
        eip191 = new EIP191();
        signer = vm.addr(privateKey);
    }

    function testGetMessageHash() public view {
        bytes32 expected = keccak256(abi.encodePacked("Hello Ethereum"));

        assertEq(eip191.getMessageHash("Hello Ethereum"), expected);
    }

    function testGetEthSignedMessageHash() public view {
        bytes32 messageHash = keccak256(abi.encodePacked("Hello Ethereum"));

        bytes32 expected = keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", messageHash));

        assertEq(eip191.getEthSignedMessageHash(messageHash), expected);
    }

    function testRecoverSigner() public view {
        bytes32 messageHash = eip191.getMessageHash("Hello Ethereum");
        bytes32 ethSignedHash = eip191.getEthSignedMessageHash(messageHash);

        (uint8 v, bytes32 r, bytes32 s) = vm.sign(privateKey, ethSignedHash);

        address recovered = eip191.recoverSigner(ethSignedHash, v, r, s);

        assertEq(recovered, signer);
    }

    function testRecoverSignerInvalidV() public {
        vm.expectRevert("Invalid v value");
        eip191.recoverSigner(bytes32(0), 0, bytes32(0), bytes32(0));
    }

    function testRecoverSignerInvalidS() public {
        bytes32 invalidS = bytes32(uint256(0x7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF5D576E7357A4501DDFE92F46681B20A1) + 1);

        vm.expectRevert("Invalid s value");
        eip191.recoverSigner(bytes32(0), 27, bytes32(0), invalidS);
    }

    function testRecoverSignerInvalidSignature() public {
        vm.expectRevert("Invalid signature");
        eip191.recoverSigner(bytes32(0), 27, bytes32(0), bytes32(0));
    }

    function testSignatureFailsWhenMessageIsChanged() public {
        bytes32 originalHash = eip191.getMessageHash("Hello Ethereum");
        bytes32 originalEthHash = eip191.getEthSignedMessageHash(originalHash);

        (uint8 v, bytes32 r, bytes32 sigS) = vm.sign(privateKey, originalEthHash);

        // Change one word in the original message
        bytes32 changedHash = eip191.getMessageHash("Hello Blockchain");
        bytes32 changedEthHash = eip191.getEthSignedMessageHash(changedHash);

        address recovered = eip191.recoverSigner(changedEthHash, v, r, sigS);

        // The original signature must not verify as the original signer
        assertNotEq(recovered, signer);
    }

}
