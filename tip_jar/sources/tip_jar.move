
// module nume_proiect::nume_pachet
module tip_jar::tip_jar;

use sui::sui::SUI;
use sui::coin::Coin;


public struct TipJar has key {
    id: UID,
    amount: u64,
    no_of_tips: u64,
    owner: address
}


fun init(ctx: &mut TxContext) {
    let tip_jar = TipJar {
        id: object::new(ctx),
        amount: 0,
        no_of_tips: 0,
        owner: ctx.sender(),
    };

    sui::transfer::share_object(tip_jar);
}

// ctx: &mut TxContext trebuie sa fie intotdeauna ultimul parametru in functie
// el este intotdeauna injectat, eu nu sunt obligat sa-l introduc la functie

public fun tip(tip_jar: &mut TipJar, payment: Coin<SUI>) {
    tip_jar.no_of_tips = tip_jar.no_of_tips + 1;
    tip_jar.amount = tip_jar.amount + payment.balance().value();

    sui::transfer::public_transfer(payment, tip_jar.owner);
}

