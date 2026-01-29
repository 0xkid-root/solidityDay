// SPDX-License-Identifier: MIT
pragma solidity ^0.8.25;

contract Bank{


    // event

    event DepositSuccesfull(address indexed account,uint256 amount);
    event WithdrawSuccesfull(address indexed account,uint256 amount);

    // error

    error depositMismatch();
    error amountCannotBeZero();
    error insufficientFunds();
    error withdrawFailed();
    error AccountNotFound();

    mapping(address=>uint256) public accountBalances; 

    function deposit(uint256 amount) public payable{
        if(amount <0){
            revert amountCannotBeZero();
        }

        if(amount !=msg.value){
            revert depositMismatch();
        }
        accountBalances[msg.sender] +=amount;
       emit  DepositSuccesfull(msg.sender,amount);


    }
    function withdraw(uint256 amount) public{

        if(accountBalances[msg.sender]<amount){
            revert insufficientFunds();
        }
        accountBalances[msg.sender] -=amount;
        if(accountBalances[msg.sender]==0){
            delete accountBalances[msg.sender];
        }
        (bool success,)=msg.sender.call{value:amount}("");
        if(!success){
            revert withdrawFailed();
        }
        emit WithdrawSuccesfull(msg.sender,amount);


    }

    function checkBalance(address user) public view returns(uint256){
        if(accountBalances[user] ==0){
            revert AccountNotFound();
        }

        return accountBalances[user];

    }


}