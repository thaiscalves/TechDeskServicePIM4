-- #######################################################
-- # INSERIR USUÁRIOS (Colaboradores)
-- #######################################################
INSERT INTO Usuario (nome_usuario, email_usuario, senha_usuario, setor_usuario) VALUES 
('João Pedro Silva', 'joao.pedro@empresa.com', '123456', 'Financeiro'),
('Mariana Costa Lima', 'mariana.costa@empresa.com', '123456', 'RH'),
('Lucas Almeida Santos', 'lucas.almeida@empresa.com', '123456', 'TI'),
('Fernanda Rocha', 'fernanda.rocha@empresa.com', '123456', 'Marketing'),
('Carlos Eduardo', 'carlos.eduardo@empresa.com', '123456', 'Vendas'),
('Ana Paula Ferreira', 'ana.ferreira@empresa.com', '123456', 'Administrativo');
GO

PRINT '✅ Usuários inseridos!';
GO

-- #######################################################
-- # INSERIR TÉCNICOS (Por Especialidade)
-- #######################################################

-- ACESSOS
INSERT INTO Tecnico (nome_tecnico, email_tecnico, senha_tecnico, especialidade_tecnico, nivel_tecnico, TipoUsuario) VALUES 
('Debora Cristina', 'debora@techdesk.com', '123456', 'Acessos', 2, 'Tecnico'),
('Paulo Ricardo', 'paulo@techdesk.com', '123456', 'Acessos', 1, 'Tecnico');
GO

-- SOFTWARE
INSERT INTO Tecnico (nome_tecnico, email_tecnico, senha_tecnico, especialidade_tecnico, nivel_tecnico, TipoUsuario) VALUES 
('Eduardo Almeida', 'eduardo@techdesk.com', '123456', 'Software', 3, 'Tecnico'),
('Regina Alves', 'regina@techdesk.com', '123456', 'Software', 1, 'Tecnico');
GO

-- HARDWARE
INSERT INTO Tecnico (nome_tecnico, email_tecnico, senha_tecnico, especialidade_tecnico, nivel_tecnico, TipoUsuario) VALUES 
('Wesley Camargo', 'wesley@techdesk.com', '123456', 'Hardware', 2, 'Tecnico'),
('Lucas Martins', 'lucas.martins@techdesk.com', '123456', 'Hardware', 3, 'Tecnico');
GO

-- REDE
INSERT INTO Tecnico (nome_tecnico, email_tecnico, senha_tecnico, especialidade_tecnico, nivel_tecnico, TipoUsuario) VALUES 
('Erica Santos', 'erica@techdesk.com', '123456', 'Rede', 2, 'Tecnico'),
('Roberto Silva', 'roberto@techdesk.com', '123456', 'Rede', 1, 'Tecnico');
GO

-- MANUTENÇÃO PREVENTIVA
INSERT INTO Tecnico (nome_tecnico, email_tecnico, senha_tecnico, especialidade_tecnico, nivel_tecnico, TipoUsuario) VALUES 
('Marcos Oliveira', 'marcos@techdesk.com', '123456', 'Manutenção Preventiva', 2, 'Tecnico');
GO

-- SOLICITAÇÕES GERAIS
INSERT INTO Tecnico (nome_tecnico, email_tecnico, senha_tecnico, especialidade_tecnico, nivel_tecnico, TipoUsuario) VALUES 
('Carla Souza', 'carla@techdesk.com', '123456', 'Solicitações Gerais', 1, 'Tecnico');
GO

-- ADMINISTRADORES (veem TUDO)
INSERT INTO Tecnico (nome_tecnico, email_tecnico, senha_tecnico, especialidade_tecnico, nivel_tecnico, TipoUsuario) VALUES 
('Administrador Geral', 'admin@techdesk.com', '123456', 'Todos', 99, 'Admin'),
('Supervisor TI', 'supervisor@techdesk.com', '123456', 'Todos', 99, 'Admin');
GO

PRINT '✅ Técnicos e Admins inseridos!';
GO
