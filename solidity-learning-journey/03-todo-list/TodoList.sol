// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/*
Todo List Contract:
- add tasks
- mark them complete
- toggle their status
- count the tasks
*/

contract TodoList{

struct Task{
    uint id;
    string title;
    bool completed;
}

Task[] tasks;
uint256 public completedCount = 0;

function addTask(uint id, string memory title) public {
    Task memory newtask;
    newtask.id = id;
    newtask.title = title;

    tasks.push(newtask);
}

function markComplete(uint index) public {
   if (tasks[index].completed == false) { // or-> !tasks[index].completed
        tasks[index].completed = true;
        completedCount++;
    }
}


 function toggleTask(uint index) public  {
    if (tasks[index].completed == true) {
        tasks[index].completed = false;
        completedCount--;
    }else {
        tasks[index].completed = true;
        completedCount++;
    }
}

function getTasksCount() public view returns (uint) {
        return tasks.length;
    }

}