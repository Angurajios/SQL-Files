

start transaction;

update customer set state = 'TamilNadu';

savepoint a;

update customer set state = 'Keralam';

savepoint b;
