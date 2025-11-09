/// Module: guestbook
module guestbook::guestbook;


use std::string::String;

// are store pentru a putea fi folosita in alte structuri (nested)
public struct Message has store{
    content: String,
    sender: address,
}

// are key ca sa-l putem face shared, sa-l poata apela oricine
public struct GuestBook has key {
    id: UID,
    no_of_messages: u64,
    messages: vector<Message>
}

const MAX_MESSAGE_LENGTH: u64 = 10;
const EInvalidLength: u64 = 1;


fun init(ctx: &mut TxContext) {
    let guestbook = GuestBook {
        id: object::new(ctx),
        no_of_messages: 0,
        messages: vector::empty<Message>(),
    };

    sui::transfer::share_object(guestbook);
}

public fun add_message(guestbook: &mut GuestBook, message: Message, ctx: &mut TxContext) {
    guestbook.no_of_messages = guestbook.no_of_messages + 1;
    guestbook.messages.push_back(message);

}

// PTB o sa foloseasca aceasta metoda
public fun create_message(content: String, ctx: &mut TxContext): Message {
    assert!(content.length() <= MAX_MESSAGE_LENGTH, EInvalidLength);
    Message {
        content,
        sender: ctx.sender()
    }
}