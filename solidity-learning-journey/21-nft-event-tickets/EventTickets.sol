// SPDX-License-Identifier: MIT
pragma solidity ^0.8.31;

import {ERC721} from "@openzeppelin/contracts/token/ERC721/ERC721.sol";

contract EventTicketNFT is ERC721 {

    address public immutable eventManager;

    constructor() ERC721("Event Ticket", "TIX") {
        eventManager = msg.sender;
    }

    function mint(address to, uint256 tokenId) external {
        require(msg.sender == eventManager, "Only EventManager");

        _safeMint(to, tokenId);
    }
}


contract EventManager {

    EventTicketNFT public immutable ticketNFT;      // allow me to use functions inside "EventTicketNFT" contract like mint,..

    struct EventInfo {
        string name;
        address organizer;
        uint64 startTime;
        uint64 endTime;
        uint32 maxTickets;
        uint32 ticketsIssued;
    }

    mapping(uint256 => EventInfo) private events;

    // Ticket ID => Event ID
    mapping(uint256 => uint256) public ticketEventId;

    // Ticket ID => Checked In?
    mapping(uint256 => bool) public checkedIn;

    uint256 public nextEventId = 1;
    uint256 public nextTicketId = 1;

    event EventCreated(
        uint256 indexed eventId,
        address indexed organizer,
        string name
    );

    event TicketIssued(
        uint256 indexed eventId,
        uint256 indexed tokenId,
        address attendee
    );

    event TicketCheckedIn(
        uint256 indexed eventId,
        uint256 indexed tokenId,
        address holder
    );

    constructor() {
        ticketNFT = new EventTicketNFT();     // Deploy NFT contract and save it's address to interact with it later.
    }

    // Create a new event
    function createEvent(
        string calldata name,
        uint64 startTime,
        uint64 endTime,
        uint32 maxTickets
    ) external returns (uint256 eventId) {

        require(bytes(name).length > 0, "Empty name");
        require(startTime > block.timestamp, "Invalid start time");
        require(endTime > startTime, "Invalid end time");
        require(maxTickets > 0, "Invalid ticket supply");

        eventId = nextEventId;
        nextEventId++;

        EventInfo storage newEvent = events[eventId];

        newEvent.name = name;
        newEvent.organizer = msg.sender;
        newEvent.startTime = startTime;
        newEvent.endTime = endTime;
        newEvent.maxTickets = maxTickets;

        emit EventCreated(eventId, msg.sender, name);
    }

    // Issue a ticket
    function issueTicket(
        uint256 eventId,
        address attendee
    ) external returns (uint256 tokenId) {

        EventInfo storage e = events[eventId];

        require(e.organizer != address(0), "Event not found");
        require(msg.sender == e.organizer, "Not organizer");
        require(block.timestamp < e.startTime, "Event started");
        require(e.ticketsIssued < e.maxTickets, "Sold out");
        require(attendee != address(0), "Invalid attendee");

        tokenId = nextTicketId;
        nextTicketId++;

        e.ticketsIssued++;

        ticketEventId[tokenId] = eventId;

        ticketNFT.mint(attendee, tokenId);      // that's reason of using --> EventTicketNFT public immutable ticketNFT;

        emit TicketIssued(eventId, tokenId, attendee);
    }

    // Check in a ticket
    function checkIn(uint256 tokenId) external {

        uint256 eventId = ticketEventId[tokenId];

        require(eventId != 0, "Ticket not found");

        EventInfo storage e = events[eventId];

        require(msg.sender == e.organizer, "Not organizer");

        require(
            block.timestamp >= e.startTime &&
            block.timestamp <= e.endTime,
            "Outside check-in time"
        );

        require(!checkedIn[tokenId], "Already checked in");

        address holder = ticketNFT.ownerOf(tokenId);

        checkedIn[tokenId] = true;

        emit TicketCheckedIn(eventId, tokenId, holder);
    }

    // Read event information
    function getEvent(uint256 eventId)
        external
        view
        returns (
            string memory name,
            address organizer,
            uint64 startTime,
            uint64 endTime,
            uint32 maxTickets,
            uint32 ticketsIssued
        )
    {
        EventInfo storage e = events[eventId];

        require(e.organizer != address(0), "Event not found");

        return (
            e.name,
            e.organizer,
            e.startTime,
            e.endTime,
            e.maxTickets,
            e.ticketsIssued
        );
    }
}
