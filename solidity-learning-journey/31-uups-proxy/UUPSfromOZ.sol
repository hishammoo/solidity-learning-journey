// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

import "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol";
import "@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol";
import "@openzeppelin/contracts/proxy/utils/UUPSUpgradeable.sol";
import "@openzeppelin/contracts/proxy/ERC1967/ERC1967Proxy.sol";


contract CounterV1 is Initializable, OwnableUpgradeable, UUPSUpgradeable {

    /*
    1. UUPSUpgradeable: Adds an upgrade mechanism to the implementation.
    2. _authorizeUpgrade(): Defines who is can to perform an upgrade. in this case onlyowner can do it.
    3. _disableInitializers(): Locks initialization on the implementation contract itself, while allowing the proxy to be initialized independently.
    */

    uint256 public number;

    constructor() {
        _disableInitializers();
    }

    function initialize() public initializer {
        __Ownable_init(msg.sender);
    }

    function increase() public {
        number++;
    }

    function _authorizeUpgrade(address newImplementation) internal override onlyOwner {}
}


contract CounterV2 is CounterV1 {

    function decrease() public {
        number--;
    }
}


contract CounterProxy is ERC1967Proxy {

    /*
    The ERC1967Proxy it's the proxy used in UUPS, and the initialization is executed through it using 'delegatecall'
    */

    constructor(address implementation) 
    ERC1967Proxy(implementation, abi.encodeCall(CounterV1.initialize, ())) {}


}


/*

### Steps to Deploy and Use OZ UUPS Proxy on Remix IDE ###

1. **Deploy ImplementationV1**
    Save its address.

2. **Deploy The Proxy**
    - Deploy the `TheProxy` contract based on `ERC1967Proxy`.
    - In the constructor:
         `implementation`: put address of ImplementationV1.
    - The Proxy will automatically execute `initialize()` using `delegatecall`.

3. **Use V1 through the Proxy**
    - Copy the Proxy address.
    - Select the ABI of `CounterV1`.
    - Click `At Address`.
    - Enter the Proxy address.

4. **Test the Contract**
    - Call `owner()` and verify the Owner's address.
    - Call `number()`.
    - Call `increase()` and verify that the value increases.

5. **Deploy ImplementationV2**
     Save its address.

6. **Upgrade to V2**
    - From the `ImplementationV1` that connected with the Proxy address, call:
    ```
    upgradeToAndCall(ImplementationV2Address, "0x");
    ```
    - Use the same Account that owns the contract.
    - `"0x"` means that no additional function will be executed after the upgrade.

7. **Use V2 through the Proxy**
    - Copy the same old Proxy address.
    - Select the ABI of `ImplementationV2`.
    - Click `At Address`.
    - Enter the old Proxy address.

8. **Test the Upgrade**
    - Try `decrease()`.
    - Try `increase()`.
    - Make sure the previous value of `number` is preserved.
    - Verify that the new functions in V2 are working correctly.


**Important Notes:**
- You don't need to deploy a `ProxyAdmin`.
- You don't need to extract the `AdminChanged` event.
- The upgrade is performed through `upgradeToAndCall()` in the Implementation.
- You must call the upgrade function through the Proxy address, not the Implementation address.
- The Owner must be the one executing the upgrade.
- The Proxy address remains unchanged after the upgrade.

*/