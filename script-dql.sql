-- =====================================================
-- INVESTIGAÇÃO PARA OS AJUSTES (UPDATES)
--
-- Execute esta parte depois dos INSERTs iniciais e dos
-- INSERTs dos Cenários 7 e 8 do script-dml.sql, mas antes
-- de executar os UPDATEs e DELETEs desse arquivo.
-- Os resultados comentados são os esperados em uma
-- execução limpa do banco; confira os resultados reais.
-- =====================================================

-- Investigação 1: localizar Carlos Eduardo Silva pelo CPF.
SELECT idHospede, nome, CPF, telefone, dataUltimaAtualizacao
FROM Hospedes
WHERE CPF = '12345678901';

-- Resultado esperado em uma execução limpa:
-- idHospede | nome                 | CPF         | telefone    | dataUltimaAtualizacao
-- 1         | Carlos Eduardo Silva | 12345678901 | 84999990001 | 2026-12-16

-- Investigação 2: localizar Maria Fernanda Oliveira pelo CPF.
SELECT idHospede, nome, CPF, telefone, dataUltimaAtualizacao
FROM Hospedes
WHERE CPF = '12345678902';

-- Resultado esperado em uma execução limpa:
-- idHospede | nome                    | CPF         | telefone    | dataUltimaAtualizacao
-- 2         | Maria Fernanda Oliveira | 12345678902 | 84999990002 | 2026-12-16

-- Investigação 3: localizar o quarto 101.
SELECT idQuarto, numeroQuarto, valorQuarto, descricao, observacaoManutencao
FROM Quartos
WHERE numeroQuarto = 101 AND numeroAndar = 1;

-- Resultado esperado em uma execução limpa:
-- idQuarto | numeroQuarto | valorQuarto | descricao                                           | observacaoManutencao
-- 1        | 101          | 180.00      | Quarto duplo com cama de casal e banheiro privativo | Sem observacoes

-- Investigação 4: localizar o quarto 102.
SELECT idQuarto, numeroQuarto, valorQuarto, descricao, observacaoManutencao
FROM Quartos
WHERE numeroQuarto = 102 AND numeroAndar = 1;

-- Resultado esperado em uma execução limpa:
-- idQuarto | numeroQuarto | valorQuarto | descricao                                     | observacaoManutencao
-- 2        | 102          | 250.00      | Quarto triplo que aceita animais de estimacao | Sem observacoes

-- Investigação 5: localizar a funcionária Juliana Costa pelo CPF.
SELECT idFuncionario, nome, CPF, telefone, cargo
FROM Funcionarios
WHERE CPF = '23456789013';

-- Resultado esperado em uma execução limpa:
-- idFuncionario | nome          | CPF         | telefone    | cargo
-- 2             | Juliana Costa | 23456789013 | 84988880002 | Recepcionista

-- Investigação 6: localizar o funcionário Pedro Henrique Lima pelo CPF.
SELECT idFuncionario, nome, CPF, telefone, cargo
FROM Funcionarios
WHERE CPF = '23456789014';

-- Resultado esperado em uma execução limpa:
-- idFuncionario | nome                | CPF         | telefone    | cargo
-- 3             | Pedro Henrique Lima | 23456789014 | 84988880003 | Recepcionista

-- Investigação 7: localizar o serviço Café da manhã.
SELECT idServico, nome, valor, disponivel
FROM Servicos
WHERE nome = 'Cafe da manha';

-- Resultado esperado em uma execução limpa:
-- idServico | nome          | valor | disponivel
-- 1         | Cafe da manha | 30.00 | 1

-- Investigação 8: localizar o serviço Lavanderia.
SELECT idServico, nome, valor, disponivel
FROM Servicos
WHERE nome = 'Lavanderia';

-- Resultado esperado em uma execução limpa:
-- idServico | nome       | valor | disponivel
-- 2         | Lavanderia | 25.00 | 1


-- =====================================================
-- INVESTIGAÇÃO PARA EXCLUSÃO (DELETES)
--
-- Execute depois dos INSERTs dos registros de teste no
-- Cenário 8 do script-dml.sql e antes dos DELETEs.
-- =====================================================

-- Localizar os três consumos temporários e descobrir
-- seus IDs reais antes de excluí-los.
SELECT idConsumo, dataConsumo, quantidade, valorTotal,
       observacao, idReserva, idServico
FROM Consumo
WHERE observacao LIKE 'TESTE AUDITORIA - consumo temporario%'
ORDER BY idConsumo;

-- Resultado esperado em uma execução limpa:
-- idConsumo | dataConsumo | quantidade | valorTotal | observacao                             | idReserva | idServico
-- 6         | 2026-12-10  | 1          | 0.00       | TESTE AUDITORIA - consumo temporario A | 1         | 1
-- 7         | 2026-12-10  | 1          | 0.00       | TESTE AUDITORIA - consumo temporario B | 2         | 2
-- 8         | 2026-12-10  | 1          | 0.00       | TESTE AUDITORIA - consumo temporario C | 3         | 3

-- Verificar se as reservas e os serviços associados existem.
SELECT c.idConsumo, c.observacao,
       r.idReserva, s.idServico, s.nome AS servico
FROM Consumo c
LEFT JOIN Reserva r ON c.idReserva = r.idReserva
LEFT JOIN Servicos s ON c.idServico = s.idServico
WHERE c.observacao LIKE 'TESTE AUDITORIA - consumo temporario%'
ORDER BY c.idConsumo;

-- Resultado esperado em uma execução limpa:
-- idConsumo | observacao                             | idReserva | idServico | servico
-- 6         | TESTE AUDITORIA - consumo temporario A | 1         | 1         | Cafe da manha
-- 7         | TESTE AUDITORIA - consumo temporario B | 2         | 2         | Lavanderia
-- 8         | TESTE AUDITORIA - consumo temporario C | 3         | 3         | Estacionamento

-- Verificar se alguma tabela filha possui FK para Consumo.
SELECT TABLE_NAME, COLUMN_NAME, CONSTRAINT_NAME
FROM information_schema.KEY_COLUMN_USAGE
WHERE REFERENCED_TABLE_SCHEMA = DATABASE()
  AND REFERENCED_TABLE_NAME = 'Consumo';

-- Resultado esperado: nenhuma linha retornada.
-- Ordem de exclusão: somente Consumo. Não há tabelas filhas
-- referenciando Consumo; Consumo é filha de Reserva e Servicos.


-- =====================================================
-- RELATÓRIOS GERENCIAIS
--
-- Execute esta seção somente depois de concluir os UPDATEs
-- e DELETEs do script-dml.sql.
-- =====================================================

-- 3.1 RELATÓRIO DE CRUZAMENTO COMPLETO
-- Pergunta de negócio: quais hóspedes reservaram quartos,
-- quem os atendeu e quais serviços extras foram consumidos?
-- Ordena pela data de entrada mais recente e pelo maior valor.
SELECT
    h.nome AS hospede,
    r.idReserva AS codigoReserva,
    r.dataEntrada,
    r.dataSaida,
    q.numeroQuarto,
    f.nome AS funcionarioResponsavel,
    s.nome AS servicoConsumido,
    r.valor AS valorHospedagem,
    c.valorTotal AS valorServico
FROM Reserva r
INNER JOIN Hospedes h ON r.idHospede = h.idHospede
INNER JOIN Quartos q ON r.idQuarto = q.idQuarto
INNER JOIN Funcionarios f ON r.idFuncionario = f.idFuncionario
INNER JOIN Consumo c ON c.idReserva = r.idReserva
INNER JOIN Servicos s ON c.idServico = s.idServico
ORDER BY r.dataEntrada DESC, r.valor DESC;

-- Resultado esperado após ajustes e expurgo:
-- Lucas Gabriel Ferreira  | 5 | 2026-11-20 | 2026-11-22 | 301 | Juliana Costa         | Servico de quarto | 900.00 | 30.00
-- Beatriz Rodrigues Souza | 4 | 2026-11-15 | 2026-11-18 | 202 | Pedro Henrique Lima   | Passeio turistico  | 600.00 | 80.00
-- Joao Pedro Santos       | 3 | 2026-11-10 | 2026-11-12 | 201 | Juliana Costa         | Estacionamento     | 700.00 | 40.00
-- Maria Fernanda Oliveira| 2 | 2026-11-05 | 2026-11-08 | 102 | Pedro Henrique Lima   | Lavanderia         | 750.00 | 25.00
-- Carlos Eduardo Silva  | 1 | 2026-11-01 | 2026-11-03 | 101 | Juliana Costa         | Cafe da manha      | 360.00 | 60.00

-- 3.2 RELATÓRIO DE OCIOSIDADE
-- Pergunta de negócio: quais hóspedes estão cadastrados,
-- mas ainda não realizaram reservas nem possuem avaliações?
SELECT
    h.idHospede,
    h.nome,
    h.email,
    h.telefone
FROM Hospedes h
LEFT JOIN Reserva r ON h.idHospede = r.idHospede
LEFT JOIN Avaliacoes a ON h.idHospede = a.idHospede
WHERE r.idReserva IS NULL
  AND a.idAvaliacao IS NULL
ORDER BY h.nome ASC;

-- Resultado esperado após ajustes e expurgo:
-- 6 | Renata Alves Martins | renata.martins@email.com | 84999990006

-- 3.3 RELATÓRIO DE INDICADORES POR FUNCIONÁRIO
-- Pergunta de negócio: quantas reservas cada funcionário
-- atendeu, quanto recebeu e qual foi o ticket médio?
SELECT
    f.idFuncionario,
    f.nome AS funcionario,
    COUNT(r.idReserva) AS quantidadeReservas,
    SUM(p.valorPago) AS totalRecebido,
    AVG(p.valorPago) AS ticketMedio
FROM Funcionarios f
INNER JOIN Reserva r ON f.idFuncionario = r.idFuncionario
INNER JOIN Pagamentos p ON r.idReserva = p.idReserva
GROUP BY f.idFuncionario, f.nome
ORDER BY totalRecebido DESC;

-- Resultado esperado após ajustes e expurgo:
-- 2 | Juliana Costa       | 3 | 1960.00 | 653.333333
-- 3 | Pedro Henrique Lima | 2 | 1350.00 | 675.000000
