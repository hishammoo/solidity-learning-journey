// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

abstract contract Theshipment{
    string public shipment;
    constructor(string memory _shipment){
        shipment = _shipment;
    }

    function typeOfShipment() pure public virtual returns(string memory);

}

contract internalShipment is Theshipment {
    constructor() Theshipment("internal"){}

    function typeOfShipment() pure public override returns(string memory) {
        return "internal Shipment cost = 10$";
    }
}


contract fastShipment is Theshipment {
    constructor() Theshipment("fast"){}

    function typeOfShipment() pure public override returns(string memory) {
        return "fast Shipment cost = 20$";
    }
}


contract internationalShipment is Theshipment {
    constructor() Theshipment("international"){}

    function typeOfShipment() pure public override returns(string memory) {
        return "international Shipment cost = 40$";
    }
}