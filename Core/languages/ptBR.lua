--[[
	Autor e Tradutor para Português do Brasil: Canettieri
--]]

local _, L = ...;
if GetLocale() == "ptBR" then
L.spellSchool = "Escolas na Barra"
L.spellHoly = "Sagrado"
L.spellFire = "Fogo"
L.spellNature = "Natureza"
L.spellFrost = "Gélido"
L.spellShadow = "Sombra"
L.spellArcane = "Arcano"
L.manaRegenCasting = "Durante conjuração"
L.manaRegenUnit = "M/s"
L.resistances = "Resistências Mágicas"
L.defense = "Defesa"
L.defenseMaximum = "Limite base para seu nível"
L.weaponSkills = "Habilidade com Armas"
L.weaponSkillSelect = "Habilidade na barra"
L.weaponSkillAutomatic = "Automático (mão principal)"
L.attributeBase = "Base"
L.attributeBonus = "Bônus"
L.healingPower = "Poder de Cura"
L.healthRegen = "Regeneração de Vida"
L.healthRegenNormal = "Fora de combate"
L.healthRegenCombat = "Em combate"
L.healthRegenCombatText = "Combate"
L.healthRegenUnit = "PV/s"
L.healthRegenInfo = "Regeneração passiva informada pelo jogo; não inclui feitiços de cura ou roubo de vida."
L.healthRegenUnavailable = "— = indisponível ou protegido pelo jogo."
-- Achievements
L["achieve"] = "Conquistas"
L["achievepts"] = "Pontos de Conquista"
L["hintachiev"] = "|cFFB4EEB4Dica:|r |cFFFFFFFFClique para abrir sua janela\rde conquistas.|r"
-- Agility
L["agility"] = "Agilidade"
-- Armor
L["armor"] = "Armadura"
L["armorpc"] = "|r\r\rRedução de Dano Físco: "
-- Avoidance (default)
L["avoidance"] = "Evasiva"
-- Block
L["block"] = "Bloqueio"
L["blockt"] = "Chance de Bloquear"
-- Critical
L["critical"] = "Acerto Crítico"
-- Death
L["death"] = "Mortes do Jogador"
L["deathinfo"] = "|cFFB4EEB4Atenção:|r |cFFFFFFFFEssas mortes NÃO são\rprovenientes apenas de PvP.|r"
-- Dodge
L["dodge"] = "Esquiva"
L["dodget"] = "Chance de Esquiva"
-- Haste
L["haste"] = "Aceleração"
-- Hit Chance
L["hitCh"] = "Taxa de Acerto"
-- Honor
L["hxp"] = "Honra"
L["hprestige"] = "Prestígio:|cFFFFFFFF "
L["hlvl"] = "Nível de Honra:|cFFFFFFFF "
L["hcurrent"] = "Pontos Atuais:|cFFFFFFFF "
L["hmax"] = "Pontos Máximos:|cFFFFFFFF "
L["htoup"] = "Pontos para Subir:|cFFFFFFFF "
L["hunuse"] = "Talentos sem Uso:|cFFFFFFFF "
-- Honorable Kills
L["hk"] = "Mortes Honrosas"
L["hintpvp"] = "|cFFB4EEB4Dica:|r |cFFFFFFFFClique para abrir a janela\rde PvP.|r"
-- Estatísticas de partidas PvP
L["pvpinfo"] = "Resultados PvP"
L["pvpBattlegrounds"] = "Campos de Batalha"
L["pvpRatedBattlegrounds"] = "Campos de Batalha Ranqueados"
L["pvpBattlegroundBlitz"] = "Ataque Relâmpago Ranqueado"
L["pvpArena"] = "Arena"
L["pvpWins"] = "Vitórias"
L["pvpLosses"] = "Derrotas"
L["pvpTotal"] = "Total"
L["pvpAlteracValley"] = "Vale Alterac"
L["pvpArathiBasin"] = "Bacia Arathi"
L["pvpBattleForGilneas"] = "Batalha por Guilnéas"
L["pvpDeephaulRavine"] = "Ravina Cargafunda"
L["pvpDeepwindGorge"] = "Desfiladeiro do Vendaval"
L["pvpEyeOfTheStorm"] = "Olho da Tormenta"
L["pvpIsleOfConquest"] = "Ilha da Conquista"
L["pvpSeethingShore"] = "Praia Fervilhante"
L["pvpSilvershardMines"] = "Minas Estilhaço Prateado"
L["pvpSlayersRise"] = "Alto do Matador"
L["pvpTempleOfKotmogu"] = "Templo de Kotmogu"
L["pvpTwinPeaks"] = "Montes Gêmeos"
L["pvpWarsongGulch"] = "Ravina Brado Guerreiro"
-- Troca de especializações
L["specSwitcher"] = "Especializações"
L["specHint"] = "|cffb4eeb4Clique esquerdo:|r talentos\n|cffb4eeb4Clique direito:|r opções e vínculos"
L["specCurrent"] = "Especialização atual"
L["specUnavailable"] = "Indisponível"
L["specLoadout"] = "Configuração de talentos"
L["specNoLoadout"] = "Sem configuração salva"
L["specStarterBuild"] = "Configuração inicial"
L["specEquipment"] = "Conjunto equipado"
L["specNoEquipment"] = "Nenhum conjunto equipado"
L["specLoot"] = "Especialização de saque"
L["specLootShort"] = "Saque"
L["specCurrentLoot"] = "Especialização atual"
L["specCurrentLootShort"] = "Atual"
L["specLinkedEquipment"] = "Conjunto vinculado a esta especialização"
L["specLinkedLoot"] = "Saque vinculado a esta especialização"
L["specNoBinding"] = "Nenhum"
L["specCombat"] = "Não é possível trocar durante o combate."
L["specSwitchFailed"] = "Não foi possível trocar a especialização."
L["specLootFailed"] = "Não foi possível alterar a especialização de saque."
L["specTalentsUnavailable"] = "Não foi possível abrir a janela de talentos."
L["specChoose"] = "Trocar especialização"
L["specOptions"] = "Opções"
L["specLoadouts"] = "Configurações de talentos salvas"
L["specUseEquipment"] = "Equipar conjunto agora"
L["specBindEquipment"] = "Vincular equipamento a esta especialização"
L["specBindLoot"] = "Vincular saque a esta especialização"
-- Item Level
L["ilvl"] = "Nível dos Itens"
L["overall"] = "Geral: "
L["equipped"] = "Equipado: "
-- Intellect
L["intellect"] = "Intelecto"
-- Leech
L["leech"] = "Sorver"
-- Mana Regeneration
L["manareg"] = "Regeneração de Mana"
-- Mastery
L["mastery"] = "Maestria"
-- Melee Power
L["meleepower"] = "Poder de Ataque"
-- Parry
L["parry"] = "Aparo"
L["parryt"] = "Chance de Aparar"
-- Quests
L["quests"] = "Contador de Missões"
L["hintquest"] = "|cFFB4EEB4Dica:|r |cFFFFFFFFClique para abrir seu\rregistro de missões.|r"
L["compquest"] = "Missões Completadas:|cFFFFFFFF "
L["numquests"] = "Missões Ativas:|cFFFFFFFF "
L["maxquests"] = "Máximo de Missões:|cFFFFFFFF "
-- Ranged Power
L["rangedpower"] = "Poder de Longo Alcance"
-- Speed
L["speed"] = "Velocidade"
-- Spell Power
L["spellpower"] = "Poder Mágico"
-- Spirit (default)
L["spirit"] = "Espírito"
-- Stamina
L["stamina"] = "Vigor"
-- Strength
L["strength"] = "Força"
-- Versatility
L["versatility"] = "Versatilidade"
L["versatDamHeal"] = "Dano e Cura feitos"
L["versatRec"] = "Dano recebido"
-- XP
L["xp"] = "Experiência |cFFFFFFFF(|cFFf9251aXP|r|cFFFFFFFF)|r"
L["showRemainingXP"] = "Mostrar XP para Subir de Nível"
L["simpleText"] = "Mostrar Texto Simplificado"
L["actualXP"] = "XP Atual:|cFFFFFFFF "
L["needXP"] = "XP Necessário:|cFFFFFFFF "
L["XPtoUp"] = "XP para Upar:|cFFFFFFFF "
L["percentage"] = "Porcentagem Atual:|cFFFFFFFF "
L["restxp"] = "XP Restante:|cFFFFFFFF "
L["restprogr"] = "Progresso do Descanso:|cFFFFFFFF "
L["restttp"] = "|cFFFFFFFFExperiência de Descanso|r"
L["maxlvl"] = "Nível Máximo!"
L["maxttp"] = "|cFF69FF69Parabéns!|cFFFFFFFF Você chegou ao nível máximo. :)"
L["hiderest"] = "Esconder XP de Descanso"
--- Shared
L["session"] = "Saldo da sessão: "
L["moreinfo"] = "|cFFB4EEB4Dica:|r |cFFFFFFFFClique para abrir mais\rinformações de "
L["showbb"] = "Exibir Saldo da Sessão na Barra"
L["AltChars"] = "|cFFFFFFFF[Todos Personagens]|r"
L["buttonText"] = "Texto da Barra"
L["barPosition"] = "Posição na Barra"
L["moveRight"] = "Mover à Direita"
L["moveLeft"] = "Mover à Esquerda"
L["foreverPrimary"] = "Primário"
L["foreverSecondary"] = "Secundário"
L["foreverSpecHint"] = "Clique esquerdo: talentos\nClique direito: perfis de talentos e equipamentos"
L["foreverSpecChoose"] = "Trocar perfil de talentos"
L["foreverLinkedEquipment"] = "Conjunto vinculado a este perfil"
L["foreverBindEquipment"] = "Vincular equipamento a este perfil"
L["foreverTalentPoints"] = "Mostrar distribuição de pontos de talento"
L["foreverSpecLocked"] = "Perfil de talentos bloqueado"
end
