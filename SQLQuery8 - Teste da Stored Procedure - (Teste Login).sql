-- Teste de login de Usuário Comum (Tabela Usuario)
EXEC sp_Login @Email = 'joao.pedro@empresa.com', @Senha = '123456';
/* Resultado esperado:
ID_Autor | Nome               | Email                   | TipoUsuario | Detalhe
1        | João Pedro Silva   | joao.pedro@empresa.com  | Usuario     | Financeiro
*/

-- Teste de login de Técnico (Tabela Tecnico)
EXEC sp_Login @Email = 'eduardo@techdesk.com', @Senha = '123456';
/* Resultado esperado:
ID_Autor | Nome              | Email                   | TipoUsuario | Detalhe
3        | Eduardo Almeida   | eduardo@techdesk.com    | Tecnico     | Software
*/

-- Teste de login de Administrador (Tabela Tecnico)
EXEC sp_Login @Email = 'admin@techdesk.com', @Senha = '123456';
/* Resultado esperado:
ID_Autor | Nome                    | Email                  | TipoUsuario | Detalhe
11       | Administrador Geral     | admin@techdesk.com     | Admin       | Todos
*/

-- Teste de Falha
EXEC sp_Login @Email = 'naoexiste@techdesk.com', @Senha = 'senhaerrada';
-- Resultado esperado: Nenhuma linha.