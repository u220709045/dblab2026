SELECT * FROM test.Proteins;

explain select * from Proteins where pid like "5HT%";

create index idx1 on Proteins(pid);
alter table Proteins drop index idx1;

create unique index idx2 on Proteins(accession);
drop index idx2 on Proteins;

create unique index idx3 on Proteins(accession, pid);

alter table Proteins add constraint acc_pk primary key (accession);

show index from Proteins;

