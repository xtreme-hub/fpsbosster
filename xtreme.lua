-- Variável para controlar estado
local fpsBoostEnabled = false

-- Função para ativar FPS Boost (lógica original)
local function enableFPSBoost()
    -- 1. Otimiza todas as partes (BaseParts e MeshParts)
    for _, v in pairs(game:GetDescendants()) do
        if v:IsA("BasePart") then
            -- Muda material para SmoothPlastic (mais leve)
            v.Material = Enum.Material.SmoothPlastic
            -- Remove reflexão
            v.Reflectance = 0
        elseif v:IsA("Decal") then
            -- Torna decais invisíveis (não remove, só esconde)
            v.Transparency = 1
        end
    end
    
    -- 2. Reduz qualidade gráfica global para o nível mais baixo
    settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
    
    print("FPS Boost ativado")
end

-- Exemplo de uso direto:
enableFPSBoost()

-- Para desativar parcialmente (algumas mudanças são permanentes na sessão):
local function disableFPSBoost()
    -- A qualidade gráfica pode ser restaurada
    settings().Rendering.QualityLevel = Enum.QualityLevel.Level21
    print("FPS Boost desativado (algumas mudanças podem precisar de reload)")
end
