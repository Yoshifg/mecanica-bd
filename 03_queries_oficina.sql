use Oficina;

-- Qual o valor total de cada OS (peças + serviços) e quem é o cliente?
SELECT 
    os.idOS, 
    c.Nome AS Cliente, 
    v.Modelo AS Veiculo,
    COALESCE(sub_servicos.TotalServicos, 0) + COALESCE(SUM(p.ValorUnitario * osp.Quantidade), 0) AS Valor_Total_Geral
FROM OrdemServico os
JOIN Veiculo v ON os.idVeiculo = v.idVeiculo
JOIN Cliente c ON v.idCliente = c.idCliente
LEFT JOIN (
    SELECT 
        oss.idOS, 
        SUM(s.ValorUnitario * oss.Quantidade) AS TotalServicos
    FROM OS_Servicos oss
    JOIN Servico s ON oss.idServico = s.idServico
    GROUP BY oss.idOS
) AS sub_servicos ON os.idOS = sub_servicos.idOS
LEFT JOIN (
    SELECT
        osp.idOS,
        SUM(p.ValorUnitario * osp.Quantidade) AS TotalPecas
    FROM OS_Pecas osp
    JOIN Peca p ON osp.idPeca = p.idPeca
    GROUP BY osp.idOS
) AS sub_pecas ON os.idOS = sub_pecas.idOS
GROUP BY os.idOS, c.Nome, v.Modelo, sub_servicos.TotalServicos
ORDER BY Valor_Total_Geral DESC;


-- Quais equipes realizaram mais de R$ 200,00 em serviços finalizados?
SELECT 
    e.NomeEquipe, 
    SUM(s.ValorUnitario * oss.Quantidade) AS Total_Em_Servicos
FROM Equipe e
JOIN OrdemServico os ON e.idEquipe = os.idEquipe
JOIN OS_Servicos oss ON os.idOS = oss.idOS
JOIN Servico s ON oss.idServico = s.idServico
WHERE os.Status = 'Finalizado'
GROUP BY e.idEquipe
HAVING Total_Em_Servicos > 200.00;

-- Listar clientes, seus veículos e a equipe que os atendeu.
SELECT 
    c.Nome AS Cliente, 
    v.Placa, 
    e.NomeEquipe AS Equipe
FROM Cliente c
JOIN Veiculo v ON c.idCliente = v.idCliente
JOIN OrdemServico os ON v.idVeiculo = os.idVeiculo
JOIN Equipe e ON os.idEquipe = e.idEquipe;