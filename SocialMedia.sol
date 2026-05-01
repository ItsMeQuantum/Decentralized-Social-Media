// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract SocialMedia {

    uint256 public postCount;

    struct Post {
        uint256 id;
        address author;
        string content;
        uint256 tipAmount;
    }

    mapping(uint256 => Post) public posts;

    event PostCreated(
        uint256 id,
        address author,
        string content,
        uint256 tipAmount
    );

    event PostTipped(
        uint256 id,
        address author,
        uint256 tipAmount
    );
