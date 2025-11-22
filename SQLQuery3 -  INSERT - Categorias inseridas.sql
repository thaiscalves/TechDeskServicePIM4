-- #######################################################
-- # INSERIR CATEGORIAS (Conforme Imagem do App)
-- #######################################################

-- ACESSOS
INSERT INTO Categoria (tipo_servico, sub_tipo_servico, descricao_categoria, especialidade_responsavel) VALUES 
('Acessos', 'Criar usuário', 'Criação de novo usuário', 'Acessos'),
('Acessos', 'Resetar senha', 'Esqueci a senha', 'Acessos'),
('Acessos', 'Resetar senha', 'Senha expirada', 'Acessos'),
('Acessos', 'Permissão', 'Solicitar permissão de acesso', 'Acessos'),
('Acessos', 'Bloqueio', 'Conta bloqueada', 'Acessos');
GO

-- SOFTWARE
INSERT INTO Categoria (tipo_servico, sub_tipo_servico, descricao_categoria, especialidade_responsavel) VALUES 
('Software', 'Instalação', 'Instalação de software', 'Software'),
('Software', 'Atualização', 'Atualização de software', 'Software'),
('Software', 'Erro em sistema', 'Sistema com erro', 'Software'),
('Software', 'Licença', 'Problemas com licença', 'Software');
GO

-- HARDWARE
INSERT INTO Categoria (tipo_servico, sub_tipo_servico, descricao_categoria, especialidade_responsavel) VALUES 
('Hardware', 'Computador', 'Computador não liga ou travando', 'Hardware'),
('Hardware', 'Monitor', 'Monitor com defeito', 'Hardware'),
('Hardware', 'Impressora', 'Problema com impressora', 'Hardware'),
('Hardware', 'Teclado/Mouse', 'Problema com periféricos', 'Hardware'),
('Hardware', 'Notebook', 'Problema com notebook', 'Hardware');
GO

-- REDE
INSERT INTO Categoria (tipo_servico, sub_tipo_servico, descricao_categoria, especialidade_responsavel) VALUES 
('Rede', 'Internet', 'Sem conexão de internet', 'Rede'),
('Rede', 'Wi-Fi', 'Problema com Wi-Fi', 'Rede'),
('Rede', 'VPN', 'Falha na conexão VPN', 'Rede'),
('Rede', 'Lentidão', 'Internet lenta', 'Rede');
GO

-- MANUTENÇÃO PREVENTIVA
INSERT INTO Categoria (tipo_servico, sub_tipo_servico, descricao_categoria, especialidade_responsavel) VALUES 
('Manutenção Preventiva', 'Limpeza', 'Limpeza de equipamento', 'Manutenção Preventiva'),
('Manutenção Preventiva', 'Verificação', 'Verificação periódica', 'Manutenção Preventiva'),
('Manutenção Preventiva', 'Backup', 'Backup de dados', 'Manutenção Preventiva');
GO

-- SOLICITAÇÕES GERAIS
INSERT INTO Categoria (tipo_servico, sub_tipo_servico, descricao_categoria, especialidade_responsavel) VALUES 
('Solicitações Gerais', 'Dúvida', 'Dúvida geral sobre TI', 'Solicitações Gerais'),
('Solicitações Gerais', 'Sugestão', 'Sugestão de melhoria', 'Solicitações Gerais'),
('Solicitações Gerais', 'Outros', 'Outras solicitações', 'Solicitações Gerais');
GO

PRINT '✅ Categorias inseridas!';
GO