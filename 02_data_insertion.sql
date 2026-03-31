use Oficina;

INSERT INTO Cliente (Nome, CPF, Endereco, Telefone) VALUES
('Ricardo Silva', '12345678901', 'Rua A, 10 - Maringá', '4499999999'),
('Beatriz Souza', '98765432100', 'Av B, 200 - Maringá', '4488888888');

INSERT INTO Veiculo (Placa, Modelo, Marca, idCliente) VALUES
('ABC1234', 'Civic', 'Honda', 1),
('XYZ9876', 'Onix', 'Chevrolet', 2);

INSERT INTO Equipe (NomeEquipe) VALUES ('Equipe Alfa'), ('Equipe Beta');

INSERT INTO Mecanico (Nome, Especialidade, idEquipe) VALUES
('João mestre', 'Motor e Câmbio', 1),
('Carlos Silva', 'Suspensão e Alinhamento', 1),
('Roberto Souza', 'Injeção Eletrônica', 2),
('Ana Paula', 'Sistemas de Freios', 2);

INSERT INTO Servico (Descricao, ValorUnitario) VALUES ('Troca de Óleo', 150.00), ('Alinhamento', 80.00);

INSERT INTO Peca (Descricao, ValorUnitario) VALUES ('Filtro de Óleo', 45.00), ('Pastilha de Freio', 120.00);

INSERT INTO OrdemServico (DataEmissao, DataEntrega, Status, idVeiculo, idEquipe) VALUES
('2026-02-20', '2026-02-21', 'Finalizado', 1, 1),
('2026-02-22', NULL, 'Execução', 2, 2);

INSERT INTO OS_Servicos (idOS, idServico, Quantidade) VALUES (1, 1, 1), (1, 2, 1), (2, 1, 1);

INSERT INTO OS_Pecas (idOS, idPeca, Quantidade) VALUES (1, 1, 1);

INSERT INTO OS_Pecas (idOS, idPeca, Quantidade) VALUES (2, 1, 1);