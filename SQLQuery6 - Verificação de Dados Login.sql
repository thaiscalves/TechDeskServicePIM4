-- #######################################################
-- # VERIFICAR DADOS
-- #######################################################
PRINT '';

PRINT '========================================';
PRINT '       RESUMO DO BANCO DE DADOS';
PRINT '========================================';

SELECT 'Usuários' AS Tabela, COUNT(*) AS Total FROM Usuario
UNION ALL SELECT 'Técnicos', COUNT(*) FROM Tecnico WHERE TipoUsuario = 'Tecnico'
UNION ALL SELECT 'Administradores', COUNT(*) FROM Tecnico WHERE TipoUsuario = 'Admin'
UNION ALL SELECT 'Categorias', COUNT(*) FROM Categoria
UNION ALL SELECT 'Chamados', COUNT(*) FROM Chamado;
GO

SELECT especialidade_tecnico AS Especialidade, COUNT(*) AS Qtd 
FROM Tecnico WHERE TipoUsuario = 'Tecnico'
GROUP BY especialidade_tecnico;
GO

SELECT tipo_servico AS Categoria, COUNT(*) AS Qtd 
FROM Categoria GROUP BY tipo_servico;
GO

PRINT '';
PRINT '✅✅✅ BANCO DE DADOS CRIADO COM SUCESSO! ✅✅✅';
GO