-- #######################################################
-- # SP_LOGIN
-- # Autentica o usuário em ambas as tabelas (Usuario e Tecnico)
-- # e retorna o perfil para o Android.
-- #######################################################

CREATE PROCEDURE sp_Login
    @Email VARCHAR(100),
    @Senha VARCHAR(200)
AS
BEGIN
    SET NOCOUNT ON;

    -- 1. Tenta encontrar na tabela USUARIO
    SELECT
        ID_usuario AS ID_Autor,
        nome_usuario AS Nome,
        email_usuario AS Email,
        TipoUsuario,
        setor_usuario AS Detalhe
    FROM Usuario
    WHERE email_usuario = @Email AND senha_usuario = @Senha AND Ativo = 1;

    -- Se encontrou um Usuário Comum, a SP para aqui.
    IF @@ROWCOUNT > 0
        RETURN 0;

    -- 2. Tenta encontrar na tabela TECNICO
    SELECT
        ID_tecnico AS ID_Autor,
        nome_tecnico AS Nome,
        email_tecnico AS Email,
        TipoUsuario,
        especialidade_tecnico AS Detalhe
    FROM Tecnico
    WHERE email_tecnico = @Email AND senha_tecnico = @Senha AND Ativo = 1;

    -- Se encontrou um Técnico ou Admin
    IF @@ROWCOUNT > 0
        RETURN 0;

    -- 3. Se não encontrou em nenhuma tabela, retorna vazio (Falha no Login)
    RETURN 1; -- 1 pode indicar falha (o Android recebe um resultado vazio)
END
GO