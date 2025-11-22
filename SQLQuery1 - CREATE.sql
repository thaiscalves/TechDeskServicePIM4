-- #######################################################
-- # SCRIPT COMPLETO - TECHDESK SERVICE APP
-- # Banco de dados para aplicativo Android
-- # Categorias: Acessos, Software, Hardware, Rede, 
-- #             Manutenção Preventiva, Solicitações Gerais
-- #######################################################

-- Criar banco
CREATE DATABASE TechDeskServiceAppDB;
GO

USE TechDeskServiceAppDB;
GO

-- #######################################################
-- # CRIAR TABELAS
-- #######################################################

CREATE TABLE Usuario (
    ID_usuario INT IDENTITY(1,1) PRIMARY KEY,
    nome_usuario VARCHAR(100) NOT NULL,
    email_usuario VARCHAR(100) NOT NULL UNIQUE,
    senha_usuario VARCHAR(200) NOT NULL DEFAULT '123456',
    setor_usuario VARCHAR(50),
    TipoUsuario VARCHAR(50) DEFAULT 'Usuario',
    DataCriacao DATETIME DEFAULT GETDATE(),
    Ativo BIT DEFAULT 1
);
GO

CREATE TABLE Tecnico (
    ID_tecnico INT IDENTITY(1,1) PRIMARY KEY,
    nome_tecnico VARCHAR(100) NOT NULL,
    email_tecnico VARCHAR(100) NOT NULL UNIQUE,
    senha_tecnico VARCHAR(200) NOT NULL DEFAULT '123456',
    especialidade_tecnico VARCHAR(100),
    nivel_tecnico INT DEFAULT 1,
    TipoUsuario VARCHAR(50) NOT NULL DEFAULT 'Tecnico',
    DataCriacao DATETIME DEFAULT GETDATE(),
    Ativo BIT DEFAULT 1
);
GO

CREATE TABLE Categoria (
    ID_categoria INT IDENTITY(1,1) PRIMARY KEY,
    tipo_servico VARCHAR(100) NOT NULL,
    sub_tipo_servico VARCHAR(100),
    descricao_categoria NVARCHAR(MAX),
    especialidade_responsavel VARCHAR(100)
);
GO

CREATE TABLE Prioridade (
    ID_prioridade INT IDENTITY(1,1) PRIMARY KEY,
    descricao VARCHAR(50) NOT NULL,
    tempo_max_resposta TIME,
    nivel_prioridade INT
);
GO

CREATE TABLE Status (
    ID_status INT IDENTITY(1,1) PRIMARY KEY,
    descricao_status VARCHAR(50) NOT NULL
);
GO

CREATE TABLE Chamado (
    ID_chamado INT IDENTITY(1,1) PRIMARY KEY,
    ID_usuario INT NOT NULL,
    titulo_chamado VARCHAR(200) NOT NULL,
    descricao_chamado NVARCHAR(MAX),
    data_abertura DATETIME2 DEFAULT GETDATE(),
    data_fechamento DATETIME2,
    ID_tecnico_atribuido INT,
    ID_categoria INT,
    ID_prioridade INT,
    ID_status INT DEFAULT 1,
    FOREIGN KEY (ID_usuario) REFERENCES Usuario(ID_usuario),
    FOREIGN KEY (ID_tecnico_atribuido) REFERENCES Tecnico(ID_tecnico),
    FOREIGN KEY (ID_categoria) REFERENCES Categoria(ID_categoria),
    FOREIGN KEY (ID_prioridade) REFERENCES Prioridade(ID_prioridade),
    FOREIGN KEY (ID_status) REFERENCES Status(ID_status)
);
GO

CREATE TABLE Feedback (
    ID_feedback INT IDENTITY(1,1) PRIMARY KEY,
    ID_chamado INT NOT NULL,
    ID_usuario INT NOT NULL,
    avaliacao INT CHECK (avaliacao BETWEEN 1 AND 5),
    comentario_feedback NVARCHAR(MAX),
    data_feedback DATETIME2 DEFAULT GETDATE(),
    FOREIGN KEY (ID_chamado) REFERENCES Chamado(ID_chamado),
    FOREIGN KEY (ID_usuario) REFERENCES Usuario(ID_usuario)
);
GO

CREATE TABLE Anexo (
    ID_anexo INT IDENTITY(1,1) PRIMARY KEY,
    ID_chamado INT,
    nome_anexo VARCHAR(100) NOT NULL,
    caminho_anexo VARCHAR(255) NOT NULL,
    tipo_anexo VARCHAR(50),
    data_upload DATETIME2 DEFAULT GETDATE(),
    FOREIGN KEY (ID_chamado) REFERENCES Chamado(ID_chamado)
);
GO

PRINT '✅ Tabelas criadas!';
GO