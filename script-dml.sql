
-- =====================================================
-- CENÁRIO 1: PREPARAÇÃO E CONFIGURAÇÃO DO HOTEL
-- Antes de abrir as portas, a administração cadastrou
-- os quartos, funcionários e serviços oferecidos.
-- =====================================================

INSERT INTO Quartos
(numeroQuarto, numeroAndar, ocupacaoMax, aceitaPet, disponivel, descricao, valorQuarto)
VALUES
(101, 1, 2, FALSE, TRUE, 'Quarto duplo com cama de casal e banheiro privativo', 180.00),
(102, 1, 3, TRUE, TRUE, 'Quarto triplo que aceita animais de estimacao', 250.00),
(201, 2, 4, TRUE, TRUE, 'Quarto familiar com duas camas de casal', 350.00),
(202, 2, 2, FALSE, TRUE, 'Quarto standard com vista para o jardim', 200.00),
(301, 3, 5, TRUE, TRUE, 'Suite ampla para familias e grupos', 450.00);

INSERT INTO Funcionarios
(nome, CPF, telefone, cargo, dataContratacao, salario, status)
VALUES
('Roberto Almeida', '23456789012', '84988880001', 'Gerente', '2025-01-10', 4500.00, 'Ativo'),
('Juliana Costa', '23456789013', '84988880002', 'Recepcionista', '2025-02-15', 2200.00, 'Ativo'),
('Pedro Henrique Lima', '23456789014', '84988880003', 'Recepcionista', '2025-03-20', 2200.00, 'Ativo'),
('Ana Paula Martins', '23456789015', '84988880004', 'Camareira', '2025-04-05', 1800.00, 'Ativo'),
('Marcos Vinicius Rocha', '23456789016', '84988880005', 'Atendente', '2025-05-12', 1900.00, 'Ativo');

INSERT INTO Servicos (nome, descricao, valor, disponivel)
VALUES
('Cafe da manha', 'Refeicao completa servida pela manha', 30.00, TRUE),
('Lavanderia', 'Servico de lavagem e secagem de roupas', 25.00, TRUE),
('Estacionamento', 'Diaria de estacionamento para veiculos', 20.00, TRUE),
('Passeio turistico', 'Passeio guiado pelos principais pontos da regiao', 80.00, TRUE),
('Servico de quarto', 'Entrega de alimentos e bebidas no quarto', 15.00, TRUE);

-- =====================================================
-- CENÁRIO 2: CHEGADA DOS PRIMEIROS HÓSPEDES
-- Cinco clientes realizaram seus cadastros no hotel.
-- =====================================================

INSERT INTO Hospedes
(nome, CPF, telefone, email, temPet, status)
VALUES
('Carlos Eduardo Silva', '12345678901', '84999990001', 'carlos.silva@email.com', FALSE, 'Ativo'),
('Maria Fernanda Oliveira', '12345678902', '84999990002', 'maria.oliveira@email.com', TRUE, 'Ativo'),
('Joao Pedro Santos', '12345678903', '84999990003', 'joao.santos@email.com', FALSE, 'Ativo'),
('Beatriz Rodrigues Souza', '12345678904', '84999990004', 'beatriz.souza@email.com', TRUE, 'Ativo'),
('Lucas Gabriel Ferreira', '12345678905', '84999990005', 'lucas.ferreira@email.com', FALSE, 'Ativo');

-- =====================================================
-- CENÁRIO 3: REALIZAÇÃO DAS PRIMEIRAS RESERVAS
-- Os hóspedes reservaram quartos com datas e valores
-- definidos, com atendimento dos funcionários.
-- =====================================================

INSERT INTO Reserva
(dataEntrada, dataSaida, valor, status, idHospede, idQuarto, idFuncionario)
VALUES
('2026-11-01', '2026-11-03', 360.00, 'Concluida', 1, 1, 2),
('2026-11-05', '2026-11-08', 750.00, 'Concluida', 2, 2, 3),
('2026-11-10', '2026-11-12', 700.00, 'Concluida', 3, 3, 2),
('2026-11-15', '2026-11-18', 600.00, 'Concluida', 4, 4, 3),
('2026-11-20', '2026-11-22', 900.00, 'Concluida', 5, 5, 2);

-- =====================================================
-- CENÁRIO 4: CONFIRMAÇÃO DOS PAGAMENTOS
-- Os hóspedes pagaram suas reservas usando diferentes
-- formas de pagamento.
-- =====================================================

INSERT INTO Pagamentos
(dataPagamento, formaPagamento, valorPago, status, idReserva)
VALUES
('2026-10-28', 'Cartao de credito', 360.00, 'Aprovado', 1),
('2026-11-02', 'PIX', 750.00, 'Aprovado', 2),
('2026-11-08', 'Dinheiro', 700.00, 'Aprovado', 3),
('2026-11-12', 'Cartao de debito', 600.00, 'Aprovado', 4),
('2026-11-17', 'PIX', 900.00, 'Aprovado', 5);

-- =====================================================
-- CENÁRIO 5: CONSUMO DOS SERVIÇOS EXTRAS
-- Durante as hospedagens, os clientes utilizaram
-- serviços adicionais oferecidos pelo hotel.
-- =====================================================

INSERT INTO Consumo
(dataConsumo, quantidade, valorTotal, observacao, idReserva, idServico)
VALUES
('2026-11-02', 2, 60.00, 'Dois cafes da manha durante a hospedagem', 1, 1),
('2026-11-06', 1, 25.00, 'Lavagem de roupas do hospede', 2, 2),
('2026-11-11', 2, 40.00, 'Duas diarias de estacionamento', 3, 3),
('2026-11-16', 1, 80.00, 'Passeio turistico realizado na regiao', 4, 4),
('2026-11-21', 2, 30.00, 'Dois pedidos de servico de quarto', 5, 5);

-- =====================================================
-- CENÁRIO 6: AVALIAÇÃO DOS HÓSPEDES
-- Após as hospedagens, os clientes avaliaram o hotel
-- e a equipe registrou as respostas.
-- =====================================================

INSERT INTO Avaliacoes
(nota, comentario, dataAvaliacao, respostaHotel, idHospede, idReserva)
VALUES
(5, 'Excelente atendimento e quarto muito confortavel.', '2026-11-03', 'Agradecemos pela avaliacao e esperamos seu retorno.', 1, 1),
(4, 'Gostei bastante da hospedagem e do atendimento.', '2026-11-08', 'Obrigado pela avaliacao. Vamos continuar melhorando.', 2, 2),
(5, 'Otima estrutura e boa localizacao.', '2026-11-12', 'Ficamos felizes com sua experiencia.', 3, 3),
(4, 'Hotel organizado e funcionarios atenciosos.', '2026-11-18', 'Agradecemos por compartilhar sua experiencia.', 4, 4),
(5, 'Uma excelente experiencia para minha viagem.', '2026-11-22', 'Sera um prazer receber voce novamente.', 5, 5);

-- =====================================================
-- CENÁRIO 7: CADASTRO DE UM HÓSPEDE SEM RESERVA
--
-- Uma pessoa entrou em contato para conhecer o hotel,
-- realizou o cadastro, mas ainda não confirmou hospedagem.
-- O registro permitirá identificar clientes potenciais.
-- =====================================================
INSERT INTO Hospedes
(nome, CPF, telefone, email, temPet, status)
VALUES
('Renata Alves Martins', '12345678906', '84999990006',
 'renata.martins@email.com', FALSE, 'Ativo');


-- =====================================================
-- CENÁRIO 8: REGISTROS DE TESTE ESQUECIDOS NA PRODUÇÃO
--
-- Três consumos temporários foram gravados durante testes
-- de integração. Serão investigados no script-dql.sql e
-- excluídos somente após confirmar suas PRIMARY KEYS.
-- =====================================================
INSERT INTO Consumo
(dataConsumo, quantidade, valorTotal, observacao, idReserva, idServico)
VALUES
('2026-12-10', 1, 0.00, 'TESTE AUDITORIA - consumo temporario A', 1, 1),
('2026-12-10', 1, 0.00, 'TESTE AUDITORIA - consumo temporario B', 2, 2),
('2026-12-10', 1, 0.00, 'TESTE AUDITORIA - consumo temporario C', 3, 3);


-- =====================================================
-- CENÁRIO 9: AUDITORIA E ATUALIZAÇÃO CADASTRAL/OPERACIONAL
--
-- Execute estes UPDATEs somente depois de executar os
-- SELECTs de investigação no script-dql.sql.
-- Os IDs abaixo são os resultados esperados numa execução
-- limpa. Se o SGBD retornar outros IDs, use os IDs reais.
-- =====================================================

-- Atualização 1: corrigir telefone e registrar revisão cadastral.
UPDATE Hospedes
SET telefone = '84997770001',
    dataUltimaAtualizacao = '2026-12-16'
WHERE idHospede = 1;

-- Atualização 2: corrigir telefone e registrar revisão cadastral.
UPDATE Hospedes
SET telefone = '84997770002',
    dataUltimaAtualizacao = '2026-12-16'
WHERE idHospede = 2;

-- Atualização 3: reajustar valor e registrar manutenção do quarto 101.
UPDATE Quartos
SET valorQuarto = 190.00,
    observacaoManutencao = 'Revisao eletrica e troca de roupa de cama em dezembro de 2026',
    descricao = 'Quarto duplo reformado com cama de casal e banheiro privativo'
WHERE idQuarto = 1;

-- Atualização 4: reajustar valor e registrar manutenção do quarto 102.
UPDATE Quartos
SET valorQuarto = 270.00,
    observacaoManutencao = 'Ar-condicionado revisado em dezembro de 2026',
    descricao = 'Quarto triplo revisado, aceita animais de estimacao'
WHERE idQuarto = 2;

-- Atualização 5: atualizar telefone da recepcionista Juliana Costa.
UPDATE Funcionarios
SET telefone = '84987770002'
WHERE idFuncionario = 2;

-- Atualização 6: atualizar telefone do recepcionista Pedro Henrique Lima.
UPDATE Funcionarios
SET telefone = '84987770003'
WHERE idFuncionario = 3;

-- Atualização 7: reajustar o preço do café da manhã.
UPDATE Servicos
SET valor = 35.00
WHERE idServico = 1;

-- Atualização 8: reajustar o preço da lavanderia.
UPDATE Servicos
SET valor = 28.00
WHERE idServico = 2;


-- =====================================================
-- CENÁRIO 10: EXPURGO DE REGISTROS INVÁLIDOS
--
-- Execute somente depois da investigação de exclusão
-- no script-dql.sql e confirme os IDs retornados.
-- Em uma execução limpa, os IDs esperados são 6, 7 e 8.
-- =====================================================
DELETE FROM Consumo WHERE idConsumo = 6;
DELETE FROM Consumo WHERE idConsumo = 7;
DELETE FROM Consumo WHERE idConsumo = 8;
