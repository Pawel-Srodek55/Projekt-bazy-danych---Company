CREATE DATABASE [CompanyDB]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'CompanyDB', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL15.MSSQLSERVER\MSSQL\DATA\CompanyDB.mdf' , SIZE = 8192KB , FILEGROWTH = 65536KB )
 LOG ON 
( NAME = N'CompanyDB_log', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL15.MSSQLSERVER\MSSQL\DATA\CompanyDB_log.ldf' , SIZE = 8192KB , FILEGROWTH = 65536KB )
GO
ALTER DATABASE [CompanyDB] SET COMPATIBILITY_LEVEL = 150
GO
ALTER DATABASE [CompanyDB] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [CompanyDB] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [CompanyDB] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [CompanyDB] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [CompanyDB] SET ARITHABORT OFF 
GO
ALTER DATABASE [CompanyDB] SET AUTO_CLOSE OFF 
GO
ALTER DATABASE [CompanyDB] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [CompanyDB] SET AUTO_CREATE_STATISTICS ON(INCREMENTAL = OFF)
GO
ALTER DATABASE [CompanyDB] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [CompanyDB] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [CompanyDB] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [CompanyDB] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [CompanyDB] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [CompanyDB] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [CompanyDB] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [CompanyDB] SET  DISABLE_BROKER 
GO
ALTER DATABASE [CompanyDB] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [CompanyDB] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [CompanyDB] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [CompanyDB] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [CompanyDB] SET  READ_WRITE 
GO
ALTER DATABASE [CompanyDB] SET RECOVERY FULL 
GO
ALTER DATABASE [CompanyDB] SET  MULTI_USER 
GO
ALTER DATABASE [CompanyDB] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [CompanyDB] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
ALTER DATABASE [CompanyDB] SET DELAYED_DURABILITY = DISABLED 
GO
ALTER DATABASE [CompanyDB] SET ACCELERATED_DATABASE_RECOVERY = OFF  
GO
USE [CompanyDB]
GO
IF NOT EXISTS (SELECT name FROM sys.filegroups WHERE is_default=1 AND name = N'PRIMARY') ALTER DATABASE [CompanyDB] MODIFY FILEGROUP [PRIMARY] DEFAULT
GO
--tworzenie bazy danych /\
--Pierwsza grupa tabelek \/
USE [CompanyDB]
GO

/****** Object:  Table [dbo].[Company]    Script Date: 27.11.2026 20:11:29 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Company](
	[company_id] [char](24) NOT NULL,
	[name] [nvarchar](200) NOT NULL,
	[permalink] [nvarchar](200) NOT NULL,
	[category_code] [nvarchar](100) NULL,
	[number_of_employees] [int] NULL,
	[description] [nvarchar](200) NULL,
	[overview] [nvarchar](max) NULL,
	[crunchbase_url] [nvarchar](2048) NULL,
	[homepage_url] [nvarchar](2048) NULL,
	[blog_url] [nvarchar](2048) NULL,
	[blog_feed_url] [nvarchar](2048) NULL,
	[twitter_username] [nvarchar](100) NULL,
	[email_address] [nvarchar](320) NULL,
	[phone_number] [nvarchar](80) NULL,
	[founded_year] [smallint] NULL,
	[founded_month] [tinyint] NULL,
	[founded_day] [tinyint] NULL,
	[deadpooled_year] [smallint] NULL,
	[deadpooled_month] [tinyint] NULL,
	[deadpooled_day] [tinyint] NULL,
	[deadpooled_url] [nvarchar](2048) NULL,
	[created_at] [datetime2](0) NULL,
	[updated_at] [datetime2](0) NULL,
	[total_money_raised] [nvarchar](100) NULL,
 CONSTRAINT [PK_Company] PRIMARY KEY CLUSTERED 
(
	[company_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [Unique_permalink] UNIQUE NONCLUSTERED 
(
	[permalink] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[CompanyAlias]    Script Date: 27.11.2026 20:11:29 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[CompanyAlias](
	[company_id] [char](24) NOT NULL,
	[alias] [nvarchar](200) NOT NULL,
 CONSTRAINT [PK_CompanyAlias] PRIMARY KEY CLUSTERED 
(
	[company_id] ASC,
	[alias] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[CompanyTag]    Script Date: 27.11.2026 20:11:29 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[CompanyTag](
	[company_id] [char](24) NOT NULL,
	[tag_id] [int] NOT NULL,
 CONSTRAINT [PK_CompanyTag] PRIMARY KEY CLUSTERED 
(
	[company_id] ASC,
	[tag_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Office]    Script Date: 27.11.2026 20:11:29 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Office](
	[office_id] [int] IDENTITY(1,1) NOT NULL,
	[company_id] [char](24) NOT NULL,
	[description] [nvarchar](200) NULL,
	[address1] [nvarchar](250) NULL,
	[address2] [nvarchar](250) NULL,
	[zip_code] [nvarchar](30) NULL,
	[city] [nvarchar](200) NULL,
	[state_code] [nvarchar](30) NULL,
	[country_code] [char](3) NULL,
	[latitude] [decimal](10, 7) NULL,
	[longitude] [decimal](10, 7) NULL,
 CONSTRAINT [PK_Office] PRIMARY KEY CLUSTERED 
(
	[office_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Product]    Script Date: 27.11.2026 20:11:29 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Product](
	[product_id] [int] IDENTITY(1,1) NOT NULL,
	[company_id] [char](24) NOT NULL,
	[name] [nvarchar](200) NOT NULL,
	[permalink] [nvarchar](200) NOT NULL,
 CONSTRAINT [PK_Product] PRIMARY KEY CLUSTERED 
(
	[product_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_Product_CompanyPermalink] UNIQUE NONCLUSTERED 
(
	[company_id] ASC,
	[permalink] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Tag]    Script Date: 27.11.2026 20:11:29 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Tag](
	[tag_id] [int] IDENTITY(1,1) NOT NULL,
	[tag] [nvarchar](100) NOT NULL,
 CONSTRAINT [PK_Tag] PRIMARY KEY CLUSTERED 
(
	[tag_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_Tag] UNIQUE NONCLUSTERED 
(
	[tag_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[CompanyAlias]  WITH CHECK ADD  CONSTRAINT [FK_CompanyAlias_Company] FOREIGN KEY([company_id])
REFERENCES [dbo].[Company] ([company_id])
GO
ALTER TABLE [dbo].[CompanyAlias] CHECK CONSTRAINT [FK_CompanyAlias_Company]
GO
ALTER TABLE [dbo].[CompanyTag]  WITH CHECK ADD  CONSTRAINT [FK_CompanyTag_Company] FOREIGN KEY([company_id])
REFERENCES [dbo].[Company] ([company_id])
GO
ALTER TABLE [dbo].[CompanyTag] CHECK CONSTRAINT [FK_CompanyTag_Company]
GO
ALTER TABLE [dbo].[CompanyTag]  WITH CHECK ADD  CONSTRAINT [FK_CompanyTag_Tag] FOREIGN KEY([tag_id])
REFERENCES [dbo].[Tag] ([tag_id])
GO
ALTER TABLE [dbo].[CompanyTag] CHECK CONSTRAINT [FK_CompanyTag_Tag]
GO
ALTER TABLE [dbo].[Office]  WITH CHECK ADD  CONSTRAINT [FK_Office_Company] FOREIGN KEY([company_id])
REFERENCES [dbo].[Company] ([company_id])
GO
ALTER TABLE [dbo].[Office] CHECK CONSTRAINT [FK_Office_Company]
GO
ALTER TABLE [dbo].[Product]  WITH CHECK ADD  CONSTRAINT [FK_Product_Company] FOREIGN KEY([company_id])
REFERENCES [dbo].[Company] ([company_id])
GO
ALTER TABLE [dbo].[Product] CHECK CONSTRAINT [FK_Product_Company]
GO
ALTER TABLE [dbo].[Company]  WITH CHECK ADD  CONSTRAINT [CK_company_id_24_bit] CHECK  ((NOT [company_id] like '%[^0-9a-fA-F]%' AND len([company_id])=(24)))
GO
ALTER TABLE [dbo].[Company] CHECK CONSTRAINT [CK_company_id_24_bit]
GO
ALTER TABLE [dbo].[Company]  WITH CHECK ADD  CONSTRAINT [CK_number_of_employees_bt_0] CHECK  (([number_of_employees]>=(0)))
GO
ALTER TABLE [dbo].[Company] CHECK CONSTRAINT [CK_number_of_employees_bt_0]
GO
ALTER TABLE [dbo].[Company]  WITH CHECK ADD  CONSTRAINT [CK_validation_deadpooled] CHECK  ((([deadpooled_year] IS NULL OR [deadpooled_year]>=(1) AND [deadpooled_year]<=(9999)) AND ([deadpooled_month] IS NULL OR [deadpooled_month]>=(1) AND [deadpooled_month]<=(12)) AND ([deadpooled_day] IS NULL OR [deadpooled_day]>=(1) AND [deadpooled_day]<=(31)) AND ([deadpooled_month] IS NULL OR [deadpooled_year] IS NOT NULL) AND ([deadpooled_day] IS NULL OR [deadpooled_month] IS NOT NULL) AND ([deadpooled_day] IS NULL OR TRY_CAST(concat([deadpooled_year],'-',[deadpooled_month],'-',[deadpooled_day]) AS [date]) IS NOT NULL)))
GO
ALTER TABLE [dbo].[Company] CHECK CONSTRAINT [CK_validation_deadpooled]
GO
ALTER TABLE [dbo].[Company]  WITH CHECK ADD  CONSTRAINT [CK_validation_founded] CHECK  ((([founded_year] IS NULL OR [founded_year]>=(1) AND [founded_year]<=(9999)) AND ([founded_month] IS NULL OR [founded_month]>=(1) AND [founded_month]<=(12)) AND ([founded_day] IS NULL OR [founded_day]>=(1) AND [founded_day]<=(31)) AND ([founded_month] IS NULL OR [founded_year] IS NOT NULL) AND ([founded_day] IS NULL OR [founded_month] IS NOT NULL) AND ([founded_day] IS NULL OR TRY_CAST(concat([founded_year],'-',[founded_month],'-',[founded_day]) AS [date]) IS NOT NULL)))
GO
ALTER TABLE [dbo].[Company] CHECK CONSTRAINT [CK_validation_founded]
GO
ALTER TABLE [dbo].[Office]  WITH CHECK ADD  CONSTRAINT [CK_latitude] CHECK  (([latitude]>=(-90) AND [latitude]<=(90)))
GO
ALTER TABLE [dbo].[Office] CHECK CONSTRAINT [CK_latitude]
GO
ALTER TABLE [dbo].[Office]  WITH CHECK ADD  CONSTRAINT [CK_longitude] CHECK  (([longitude]>=(-180) AND [longitude]<=(180)))
GO
ALTER TABLE [dbo].[Office] CHECK CONSTRAINT [CK_longitude]
GO
ALTER TABLE [dbo].[Tag]  WITH CHECK ADD  CONSTRAINT [CK_Tag_Not_empty] CHECK  ((len(ltrim(rtrim([tag])))>(0)))
GO
ALTER TABLE [dbo].[Tag] CHECK CONSTRAINT [CK_Tag_Not_empty]
GO
--drugi obrazek z tabelkami \/
USE [CompanyDB]
GO
/****** Object:  Table [dbo].[CompanyReference]    Script Date: 27.11.2026 23:25:11 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[CompanyReference](
	[company_reference_id] [int] IDENTITY(1,1) NOT NULL,
	[permalink] [nvarchar](200) NOT NULL,
	[company_id] [char](24) NULL,
	[external_name] [nvarchar](200) NULL,
 CONSTRAINT [PK_CompanyReference] PRIMARY KEY CLUSTERED 
(
	[company_reference_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_Permalink_2] UNIQUE NONCLUSTERED 
(
	[permalink] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[CompanyRelationship]    Script Date: 27.11.2026 23:25:11 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[CompanyRelationship](
	[relationship_id] [int] IDENTITY(1,1) NOT NULL,
	[company_id] [char](24) NOT NULL,
	[person_id] [int] NOT NULL,
	[title] [nvarchar](200) NULL,
	[is_past] [bit] NOT NULL,
 CONSTRAINT [PK_CompanyRelationship] PRIMARY KEY CLUSTERED 
(
	[relationship_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Competition]    Script Date: 27.11.2026 23:25:11 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Competition](
	[competition_id] [int] IDENTITY(1,1) NOT NULL,
	[company_id] [char](24) NOT NULL,
	[competitor_reference_id] [int] NOT NULL,
 CONSTRAINT [PK_Competition] PRIMARY KEY CLUSTERED 
(
	[competition_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Person]    Script Date: 27.11.2026 23:25:11 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Person](
	[person_id] [int] IDENTITY(1,1) NOT NULL,
	[permalink] [nvarchar](200) NOT NULL,
	[first_name] [nvarchar](200) NULL,
	[last_name] [nvarchar](200) NULL,
 CONSTRAINT [PK_Person] PRIMARY KEY CLUSTERED 
(
	[person_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_permalink] UNIQUE NONCLUSTERED 
(
	[permalink] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Provider]    Script Date: 27.11.2026 23:25:11 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Provider](
	[provider_id] [int] IDENTITY(1,1) NOT NULL,
	[permalink] [nvarchar](200) NOT NULL,
	[name] [nvarchar](200) NOT NULL,
 CONSTRAINT [PK_Provider] PRIMARY KEY CLUSTERED 
(
	[provider_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_permalink_3] UNIQUE NONCLUSTERED 
(
	[permalink] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Providership]    Script Date: 27.11.2026 23:25:11 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Providership](
	[providership_id] [int] IDENTITY(1,1) NOT NULL,
	[company_id] [char](24) NOT NULL,
	[provider_id] [int] NOT NULL,
	[title] [nvarchar](200) NOT NULL,
	[is_past] [bit] NOT NULL,
 CONSTRAINT [PK_Providership] PRIMARY KEY CLUSTERED 
(
	[providership_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[CompanyRelationship] ADD  CONSTRAINT [DF_CompanyRelationship_is_past]  DEFAULT ((0)) FOR [is_past]
GO
ALTER TABLE [dbo].[Providership] ADD  CONSTRAINT [DF_Providership_is_past]  DEFAULT ((0)) FOR [is_past]
GO
ALTER TABLE [dbo].[CompanyReference]  WITH CHECK ADD  CONSTRAINT [FK_CompanyReference_Company] FOREIGN KEY([company_id])
REFERENCES [dbo].[Company] ([company_id])
GO
ALTER TABLE [dbo].[CompanyReference] CHECK CONSTRAINT [FK_CompanyReference_Company]
GO
ALTER TABLE [dbo].[CompanyRelationship]  WITH CHECK ADD  CONSTRAINT [FK_CompanyRelationship_Company] FOREIGN KEY([company_id])
REFERENCES [dbo].[Company] ([company_id])
GO
ALTER TABLE [dbo].[CompanyRelationship] CHECK CONSTRAINT [FK_CompanyRelationship_Company]
GO
ALTER TABLE [dbo].[CompanyRelationship]  WITH CHECK ADD  CONSTRAINT [FK_CompanyRelationship_Person] FOREIGN KEY([person_id])
REFERENCES [dbo].[Person] ([person_id])
GO
ALTER TABLE [dbo].[CompanyRelationship] CHECK CONSTRAINT [FK_CompanyRelationship_Person]
GO
ALTER TABLE [dbo].[Competition]  WITH CHECK ADD  CONSTRAINT [FK_Competition_Company] FOREIGN KEY([company_id])
REFERENCES [dbo].[Company] ([company_id])
GO
ALTER TABLE [dbo].[Competition] CHECK CONSTRAINT [FK_Competition_Company]
GO
ALTER TABLE [dbo].[Competition]  WITH CHECK ADD  CONSTRAINT [FK_Competition_CompanyReference] FOREIGN KEY([competitor_reference_id])
REFERENCES [dbo].[CompanyReference] ([company_reference_id])
GO
ALTER TABLE [dbo].[Competition] CHECK CONSTRAINT [FK_Competition_CompanyReference]
GO
ALTER TABLE [dbo].[Providership]  WITH CHECK ADD  CONSTRAINT [FK_Providership_Company] FOREIGN KEY([company_id])
REFERENCES [dbo].[Company] ([company_id])
GO
ALTER TABLE [dbo].[Providership] CHECK CONSTRAINT [FK_Providership_Company]
GO
ALTER TABLE [dbo].[Providership]  WITH CHECK ADD  CONSTRAINT [FK_Providership_Provider] FOREIGN KEY([provider_id])
REFERENCES [dbo].[Provider] ([provider_id])
GO
ALTER TABLE [dbo].[Providership] CHECK CONSTRAINT [FK_Providership_Provider]
GO
ALTER TABLE [dbo].[CompanyReference]  WITH CHECK ADD  CONSTRAINT [CK_CompanyReference_at_least_one] CHECK  (([company_id] IS NOT NULL AND [external_name] IS NULL OR [company_id] IS NULL AND [external_name] IS NOT NULL))
GO
ALTER TABLE [dbo].[CompanyReference] CHECK CONSTRAINT [CK_CompanyReference_at_least_one]
GO

--trzeci blok tabel \/

USE [CompanyDB]
GO
/****** Object:  Table [dbo].[FinancialOrganization]    Script Date: 27.11.2026 23:57:37 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[FinancialOrganization](
	[financial_org_id] [int] IDENTITY(1,1) NOT NULL,
	[permalink] [nvarchar](200) NOT NULL,
	[name] [nvarchar](200) NOT NULL,
 CONSTRAINT [PK_FinancialOrganization] PRIMARY KEY CLUSTERED 
(
	[financial_org_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_permalin_5] UNIQUE NONCLUSTERED 
(
	[permalink] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[FundingRound]    Script Date: 27.11.2026 23:57:37 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[FundingRound](
	[funding_round_id] [int] IDENTITY(1,1) NOT NULL,
	[id] [int] NULL,
	[company_reference_id] [int] NOT NULL,
	[round_code] [nvarchar](100) NULL,
	[source_url] [nvarchar](2048) NULL,
	[source_description] [nvarchar](max) NULL,
	[raised_amount] [decimal](19, 4) NULL,
	[raised_currency_code] [char](3) NULL,
	[funded_year] [smallint] NULL,
	[funded_month] [tinyint] NULL,
	[funded_day] [tinyint] NULL,
 CONSTRAINT [PK_FundingRound] PRIMARY KEY CLUSTERED 
(
	[funding_round_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[FundingRoundInvestor]    Script Date: 27.11.2026 23:57:37 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[FundingRoundInvestor](
	[funding_round_investor_id] [int] IDENTITY(1,1) NOT NULL,
	[funding_round_id] [int] NOT NULL,
	[company_reference_id] [int] NULL,
	[person_id] [int] NULL,
	[financial_org_id] [int] NULL,
 CONSTRAINT [PK_FundingRoundInvestor] PRIMARY KEY CLUSTERED 
(
	[funding_round_investor_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[FundingRound]  WITH CHECK ADD  CONSTRAINT [FK_FundingRound_CompanyReference] FOREIGN KEY([company_reference_id])
REFERENCES [dbo].[CompanyReference] ([company_reference_id])
GO
ALTER TABLE [dbo].[FundingRound] CHECK CONSTRAINT [FK_FundingRound_CompanyReference]
GO
ALTER TABLE [dbo].[FundingRoundInvestor]  WITH CHECK ADD  CONSTRAINT [FK_FundingRoundInvestor_CompanyReference] FOREIGN KEY([company_reference_id])
REFERENCES [dbo].[CompanyReference] ([company_reference_id])
GO
ALTER TABLE [dbo].[FundingRoundInvestor] CHECK CONSTRAINT [FK_FundingRoundInvestor_CompanyReference]
GO
ALTER TABLE [dbo].[FundingRoundInvestor]  WITH CHECK ADD  CONSTRAINT [FK_FundingRoundInvestor_FinancialOrganization] FOREIGN KEY([financial_org_id])
REFERENCES [dbo].[FinancialOrganization] ([financial_org_id])
GO
ALTER TABLE [dbo].[FundingRoundInvestor] CHECK CONSTRAINT [FK_FundingRoundInvestor_FinancialOrganization]
GO
ALTER TABLE [dbo].[FundingRoundInvestor]  WITH CHECK ADD  CONSTRAINT [FK_FundingRoundInvestor_FundingRound] FOREIGN KEY([funding_round_id])
REFERENCES [dbo].[FundingRound] ([funding_round_id])
GO
ALTER TABLE [dbo].[FundingRoundInvestor] CHECK CONSTRAINT [FK_FundingRoundInvestor_FundingRound]
GO
ALTER TABLE [dbo].[FundingRoundInvestor]  WITH CHECK ADD  CONSTRAINT [FK_FundingRoundInvestor_Person] FOREIGN KEY([person_id])
REFERENCES [dbo].[Person] ([person_id])
GO
ALTER TABLE [dbo].[FundingRoundInvestor] CHECK CONSTRAINT [FK_FundingRoundInvestor_Person]
GO
ALTER TABLE [dbo].[FundingRound]  WITH CHECK ADD  CONSTRAINT [CK_dates] CHECK  (([funded_year]>=(1800) AND [funded_year]<=(2100) AND ([funded_month]>=(1) AND [funded_month]<=(12)) AND ([funded_day]>=(1) AND [funded_day]<=(31))))
GO
ALTER TABLE [dbo].[FundingRound] CHECK CONSTRAINT [CK_dates]
GO
ALTER TABLE [dbo].[FundingRound]  WITH CHECK ADD  CONSTRAINT [CK_raised_amount_gt_0] CHECK  (([raised_amount]>=(0)))
GO
ALTER TABLE [dbo].[FundingRound] CHECK CONSTRAINT [CK_raised_amount_gt_0]
GO
ALTER TABLE [dbo].[FundingRoundInvestor]  WITH CHECK ADD  CONSTRAINT [CK_is_one_of_three_null] CHECK  (([company_reference_id] IS NOT NULL AND [person_id] IS NULL AND [financial_org_id] IS NULL))
GO
ALTER TABLE [dbo].[FundingRoundInvestor] CHECK CONSTRAINT [CK_is_one_of_three_null]
GO

USE [CompanyDB]

GO

CREATE UNIQUE NONCLUSTERED INDEX [UX_FundingRound_CompanyRef_Id] ON [dbo].[FundingRound]
(
	[company_reference_id] ASC,
	[id] ASC
)
WHERE [id] IS NOT NULL
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF)

GO

--czwarty blok tabel \/

USE [CompanyDB]
GO
/****** Object:  Table [dbo].[Acquisition]    Script Date: 28.11.2026 11:40:30 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Acquisition](
	[acquisition_id] [int] IDENTITY(1,1) NOT NULL,
	[source_kind] [varchar](12) NOT NULL,
	[acquiring_reference_id] [int] NOT NULL,
	[price_amount] [decimal](19, 4) NULL,
	[price_currency_code] [char](3) NULL,
	[term_code] [nvarchar](80) NULL,
	[source_url] [nvarchar](2048) NULL,
	[source_description] [nvarchar](max) NULL,
	[acquired_year] [smallint] NULL,
	[acquired_month] [tinyint] NULL,
	[acquired_day] [tinyint] NULL,
	[acquired_reference_id] [int] NOT NULL,
 CONSTRAINT [PK_Acquisition] PRIMARY KEY CLUSTERED 
(
	[acquisition_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[IPO]    Script Date: 28.11.2026 11:40:30 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[IPO](
	[company_id] [char](24) NOT NULL,
	[valuation_amount] [decimal](19, 4) NULL,
	[valuation_currency_code] [char](3) NULL,
	[stock_symbol] [nvarchar](100) NULL,
	[pub_year] [smallint] NULL,
	[pub_month] [tinyint] NULL,
	[pub_day] [tinyint] NULL,
 CONSTRAINT [PK_IPO] PRIMARY KEY CLUSTERED 
(
	[company_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_IPO] UNIQUE NONCLUSTERED 
(
	[company_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Milestone]    Script Date: 28.11.2026 11:40:30 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Milestone](
	[milestone_id] [int] IDENTITY(1,1) NOT NULL,
	[company_id] [char](24) NOT NULL,
	[id] [int] NOT NULL,
	[stoneable_reference_id] [int] NOT NULL,
	[description] [nvarchar](max) NULL,
	[source_url] [nvarchar](2048) NULL,
	[source_text] [nvarchar](max) NULL,
	[source_description] [nvarchar](max) NULL,
	[stoned_year] [smallint] NULL,
	[stoned_month] [tinyint] NULL,
	[stoned_day] [tinyint] NULL,
 CONSTRAINT [PK_Milestone] PRIMARY KEY CLUSTERED 
(
	[milestone_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_company_id_id] UNIQUE NONCLUSTERED 
(
	[company_id] ASC,
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
ALTER TABLE [dbo].[Acquisition]  WITH CHECK ADD  CONSTRAINT [FK_Acquisition_CompanyReference] FOREIGN KEY([acquiring_reference_id])
REFERENCES [dbo].[CompanyReference] ([company_reference_id])
GO
ALTER TABLE [dbo].[Acquisition] CHECK CONSTRAINT [FK_Acquisition_CompanyReference]
GO
ALTER TABLE [dbo].[Acquisition]  WITH CHECK ADD  CONSTRAINT [FK_Acquisition_CompanyReference1] FOREIGN KEY([acquired_reference_id])
REFERENCES [dbo].[CompanyReference] ([company_reference_id])
GO
ALTER TABLE [dbo].[Acquisition] CHECK CONSTRAINT [FK_Acquisition_CompanyReference1]
GO
ALTER TABLE [dbo].[IPO]  WITH CHECK ADD  CONSTRAINT [FK_IPO_Company] FOREIGN KEY([company_id])
REFERENCES [dbo].[Company] ([company_id])
GO
ALTER TABLE [dbo].[IPO] CHECK CONSTRAINT [FK_IPO_Company]
GO
ALTER TABLE [dbo].[Milestone]  WITH CHECK ADD  CONSTRAINT [FK_Milestone_Company] FOREIGN KEY([company_id])
REFERENCES [dbo].[Company] ([company_id])
GO
ALTER TABLE [dbo].[Milestone] CHECK CONSTRAINT [FK_Milestone_Company]
GO
ALTER TABLE [dbo].[Milestone]  WITH CHECK ADD  CONSTRAINT [FK_Milestone_CompanyReference] FOREIGN KEY([stoneable_reference_id])
REFERENCES [dbo].[CompanyReference] ([company_reference_id])
GO
ALTER TABLE [dbo].[Milestone] CHECK CONSTRAINT [FK_Milestone_CompanyReference]
GO
ALTER TABLE [dbo].[Acquisition]  WITH CHECK ADD  CONSTRAINT [CK_Acquisition_data_validation] CHECK  ((([acquired_year] IS NULL OR [acquired_year]>=(1) AND [acquired_year]<=(9999)) AND ([acquired_month] IS NULL OR [acquired_month]>=(1) AND [acquired_month]<=(12)) AND ([acquired_day] IS NULL OR [acquired_day]>=(1) AND [acquired_day]<=(31)) AND ([acquired_month] IS NULL OR [acquired_year] IS NOT NULL) AND ([acquired_day] IS NULL OR [acquired_month] IS NOT NULL) AND ([acquired_day] IS NULL OR TRY_CAST(concat([acquired_year],'-',[acquired_month],'-',[acquired_day]) AS [date]) IS NOT NULL)))
GO
ALTER TABLE [dbo].[Acquisition] CHECK CONSTRAINT [CK_Acquisition_data_validation]
GO
ALTER TABLE [dbo].[Acquisition]  WITH CHECK ADD  CONSTRAINT [CK_Acquisition_price_amount] CHECK  (([price_amount]>=(0)))
GO
ALTER TABLE [dbo].[Acquisition] CHECK CONSTRAINT [CK_Acquisition_price_amount]
GO
ALTER TABLE [dbo].[Acquisition]  WITH CHECK ADD  CONSTRAINT [CK_Acquisition_source_kind] CHECK  (([source_kind]='acquisition' OR [source_kind]='acquisitions'))
GO
ALTER TABLE [dbo].[Acquisition] CHECK CONSTRAINT [CK_Acquisition_source_kind]
GO
ALTER TABLE [dbo].[IPO]  WITH CHECK ADD  CONSTRAINT [CK_IPO_date_validation] CHECK  ((([pub_year] IS NULL OR [pub_year]>=(1) AND [pub_year]<=(9999)) AND ([pub_month] IS NULL OR [pub_month]>=(1) AND [pub_month]<=(12)) AND ([pub_day] IS NULL OR [pub_day]>=(1) AND [pub_day]<=(31)) AND ([pub_month] IS NULL OR [pub_year] IS NOT NULL) AND ([pub_day] IS NULL OR [pub_month] IS NOT NULL) AND ([pub_day] IS NULL OR TRY_CAST(concat([pub_year],'-',[pub_month],'-',[pub_day]) AS [date]) IS NOT NULL)))
GO
ALTER TABLE [dbo].[IPO] CHECK CONSTRAINT [CK_IPO_date_validation]
GO
ALTER TABLE [dbo].[IPO]  WITH CHECK ADD  CONSTRAINT [CK_IPO_valuation_amount_gt_0] CHECK  (([valuation_amount]>=(0)))
GO
ALTER TABLE [dbo].[IPO] CHECK CONSTRAINT [CK_IPO_valuation_amount_gt_0]
GO
ALTER TABLE [dbo].[Milestone]  WITH CHECK ADD  CONSTRAINT [CK_Milestone_date_validation] CHECK  ((([stoned_year] IS NULL OR [stoned_year]>=(1) AND [stoned_year]<=(9999)) AND ([stoned_month] IS NULL OR [stoned_month]>=(1) AND [stoned_month]<=(12)) AND ([stoned_day] IS NULL OR [stoned_day]>=(1) AND [stoned_day]<=(31)) AND ([stoned_month] IS NULL OR [stoned_year] IS NOT NULL) AND ([stoned_day] IS NULL OR [stoned_month] IS NOT NULL) AND ([stoned_day] IS NULL OR TRY_CAST(concat([stoned_year],'-',[stoned_month],'-',[stoned_day]) AS [date]) IS NOT NULL)))
GO
ALTER TABLE [dbo].[Milestone] CHECK CONSTRAINT [CK_Milestone_date_validation]
GO

--piąty blok tabel \/

USE [CompanyDB]
GO
/****** Object:  Table [dbo].[CompanyImage]    Script Date: 28.11.2026 12:20:33 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[CompanyImage](
	[company_id] [char](24) NOT NULL,
	[attribution] [nvarchar](max) NULL,
 CONSTRAINT [PK_CompanyImage] PRIMARY KEY CLUSTERED 
(
	[company_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[CompanyImageSize]    Script Date: 28.11.2026 12:20:33 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[CompanyImageSize](
	[image_size_id] [int] IDENTITY(1,1) NOT NULL,
	[company_id] [char](24) NOT NULL,
	[width] [int] NOT NULL,
	[height] [int] NOT NULL,
	[path] [nvarchar](2048) NOT NULL,
 CONSTRAINT [PK_CompanyImageSize] PRIMARY KEY CLUSTERED 
(
	[image_size_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ExternalLink]    Script Date: 28.11.2026 12:20:33 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ExternalLink](
	[external_link_id] [int] IDENTITY(1,1) NOT NULL,
	[company_id] [char](24) NOT NULL,
	[external_url] [nvarchar](2048) NOT NULL,
	[title] [nvarchar](200) NULL,
 CONSTRAINT [PK_ExternalLink] PRIMARY KEY CLUSTERED 
(
	[external_link_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Screenshot]    Script Date: 28.11.2026 12:20:33 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Screenshot](
	[screenshot_id] [int] IDENTITY(1,1) NOT NULL,
	[company_id] [char](24) NOT NULL,
	[attribution] [nvarchar](max) NULL,
 CONSTRAINT [PK_Screenshot] PRIMARY KEY CLUSTERED 
(
	[screenshot_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ScreenshotSize]    Script Date: 28.11.2026 12:20:33 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ScreenshotSize](
	[screenshot_size_id] [int] IDENTITY(1,1) NOT NULL,
	[screenshot_id] [int] NOT NULL,
	[width] [int] NOT NULL,
	[height] [int] NOT NULL,
	[path] [nvarchar](2048) NOT NULL,
 CONSTRAINT [PK_ScreenshotSize] PRIMARY KEY CLUSTERED 
(
	[screenshot_size_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[VideoEmbed]    Script Date: 28.11.2026 12:20:33 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[VideoEmbed](
	[video_embed_id] [int] IDENTITY(1,1) NOT NULL,
	[company_id] [char](24) NOT NULL,
	[embed_code] [nvarchar](max) NOT NULL,
	[description] [nvarchar](max) NULL,
 CONSTRAINT [PK_VideoEmbed] PRIMARY KEY CLUSTERED 
(
	[video_embed_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
ALTER TABLE [dbo].[CompanyImage]  WITH CHECK ADD  CONSTRAINT [FK_CompanyImage_Company] FOREIGN KEY([company_id])
REFERENCES [dbo].[Company] ([company_id])
GO
ALTER TABLE [dbo].[CompanyImage] CHECK CONSTRAINT [FK_CompanyImage_Company]
GO
ALTER TABLE [dbo].[CompanyImageSize]  WITH CHECK ADD  CONSTRAINT [FK_CompanyImageSize_Company] FOREIGN KEY([company_id])
REFERENCES [dbo].[Company] ([company_id])
GO
ALTER TABLE [dbo].[CompanyImageSize] CHECK CONSTRAINT [FK_CompanyImageSize_Company]
GO
ALTER TABLE [dbo].[ExternalLink]  WITH CHECK ADD  CONSTRAINT [FK_ExternalLink_Company] FOREIGN KEY([company_id])
REFERENCES [dbo].[Company] ([company_id])
GO
ALTER TABLE [dbo].[ExternalLink] CHECK CONSTRAINT [FK_ExternalLink_Company]
GO
ALTER TABLE [dbo].[Screenshot]  WITH CHECK ADD  CONSTRAINT [FK_Screenshot_Company] FOREIGN KEY([company_id])
REFERENCES [dbo].[Company] ([company_id])
GO
ALTER TABLE [dbo].[Screenshot] CHECK CONSTRAINT [FK_Screenshot_Company]
GO
ALTER TABLE [dbo].[ScreenshotSize]  WITH CHECK ADD  CONSTRAINT [FK_ScreenshotSize_Screenshot] FOREIGN KEY([screenshot_id])
REFERENCES [dbo].[Screenshot] ([screenshot_id])
GO
ALTER TABLE [dbo].[ScreenshotSize] CHECK CONSTRAINT [FK_ScreenshotSize_Screenshot]
GO
ALTER TABLE [dbo].[VideoEmbed]  WITH CHECK ADD  CONSTRAINT [FK_VideoEmbed_Company] FOREIGN KEY([company_id])
REFERENCES [dbo].[Company] ([company_id])
GO
ALTER TABLE [dbo].[VideoEmbed] CHECK CONSTRAINT [FK_VideoEmbed_Company]
GO
ALTER TABLE [dbo].[CompanyImageSize]  WITH CHECK ADD  CONSTRAINT [CK_CompanyImageSize_width_height_g_0] CHECK  (([width]>(0) AND [height]>(0)))
GO
ALTER TABLE [dbo].[CompanyImageSize] CHECK CONSTRAINT [CK_CompanyImageSize_width_height_g_0]
GO
ALTER TABLE [dbo].[ScreenshotSize]  WITH CHECK ADD  CONSTRAINT [CK_ScreenshotSize_width_height_g_0] CHECK  (([width]>(0) AND [height]>(0)))
GO
ALTER TABLE [dbo].[ScreenshotSize] CHECK CONSTRAINT [CK_ScreenshotSize_width_height_g_0]
GO
