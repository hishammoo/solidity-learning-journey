// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Car {
   string public model;

   constructor(string memory _model){
        model = _model;
   }

   function getModel() view public returns(string memory) {
    return model;
   }

   function setModel(string memory _model) public {
    model = _model;
   }
}

contract TheFactory {
    
    Car[] public CarsArray;

    function CreateNewCar(string memory _model) public {
        Car car = new Car(_model);
        CarsArray.push(car);
    }
    
    function setModel(uint CarIndex, string memory _model) public {
        require(CarIndex < CarsArray.length, "invalid index");
        CarsArray[CarIndex].setModel(_model);
    }

    function getModel(uint CarIndex) view public returns(string memory) {
        require(CarIndex < CarsArray.length, "invalid index");
        return CarsArray[CarIndex].getModel();
    }
}