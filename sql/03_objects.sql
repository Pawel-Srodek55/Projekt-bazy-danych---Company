use [companydb];
go

create view dbo.v_companysummary
as
select
    c.company_id,
    c.name,
    c.category_code,
    isnull(o.office_count, 0) as office_count,
    isnull(p.product_count, 0) as product_count
from dbo.company as c
left join (
    select company_id, count(*) as office_count
    from dbo.office
    group by company_id
) as o on o.company_id = c.company_id
left join (
    select company_id, count(*) as product_count
    from dbo.product
    group by company_id
) as p on p.company_id = c.company_id;
go

create procedure dbo.usp_addoffice
    @company_id char(24),
    @description nvarchar(200) = null,
    @address1 nvarchar(250) = null,
    @address2 nvarchar(250) = null,
    @zip_code nvarchar(30) = null,
    @city nvarchar(200) = null,
    @state_code nvarchar(30) = null,
    @country_code char(3) = null,
    @latitude decimal(10, 7) = null,
    @longitude decimal(10, 7) = null
as
begin
    set nocount on;
    insert into dbo.office (company_id, description, address1, address2, zip_code, city, state_code, country_code, latitude, longitude)
    values (@company_id, @description, @address1, @address2, @zip_code, @city, @state_code, @country_code, @latitude, @longitude);
end;
go

create function dbo.ufn_companyofficecount (@company_id char(24))
returns int
as
begin
    declare @office_count int;
    select @office_count = count(*)
    from dbo.office
    where company_id = @company_id;
    return @office_count;
end;
go
