/*
/// Module: event_ticket
module event_ticket::event_ticket;
*/

// For Move coding conventions, see
// https://docs.sui.io/concepts/sui-move-concepts/conventions

module event_ticket::event_ticket;

use std::ascii;
use sui::event;

public struct EventTicket has copy, drop {
    event_name: ascii::String,
    seat_number: u64,
    owner: address,
}

public fun emit_ticket_event(event_name: ascii::String, seat_number: u64, owner: address) {
    event::emit(EventTicket {
        event_name,
        seat_number,
        owner,
    });
}
