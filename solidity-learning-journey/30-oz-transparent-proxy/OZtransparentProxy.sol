// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/proxy/transparent/TransparentUpgradeableProxy.sol";
import "@openzeppelin/contracts/proxy/utils/Initializable.sol";

contract counterV1 is Initializable {
    uint public number;

    function initialize() external initializer {}

    function increase() public {
        number++;
    }

    function getNum() view public returns(uint) {
        return number; 
    }

    constructor() {
    _disableInitializers();
    }

}


contract counterV2 is counterV1 {

    function decrease() public {
        number--;
    }
}


contract counterProxy is TransparentUpgradeableProxy {

    constructor(address Implementation, address Owner) 
    TransparentUpgradeableProxy(Implementation, Owner, abi.encodeCall(counterV1.initialize, ())) {}

}


/*

Steps to run

1. Deploy ImplementationV1

2. Deploy CounterProxy
    - in constructor : ImplementationV1 address + Owner address

3. using V1 through the proxy : 
	Copy the proxy address, select the ABI for `ImplementationV1`, click `At Address`, and enter the proxy address there.

4. Test the contract: Call `increase()` and `getNum()`, and verify that the value increases..
    

5. Extracting the ProxyAdmin: 
	 In the Events panel (located at the bottom), find the event related to the deployment of the proxy. 
     Look for a parameter named `logs`, which will contain an `AdminChanged` event. 
     Copy the value of `args["1"]`; this is the actual ProxyAdmin address. 
     like that :
		
		 "from": "0x38cB7800C3Fddb8dda074C1c650A155154924C73", 
		 "topic": "0x7e644d79422f17c01e4894b5f4f588d331ebfa28653d42ae832dc59e38c9798f",       
         "event": "AdminChanged", 
		 "args": { 
		 "0": "0x0000000000000000000000000000000000000000", 
		 "1": "0xc32125bA75F2450cB6b9bc09b0BF77718Ab05230"
		 
6. Connecting ProxyAdmin: Select the `ProxyAdmin` contract in Remix, click `At Address`, 
and use the address you copied in the previous step.

7. Deploy ImplementationV2

8. Upgrade : From the ProxyAdmin contract, call
		upgradeAndCall(proxyAddress, ImplementationV2, "0x");

9. using V2 through the proxy : 
	Copy the proxy address, select the ABI for `ImplementationV2`, click `At Address`, and enter the proxy address there.

10. Test the upgrade: try out `decrease()` and `increase()`, and ensure that the previous value of `number` is preserved.

*/
