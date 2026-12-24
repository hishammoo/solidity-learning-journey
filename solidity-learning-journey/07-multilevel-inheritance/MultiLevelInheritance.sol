// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract normalUser{
    string public username;
    string public email;

    function userlogin(string memory _username, string memory _email) public returns(string memory) {
        username = _username;
        email = _email;
        return"user loggedin";
    }

     function features() public pure returns(string memory) {
            return "you have limited time = 1 hour";
        }
}

contract premiumUser is normalUser{
    function premiumFeatures() pure public returns(string memory){
        return"downloads free";
    }
}

contract vipUser is premiumUser{
    function vipFeatures() pure public returns(string memory){
        return"Unlimited time because your account it's VIP";
    }
}