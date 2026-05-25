
create user 'Anguraj'
identified by 'password@123';

grant select
on customer
to 'Anguraj'; 

grant update
on customer
to 'Anguraj';

REVOKE SELECT, UPDATE ON Tasks.customer FROM 'Anguraj';

drop user 'Anguraj';

