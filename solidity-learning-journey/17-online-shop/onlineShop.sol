// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/token/ERC20/utils/SafeERC20.sol";
import "@openzeppelin/contracts/utils/ReentrancyGuard.sol";

contract Mytoken is ERC20, Ownable{
    constructor() ERC20("shop token", "SHT") Ownable(msg.sender) {
        _mint(msg.sender, 1000 * 10 ** decimals());
    }


    function mint(address account, uint256 value) external onlyOwner{
        _mint(account, value * 10 ** decimals());
    }


    function burn(uint256 amount) external {
        _burn(msg.sender, amount * 10 ** decimals());
    }

}

contract TheShop is ReentrancyGuard {
    using SafeERC20 for IERC20;
    IERC20 public immutable token;
    address public immutable TheAdmin;

    uint public constant Product_Return_Duration = 3 days;

    struct Purchase{
        address buyer;
        uint productId;
        uint pricePaid;
        bool refunded;
        uint purchasedAt;
    }

    mapping(uint => Purchase) public purchase;
    uint PurchaseID = 1;

    struct Product{
        string name;
        uint price;
        uint quantity;
        bool availability;
        bool deleted;
        bool outOFstock;
    }

    mapping(uint => Product) public products;
    uint ProductID = 1;
    uint NumberOfOurProducts;

    event productAdded(uint indexed productID, string name, uint price, uint quantity);
    event productdeleted(uint indexed productID, string name);
    event productedited(uint indexed productID, string name, uint price, uint quantity);
    event productselled(uint indexed productID, uint indexed purchaseID, string name, address buyer, uint pricePaid, uint purchasedAt);
    event productReturned(uint indexed productID, uint indexed purchaseID, string name, address buyer, uint pricePaid, uint purchasedAt);

    constructor(address tokenAddress){
        TheAdmin = msg.sender;
        require(tokenAddress != address(0), "invalid address");
        require(tokenAddress.code.length > 0, "not contract");
        token = IERC20(tokenAddress);
    }

    modifier OnlyAdmin() {
        require(msg.sender == TheAdmin, "only admin can do this");
        _;
    }


    function addProduct(string calldata name, uint price, uint quantity) external OnlyAdmin returns(uint nextProductID) {
        require(bytes(name).length > 0, "invalid name");
        require(price > 0, "invalid price");
        require(quantity > 0, "invalid value");

        products[ProductID] = Product({
            name : name,
            price : price * 10 ** 18,
            quantity : quantity,
            availability : true,
            deleted : false,
            outOFstock : false
        });

        NumberOfOurProducts++;

        emit productAdded(ProductID, name, price, quantity);

        nextProductID = ProductID++;
    }


    function deleteProduct(uint productID) external OnlyAdmin {
        require(productID > 0 && productID < ProductID, "Invalid product ID");

        Product storage product = products[productID];

        require(product.deleted == false, "it's already deleted");

        product.deleted = true;
        product.availability = false;
        product.quantity = 0;

        NumberOfOurProducts--;
        emit productdeleted(productID, product.name);
    }


    function editProduct(uint productID, string calldata _name, uint _price, uint _quantity, bool _availability) external OnlyAdmin {
        
        Product storage product = products[productID];

        require(product.deleted == false, "it's already deleted");
        require(productID > 0 && productID < ProductID, "Invalid product ID");
        require(bytes(_name).length > 0, "invalid name");
        require(_price > 0, "invalid price");
        require(_quantity > 0, "invalid quantity");

        product.name = _name;
        product.price = _price * 10 ** 18;
        product.quantity = _quantity;
        product.outOFstock = false;
        product.availability = _availability;

        emit productedited(productID, _name, _price, _quantity);
    }


    function buy(uint productID) external nonReentrant returns(uint nextPurchaseID){
        require(productID > 0 && productID < ProductID, "Invalid product ID");

        Product storage product = products[productID];

        require(product.quantity > 0, "it's not exist");
        require(product.deleted == false, "it's not available");
        require(product.outOFstock == false, "it's not available");
        require(product.availability == true, "it's not available");

        product.quantity--;
        
        purchase[PurchaseID] = Purchase({
            buyer : msg.sender,
            productId : productID,
            pricePaid : product.price,
            refunded : false,
            purchasedAt : block.timestamp
        });
        
        if (product.quantity == 0) {
            product.outOFstock = true;
            product.availability = false;
        }

        token.safeTransferFrom(msg.sender, address(this), product.price);       // that's reason of using --> IERC20 public immutable token;

        emit productselled(productID, PurchaseID, product.name, 
        purchase[PurchaseID].buyer, 
        purchase[PurchaseID].pricePaid, 
        purchase[PurchaseID].purchasedAt);

        nextPurchaseID = PurchaseID++;
    }


    function productReturn(uint purchaseID) external nonReentrant {
        require(purchaseID > 0 && purchaseID < PurchaseID, "Invalid Purchase ID");

        Purchase storage purchases = purchase[purchaseID];
        Product storage product = products[purchases.productId];

        require(msg.sender == purchases.buyer, "we don't think it's our product");
        require(block.timestamp <= purchases.purchasedAt + Product_Return_Duration, "Product Return Duration Ended");
        require(purchases.refunded == false, "already refunded");

        purchases.refunded = true;

        if (product.deleted == false) {
            product.quantity++;

            if (product.outOFstock) {
                product.outOFstock = false;
                product.availability = true;
            }
        }

        token.safeTransfer(msg.sender, purchases.pricePaid);        // that's reason of using --> IERC20 public immutable token;

        emit productReturned(purchases.productId, purchaseID, product.name, purchases.buyer, purchases.pricePaid, purchases.purchasedAt);
    }

}
