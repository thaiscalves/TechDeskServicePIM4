-- #######################################################
-- # INSERIR PRIORIDADES
-- #######################################################
INSERT INTO Prioridade (descricao, tempo_max_resposta, nivel_prioridade) VALUES 
('Urgente', '00:30:00', 1),
('Alta', '02:00:00', 2),
('Média', '08:00:00', 3),
('Baixa', '24:00:00', 4);
GO

-- #######################################################
-- # INSERIR STATUS
-- #######################################################
INSERT INTO Status (descricao_status) VALUES 
('Aberto'),
('Em Andamento'),
('Pendente'),
('Aguardando Usuário'),
('Concluído'),
('Cancelado');
GO

