CREATE VIEW vw_DetalhesChamados AS
SELECT 
    C.ID_chamado,
    C.titulo_chamado AS Titulo,
    U.nome_usuario AS Solicitante,
    U.setor_usuario AS SetorSolicitante,
    T.nome_tecnico AS TecnicoAtribuido,
    T.especialidade_tecnico AS EspecialidadeTec,
    Cat.tipo_servico AS CategoriaPrincipal,
    Cat.sub_tipo_servico AS SubTipo,
    P.descricao AS Prioridade,
    S.descricao_status AS StatusAtual,
    C.data_abertura AS Abertura,
    C.data_fechamento AS Fechamento
FROM Chamado C
INNER JOIN Usuario U ON C.ID_usuario = U.ID_usuario
LEFT JOIN Tecnico T ON C.ID_tecnico_atribuido = T.ID_tecnico -- LEFT JOIN para chamados não atribuídos (na fila)
INNER JOIN Categoria Cat ON C.ID_categoria = Cat.ID_categoria
INNER JOIN Prioridade P ON C.ID_prioridade = P.ID_prioridade
INNER JOIN Status S ON C.ID_status = S.ID_status;
GO

-- Para mostrar o resultado final da View:
SELECT * FROM vw_DetalhesChamados ORDER BY ID_chamado DESC;