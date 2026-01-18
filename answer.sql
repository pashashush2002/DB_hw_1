select * from accounts where (currency = 'EUR') and (accounts.opened_at > '2024-01-01') order by opened_at;
select full_name, account_type, currency, status from clients, accounts where clients.client_id = accounts.client_id;
select full_name, count(account_id) from clients left join accounts on clients.client_id = accounts.client_id group by full_name;
select full_name from clients join accounts on clients.client_id = accounts.client_id group by full_name, status having status = 'active' and count(status) > 2;