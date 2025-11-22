-- #######################################################
-- # INSERIR CHAMADOS DE TESTE
-- #######################################################
INSERT INTO Chamado (ID_usuario, titulo_chamado, descricao_chamado, ID_categoria, ID_prioridade, ID_status, ID_tecnico_atribuido) VALUES
(1, 'Computador não liga', 'Meu computador não liga desde ontem.', 10, 2, 1, 6),
(2, 'Monitor piscando', 'O monitor fica piscando.', 11, 3, 2, 5),
(3, 'Instalar Office', 'Preciso do Office instalado.', 6, 4, 1, 3),
(4, 'Sistema com erro', 'O sistema está com erro.', 8, 2, 2, 3),
(5, 'Criar novo usuário', 'Novo funcionário precisa de acesso.', 1, 3, 1, 1),
(6, 'Internet lenta', 'A internet está muito lenta.', 18, 3, 1, 7),
(1, 'Dúvida sobre backup', 'Como faço backup?', 24, 4, 1, NULL),
(2, 'Impressora offline', 'A impressora não imprime.', 12, 3, 1, NULL);
GO

PRINT '✅ Chamados inseridos!';
GO