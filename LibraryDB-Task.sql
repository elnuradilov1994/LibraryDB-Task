
create database LibraryDB

use LibraryDB


create table Books(
ID int identity primary key,
AuthorID int,
[Name] nvarchar(100) CHECK (LEN([Name]) >= 2 AND LEN([Name]) < 100) not null,
[PageCount] int check(Books.Pagecount>=10),

CONSTRAINT FK_Books_Authors
FOREIGN KEY (AuthorId) REFERENCES Authors(Id)
)

create table Authors(
ID int identity primary key,
[Name] nvarchar(30) not null,
Surname nvarchar(30) not null
)

INSERT INTO Authors ([Name], Surname) VALUES
('Fyodor', 'Dostoyevski'),
('Lev', 'Tolstoy'),
('Victor', 'Hugo'),
('George', 'Orwell'),
('Franz', 'Kafka');

select*from Authors

delete Books

INSERT INTO Books (AuthorID, Name, PageCount) VALUES
(1, N'Cinayət və Cəza', 671),
(2, N'Müharibə və Sülh', 1225),
(3, N'Səfillər', 1463),
(4, N'1984', 328),
(5, N'Metamorfoz', 201);


create view BooksandAuthors
as
select
Books.ID as BookID,
Books.Name as BookName,
Books.PageCount,
Authors.Name +' '+ Authors.Surname AS AuthorFullName


FROM Books
JOIN Authors  ON Books.AuthorId = Authors.ID

select*from BooksandAuthors




create procedure GetBooksAndAuthorsInfos @BooksName nvarchar(50)
as
begin
select 
        Books.Id,
        Books.Name as BookName,
        Books.PageCount as PageCount,
        Authors.Name + ' ' + Authors.Surname as AuthorFullName
from Books 
join Authors on Books.AuthorId = Authors.ID
where Books.Name=@BooksName
end;

exec GetBooksAndAuthorsInfos N'Müharibə və Sülh'




create function GetBooksCount(@PageCount int = 10)
returns int
as
begin

declare @BooksCount int

select 
@BooksCount = count(*) 
from Books
where @PageCount<Books.PageCount
return @BooksCount 

end;


select dbo.GetBooksCount(100) as BooksCount



create table DeletedBooks(
ID int identity primary key,
AuthorID int,
Name nvarchar(50),
PageCount int
)

create trigger trg_AddDeletedBooks
on Books
after delete
as
begin
insert into DeletedBooks(AuthorID,Name,PageCount)
select AuthorID,Name,PageCount
from deleted 

end


select*from Books
select*from DeletedBooks


delete from Books where Name = N'Səfillər'