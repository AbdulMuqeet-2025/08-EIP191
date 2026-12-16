// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract EIP191 {
    function getMessageHash(string memory message) public pure returns (bytes32) {
        return keccak256(abi.encodePacked(message));
    }

    function getEthSignedMessageHash(bytes32 messageHash) public pure returns (bytes32) {
        return keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", messageHash));
    }

    function recoverSigner(bytes32 ethSignedMessageHash, uint8 v, bytes32 r, bytes32 s) public pure returns (address) {
        require(v == 27 || v == 28, "Invalid v value");
        require(uint256(s) <= 0x7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF5D576E7357A4501DDFE92F46681B20A0, "Invalid s value");

        address signer = ecrecover(ethSignedMessageHash, v, r, s);

        require(signer != address(0), "Invalid signature");

        return signer;
    }
}
