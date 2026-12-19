USE [CompanyDB]
GO
CREATE ROLE [role_employee]
GO
use [CompanyDB]
GO
GRANT EXECUTE ON [dbo].[usp_addoffice] TO [role_employee]
GO

USE [CompanyDB]
GO
CREATE ROLE [role_guest]
GO
use [CompanyDB]
GO
GRANT SELECT ON [dbo].[v_companysummary] TO [role_guest]
GO

USE [CompanyDB]
GO
CREATE USER [user_admin] WITHOUT LOGIN
GO
USE [CompanyDB]
GO
ALTER ROLE [db_owner] ADD MEMBER [user_admin]
GO

USE [CompanyDB]
GO
CREATE USER [user_employee] WITHOUT LOGIN
GO
USE [CompanyDB]
GO
ALTER ROLE [role_employee] ADD MEMBER [user_employee]
GO

USE [CompanyDB]
GO
CREATE USER [user_guest] WITHOUT LOGIN
GO
USE [CompanyDB]
GO
ALTER ROLE [role_guest] ADD MEMBER [user_guest]
GO
