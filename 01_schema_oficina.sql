CREATE DATABASE IF NOT EXISTS Oficina;
USE Oficina;

-- Tabela Cliente
CREATE TABLE Cliente (
    idCliente INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(45) NOT NULL,
    CPF CHAR(11) UNIQUE,
    Endereco VARCHAR(255),
    Telefone VARCHAR(15)
);

-- Tabela Veiculo
CREATE TABLE Veiculo (
    idVeiculo INT AUTO_INCREMENT PRIMARY KEY,
    Placa CHAR(7) UNIQUE NOT NULL,
    Modelo VARCHAR(45),
    Marca VARCHAR(45),
    idCliente INT,
    CONSTRAINT fk_veiculo_cliente FOREIGN KEY (idCliente) REFERENCES Cliente(idCliente)
);

-- Tabela Equipe de Mecânicos
CREATE TABLE Equipe (
    idEquipe INT AUTO_INCREMENT PRIMARY KEY,
    NomeEquipe VARCHAR(45) NOT NULL
);

-- Tabela Mecânico
CREATE TABLE Mecanico (
    idMecanico INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(45) NOT NULL,
    Especialidade VARCHAR(45),
    idEquipe INT,
    CONSTRAINT fk_mecanico_equipe FOREIGN KEY (idEquipe) REFERENCES Equipe(idEquipe)
);

-- Tabela Ordem de Serviço (OS)
CREATE TABLE OrdemServico (
    idOS INT AUTO_INCREMENT PRIMARY KEY,
    DataEmissao DATE NOT NULL,
    DataEntrega DATE,
    ValorTotal DECIMAL(10,2) DEFAULT 0,
    Status ENUM('Aguardando', 'Em análise', 'Execução', 'Finalizado', 'Cancelado') DEFAULT 'Aguardando',
    idVeiculo INT,
    idEquipe INT,
    CONSTRAINT fk_os_veiculo FOREIGN KEY (idVeiculo) REFERENCES Veiculo(idVeiculo),
    CONSTRAINT fk_os_equipe FOREIGN KEY (idEquipe) REFERENCES Equipe(idEquipe)
);

-- Catálogo de Serviços e Peças
CREATE TABLE Servico (
    idServico INT AUTO_INCREMENT PRIMARY KEY,
    Descricao VARCHAR(45) NOT NULL,
    ValorUnitario DECIMAL(10,2) NOT NULL
);

CREATE TABLE Peca (
    idPeca INT AUTO_INCREMENT PRIMARY KEY,
    Descricao VARCHAR(45) NOT NULL,
    ValorUnitario DECIMAL(10,2) NOT NULL
);

-- Relacionamentos N:M (Itens da OS)
CREATE TABLE OS_Servicos (
    idOS INT,
    idServico INT,
    Quantidade INT DEFAULT 1,
    PRIMARY KEY (idOS, idServico),
    FOREIGN KEY (idOS) REFERENCES OrdemServico(idOS),
    FOREIGN KEY (idServico) REFERENCES Servico(idServico)
);

CREATE TABLE OS_Pecas (
    idOS INT,
    idPeca INT,
    Quantidade INT DEFAULT 1,
    PRIMARY KEY (idOS, idPeca),
    FOREIGN KEY (idOS) REFERENCES OrdemServico(idOS),
    FOREIGN KEY (idPeca) REFERENCES Peca(idPeca)
);