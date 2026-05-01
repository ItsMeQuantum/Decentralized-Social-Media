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


    function createPost(string memory _content) public {
            require(bytes(_content).length > 0, "Content cannot be empty");

            postCount++;

            posts[postCount] = Post({
                id: postCount,
                author: msg.sender,
                content: _content,
                tipAmount: 0
            });

            emit PostCreated(postCount, msg.sender, _content, 0);
        }

    
    function tipPost(uint256 _id) public payable {
        require(_id > 0 && _id <= postCount, "Invalid post");
        require(msg.value > 0, "Tip must be > 0");

        Post storage post = posts[_id];
        address payable author = payable(post.author);

    
        post.tipAmount += msg.value;

    
        (bool success, ) = author.call{value: msg.value}("");
        require(success, "Transfer failed");

        emit PostTipped(_id, author, msg.value);
    }




    function getPost(uint256 _id)
        public
        view
        returns (
            uint256,
            address,
            string memory,
            uint256
        )
    {
        require(_id > 0 && _id <= postCount, "Invalid post");

        Post memory p = posts[_id];
        return (p.id, p.author, p.content, p.tipAmount);
    }
}

