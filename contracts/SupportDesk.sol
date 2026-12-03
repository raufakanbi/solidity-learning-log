// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract SupportDesk {

   struct TicketRecord {
     string title;
     string description;
     uint256 priority;
     uint256 rating;
     bool isRated;
     uint256 timesEscalated;
}
TicketRecord[] private listOfTickets;

function openTicket(string calldata _title, string calldata _description, uint256 _priority )  external {
    require(bytes(_title).length > 2 && bytes(_title).length < 51 && bytes(_description).length > 9 && bytes(_description).length < 201, "Keep title between 3 to 50 characters, and description within 10 to 200");
    require (_priority >= 1 && _priority <= 5,"Priority ranges from 1 to 5" );
    listOfTickets.push(TicketRecord(_title, _description, _priority, 0, false, 0));
}

function totalTickets() external view returns (uint256) {
    return listOfTickets.length;
}

function checkPosition(uint256 _index) private view  {
    require (_index < listOfTickets.length, "Ticket unavailable, insert another position");
    
}
function fetchTicketRecord(uint256 _index) external view returns (string memory, string memory, uint256, uint256, bool, uint256) {
    checkPosition(_index);
    TicketRecord storage b = listOfTickets[_index];
    return (b.title, b.description, b.priority, b.rating, b.isRated, b.timesEscalated);
}

function fetchTicketTitle (uint256 _index) external view returns (string memory) {
    checkPosition(_index);
    return (listOfTickets[_index].title);
}

function escalateTicket (uint256 _index) external {
    checkPosition(_index);
    TicketRecord storage b = listOfTickets[_index];
    require(!b.isRated, "Rated tickets are closed and cannot be escalated");
    require(b.timesEscalated < 3, "Tickets can be escalated only three times");
    b.timesEscalated += 1;
}

function rateTicket(uint256 _index, uint256 _rating) external {
    checkPosition(_index);
    TicketRecord storage b = listOfTickets[_index];
    require(!b.isRated, "Ticket has already been rated");
    require(_rating < 11, "Rating must be between 0 and 10");
    b.rating = _rating;
    b.isRated = true;

}

}
