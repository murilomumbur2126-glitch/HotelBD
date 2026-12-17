DROP DATABASE IF EXISTS HotelDB;
CREATE DATABASE HotelDB;
USE HotelDB;

-- TABELA: HOSPEDES
CREATE TABLE Hospedes (
    idHospede INT UNSIGNED NOT NULL AUTO_INCREMENT,
    nome VARCHAR(125) NOT NULL,
    CPF VARCHAR(11) NOT NULL UNIQUE,
    telefone VARCHAR(11) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    temPet BOOLEAN NOT NULL DEFAULT FALSE,
    status VARCHAR(30) NOT NULL DEFAULT 'Ativo',
    PRIMARY KEY (idHospede)
);

-- TABELA: QUARTOS
CREATE TABLE Quartos (
    idQuarto INT UNSIGNED NOT NULL AUTO_INCREMENT,
    numeroQuarto INT NOT NULL,
    numeroAndar INT NOT NULL,
    ocupacaoMax INT NOT NULL,
    aceitaPet BOOLEAN NOT NULL DEFAULT FALSE,
    disponivel BOOLEAN NOT NULL DEFAULT TRUE,
    descricao VARCHAR(255),
    valorQuarto DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (idQuarto),
    UNIQUE (numeroQuarto, numeroAndar),
    CHECK (ocupacaoMax > 0),
    CHECK (valorQuarto >= 0)
);

-- TABELA: FUNCIONARIOS
CREATE TABLE Funcionarios (
    idFuncionario INT UNSIGNED NOT NULL AUTO_INCREMENT,
    nome VARCHAR(125) NOT NULL,
    CPF VARCHAR(11) NOT NULL UNIQUE,
    telefone VARCHAR(11) NOT NULL,
    cargo VARCHAR(60) NOT NULL,
    dataContratacao DATE NOT NULL,
    salario DECIMAL(10,2) NOT NULL,
    status VARCHAR(30) NOT NULL DEFAULT 'Ativo',
    PRIMARY KEY (idFuncionario),
    CHECK (salario >= 0)
);

-- TABELA: SERVICOS
CREATE TABLE Servicos (
    idServico INT UNSIGNED NOT NULL AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL UNIQUE,
    descricao VARCHAR(255),
    valor DECIMAL(10,2) NOT NULL,
    disponivel BOOLEAN NOT NULL DEFAULT TRUE,
    PRIMARY KEY (idServico),
    CHECK (valor >= 0)
);

-- TABELA: RESERVA
CREATE TABLE Reserva (
    idReserva INT UNSIGNED NOT NULL AUTO_INCREMENT,
    dataEntrada DATE NOT NULL,
    dataSaida DATE NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    status VARCHAR(30) NOT NULL DEFAULT 'Confirmada',
    idHospede INT UNSIGNED NOT NULL,
    idQuarto INT UNSIGNED NOT NULL,
    idFuncionario INT UNSIGNED NOT NULL,
    PRIMARY KEY (idReserva),
    CONSTRAINT fk_reserva_hospede FOREIGN KEY (idHospede) REFERENCES Hospedes(idHospede),
    CONSTRAINT fk_reserva_quarto FOREIGN KEY (idQuarto) REFERENCES Quartos(idQuarto),
    CONSTRAINT fk_reserva_funcionario FOREIGN KEY (idFuncionario) REFERENCES Funcionarios(idFuncionario),
    CHECK (dataSaida > dataEntrada),
    CHECK (valor >= 0)
);

-- TABELA: PAGAMENTOS
CREATE TABLE Pagamentos (
    idPagamento INT UNSIGNED NOT NULL AUTO_INCREMENT,
    dataPagamento DATE NOT NULL,
    formaPagamento VARCHAR(50) NOT NULL,
    valorPago DECIMAL(10,2) NOT NULL,
    status VARCHAR(30) NOT NULL DEFAULT 'Aprovado',
    idReserva INT UNSIGNED NOT NULL,
    PRIMARY KEY (idPagamento),
    CONSTRAINT fk_pagamento_reserva FOREIGN KEY (idReserva) REFERENCES Reserva(idReserva),
    CHECK (valorPago >= 0)
);

-- TABELA: CONSUMO
CREATE TABLE Consumo (
    idConsumo INT UNSIGNED NOT NULL AUTO_INCREMENT,
    dataConsumo DATE NOT NULL,
    quantidade INT NOT NULL,
    valorTotal DECIMAL(10,2) NOT NULL,
    observacao VARCHAR(255),
    idReserva INT UNSIGNED NOT NULL,
    idServico INT UNSIGNED NOT NULL,
    PRIMARY KEY (idConsumo),
    CONSTRAINT fk_consumo_reserva FOREIGN KEY (idReserva) REFERENCES Reserva(idReserva),
    CONSTRAINT fk_consumo_servico FOREIGN KEY (idServico) REFERENCES Servicos(idServico),
    CHECK (quantidade > 0),
    CHECK (valorTotal >= 0)
);

-- TABELA: AVALIACOES
CREATE TABLE Avaliacoes (
    idAvaliacao INT UNSIGNED NOT NULL AUTO_INCREMENT,
    nota INT NOT NULL,
    comentario VARCHAR(255),
    dataAvaliacao DATE NOT NULL,
    respostaHotel VARCHAR(255),
    idHospede INT UNSIGNED NOT NULL,
    idReserva INT UNSIGNED NOT NULL,
    PRIMARY KEY (idAvaliacao),
    CONSTRAINT fk_avaliacao_hospede FOREIGN KEY (idHospede) REFERENCES Hospedes(idHospede),
    CONSTRAINT fk_avaliacao_reserva FOREIGN KEY (idReserva) REFERENCES Reserva(idReserva),
    UNIQUE (idReserva),
    CHECK (nota BETWEEN 1 AND 5)
);

-- =====================================================
-- ETAPA 1: EVOLUÇÃO DA ESTRUTURA DO BANCO
-- =====================================================

-- Regra de negócio: a recepção precisa saber quando os dados
-- cadastrais de cada hóspede foram revisados. O DEFAULT
-- preenche os registros existentes sem quebrar a tabela.
ALTER TABLE Hospedes
ADD COLUMN dataUltimaAtualizacao DATE NOT NULL
DEFAULT '2026-12-16';

-- Regra de negócio: a equipe de manutenção precisa registrar
-- observações sobre o estado e as intervenções nos quartos.
-- O DEFAULT mantém os registros existentes válidos.
ALTER TABLE Quartos
ADD COLUMN observacaoManutencao VARCHAR(255) NOT NULL
DEFAULT 'Sem observacoes';

-- Regra de negócio: descrições de quartos podem precisar de
-- mais detalhes sobre acessibilidade, reformas e itens.
-- O campo foi ampliado de VARCHAR(255) para VARCHAR(500).
ALTER TABLE Quartos
MODIFY COLUMN descricao VARCHAR(500);
