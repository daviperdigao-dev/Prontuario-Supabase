-- =====================================================
-- SCHEMA DO BANCO DE DADOS - PRONTUARIO ELETRONICO
-- AnhangueraMed - Sistema para atendimento trans
-- =====================================================

-- Criar schema prontuario
CREATE SCHEMA IF NOT EXISTS prontuario;

-- Habilitar UUID
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- =====================================================
-- TABELA: pacientes
-- Armazena dados de identificacao dos pacientes
-- =====================================================
CREATE TABLE IF NOT EXISTS prontuario.pacientes (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    nome_social VARCHAR(255) NOT NULL,
    nome_civil VARCHAR(255),
    pronome VARCHAR(100),
    idade INTEGER,
    identidade_genero VARCHAR(100),
    contato VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- TABELA: prontuarios
-- Registro principal de cada consulta
-- =====================================================
CREATE TABLE IF NOT EXISTS prontuario.prontuarios (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    paciente_id UUID NOT NULL REFERENCES prontuario.pacientes(id) ON DELETE CASCADE,
    profissional_responsavel VARCHAR(255),
    data_consulta DATE,
    proxima_consulta DATE,

    -- Historico
    queixa_principal TEXT,
    historia_doenca_atual TEXT,

    -- Conduta de Enfermagem
    educacao_saude TEXT,
    orientacoes_dadas TEXT,
    encaminhamentos TEXT,

    -- Planejamento
    data_planejamento DATE,

    -- Observacoes
    observacoes_finais TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- TABELA: historico_clinico
-- Historia pessoal, clinica e cirurgica
-- =====================================================
CREATE TABLE IF NOT EXISTS prontuario.historico_clinico (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    prontuario_id UUID NOT NULL REFERENCES prontuario.prontuarios(id) ON DELETE CASCADE,

    -- Hormonioterapia
    tempo_hormonioterapia VARCHAR(100),
    tipo_hormonioterapia TEXT[],
    via_administracao TEXT[],
    dose_atual VARCHAR(100),
    queixas_relacionadas TEXT[],

    -- Cirurgia de redesignacao sexual
    cirurgia_redesignacao_sim BOOLEAN DEFAULT FALSE,
    cirurgia_redesignacao_nao BOOLEAN DEFAULT FALSE,
    tipo_cirurgia_redesignacao VARCHAR(255),
    intencao_futura_sim BOOLEAN DEFAULT FALSE,
    intencao_futura_nao BOOLEAN DEFAULT FALSE,

    -- Procedimentos e doencas
    procedimentos_previos TEXT[],
    doencas_associadas TEXT[],
    historico_familiar TEXT,
    alergias TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- TABELA: saude_sexual
-- Investigacao sexual e reprodutiva
-- =====================================================
CREATE TABLE IF NOT EXISTS prontuario.saude_sexual (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    prontuario_id UUID NOT NULL REFERENCES prontuario.prontuarios(id) ON DELETE CASCADE,

    atividade_sexual VARCHAR(20),
    numero_parceiros INTEGER,
    tipo_parceira TEXT[],
    uso_preservativo VARCHAR(20),

    historico_ists VARCHAR(20),
    quais_ists TEXT,

    desejo_reprodutivo VARCHAR(50),
    planejamento_reprodutivo VARCHAR(20),
    acesso_servicos_saude VARCHAR(20),
    orientacoes_recebidas TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- TABELA: medicacoes
-- Uso de medicacoes
-- =====================================================
CREATE TABLE IF NOT EXISTS prontuario.medicacoes (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    prontuario_id UUID NOT NULL REFERENCES prontuario.prontuarios(id) ON DELETE CASCADE,

    hormonioterapia VARCHAR(255),
    observacoes_hormonioterapia TEXT,

    antidepressivos VARCHAR(255),
    observacoes_antidepressivos TEXT,

    anti_hipertensivos VARCHAR(255),
    observacoes_anti_hipertensivos TEXT,

    anticoagulantes VARCHAR(255),
    observacoes_anticoagulantes TEXT,

    antiandrogenicos VARCHAR(255),
    observacoes_antiandrogenicos TEXT,

    outros VARCHAR(255),
    observacoes_outros TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- TABELA: saude_mental
-- Avaliacao mental e emocional
-- =====================================================
CREATE TABLE IF NOT EXISTS prontuario.saude_mental (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    prontuario_id UUID NOT NULL REFERENCES prontuario.prontuarios(id) ON DELETE CASCADE,

    humor TEXT,
    ansiedade TEXT,
    autoimagem_corporal TEXT,
    sono TEXT,
    apoio_familiar_social TEXT,
    ideacao_suicida VARCHAR(20),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- TABELA: contexto_social
-- Enfrentamentos sociais e vulnerabilidades
-- =====================================================
CREATE TABLE IF NOT EXISTS prontuario.contexto_social (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    prontuario_id UUID NOT NULL REFERENCES prontuario.prontuarios(id) ON DELETE CASCADE,

    situacao_moradia VARCHAR(50),
    vinculos_familiares VARCHAR(50),
    acesso_trabalho_renda VARCHAR(50),
    acesso_saude_publica VARCHAR(50),

    discriminacao_vivida VARCHAR(50),
    observacoes_discriminacao TEXT,

    rede_apoio_social VARCHAR(20),
    estrategias_enfrentamento TEXT,

    encaminhamentos_necessarios TEXT[],
    observacoes_encaminhamentos TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- TABELA: exame_fisico
-- Dados do exame fisico geral
-- =====================================================
CREATE TABLE IF NOT EXISTS prontuario.exame_fisico (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    prontuario_id UUID NOT NULL REFERENCES prontuario.prontuarios(id) ON DELETE CASCADE,

    -- Sinais vitais
    pressao_arterial VARCHAR(20),
    frequencia_cardiaca INTEGER,
    frequencia_respiratoria INTEGER,
    temperatura DECIMAL(4,1),
    spo2 INTEGER,
    peso DECIMAL(5,2),
    altura DECIMAL(4,2),
    imc DECIMAL(4,2),

    -- Pele e pelos
    distribuicao_pele TEXT[],
    acne VARCHAR(20),
    regiao_acne VARCHAR(100),
    oleosidade VARCHAR(50),
    queda_capilar VARCHAR(20),
    estrias_pigmentacoes TEXT,
    foto_pele TEXT,

    -- Sistema cardiovascular
    pulsos_perifericos VARCHAR(50),
    edema VARCHAR(20),
    sinais_aterosclerose VARCHAR(20),

    -- Sistema respiratorio
    murmurio_vesicular VARCHAR(50),
    dispneia VARCHAR(20),

    -- Sistema digestivo/hepatico
    figado_palpavel VARCHAR(20),
    nauseas_vomitos VARCHAR(20),

    -- Sistema geniturinario
    tipo_anatomico TEXT[],
    corrimento VARCHAR(20),
    miccao VARCHAR(50),
    foto_geniturinario TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- TABELA: exames_laboratoriais
-- Resultados de exames laboratoriais
-- =====================================================
CREATE TABLE IF NOT EXISTS prontuario.exames_laboratoriais (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    prontuario_id UUID NOT NULL REFERENCES prontuario.prontuarios(id) ON DELETE CASCADE,

    hemograma VARCHAR(255),
    data_hemograma DATE,
    obs_hemograma TEXT,

    glicemia VARCHAR(100),
    data_glicemia DATE,
    obs_glicemia TEXT,

    perfil_lipidico VARCHAR(255),
    data_perfil_lipidico DATE,
    obs_perfil_lipidico TEXT,

    tgo_tgp VARCHAR(100),
    data_tgo_tgp DATE,
    obs_tgo_tgp TEXT,

    prolactina VARCHAR(100),
    data_prolactina DATE,
    obs_prolactina TEXT,

    estradiol_testosterona VARCHAR(100),
    data_estradiol_testosterona DATE,
    obs_estradiol_testosterona TEXT,

    creatinina VARCHAR(100),
    data_creatinina DATE,
    obs_creatinina TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- TABELA: avaliacao_orgaos
-- Rastreamento e prevencao de cancer
-- =====================================================
CREATE TABLE IF NOT EXISTS prontuario.avaliacao_orgaos (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    prontuario_id UUID NOT NULL REFERENCES prontuario.prontuarios(id) ON DELETE CASCADE,

    -- Exame clinico das mamas
    situacao_mama VARCHAR(20),
    data_mama VARCHAR(100),
    obs_mama TEXT,

    -- Mamografia
    situacao_mamografia VARCHAR(20),
    data_mamografia VARCHAR(100),
    obs_mamografia TEXT,

    -- Papanicolau
    situacao_papanicolau VARCHAR(20),
    data_papanicolau VARCHAR(100),
    obs_papanicolau TEXT,

    -- Toque retal / PSA
    situacao_psa VARCHAR(20),
    data_psa VARCHAR(100),
    obs_psa TEXT,

    -- Avaliacao hepatica
    situacao_hepatica VARCHAR(20),
    data_hepatica VARCHAR(100),
    obs_hepatica TEXT,

    anexos_preventivos TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- TABELA: acompanhamento_interprofissional
-- Equipes de acompanhamento
-- =====================================================
CREATE TABLE IF NOT EXISTS prontuario.acompanhamento_interprofissional (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    prontuario_id UUID NOT NULL REFERENCES prontuario.prontuarios(id) ON DELETE CASCADE,

    -- Endocrinologia
    prof_endocrinologia VARCHAR(255),
    data_endocrinologia DATE,
    plano_endocrinologia TEXT,
    status_endocrinologia VARCHAR(20),

    -- Psicologia
    prof_psicologia VARCHAR(255),
    data_psicologia DATE,
    plano_psicologia TEXT,
    status_psicologia VARCHAR(20),

    -- Servico Social
    prof_servico_social VARCHAR(255),
    data_servico_social DATE,
    plano_servico_social TEXT,
    status_servico_social VARCHAR(20),

    -- Nutricao
    prof_nutricao VARCHAR(255),
    data_nutricao DATE,
    plano_nutricao TEXT,
    status_nutricao VARCHAR(20),

    -- Fisioterapia/Fono/Cirurgia
    prof_fisioterapia VARCHAR(255),
    data_fisioterapia DATE,
    plano_fisioterapia TEXT,
    status_fisioterapia VARCHAR(20),

    -- Outros
    prof_outros VARCHAR(255),
    data_outros DATE,
    plano_outros TEXT,
    status_outros VARCHAR(20),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- TABELA: alarmes
-- Alarmes gerados pelo sistema
-- =====================================================
CREATE TABLE IF NOT EXISTS prontuario.alarmes (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    prontuario_id UUID NOT NULL REFERENCES prontuario.prontuarios(id) ON DELETE CASCADE,

    tipo VARCHAR(20),
    titulo VARCHAR(255),
    mensagem TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- TABELA: alarmes_configurados
-- Alarmes de acompanhamento periodico
-- =====================================================
CREATE TABLE IF NOT EXISTS prontuario.alarmes_configurados (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    prontuario_id UUID NOT NULL REFERENCES prontuario.prontuarios(id) ON DELETE CASCADE,

    revisao_hormonal BOOLEAN DEFAULT FALSE,
    avaliacao_hepatica BOOLEAN DEFAULT FALSE,
    preventivos BOOLEAN DEFAULT FALSE,
    acompanhamento_emocional BOOLEAN DEFAULT FALSE,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- INDICES PARA PERFORMANCE
-- =====================================================
CREATE INDEX IF NOT EXISTS idx_prontuarios_paciente ON prontuario.prontuarios(paciente_id);
CREATE INDEX IF NOT EXISTS idx_prontuarios_data_consulta ON prontuario.prontuarios(data_consulta);
CREATE INDEX IF NOT EXISTS idx_pacientes_nome_social ON prontuario.pacientes(nome_social);
CREATE INDEX IF NOT EXISTS idx_historico_prontuario ON prontuario.historico_clinico(prontuario_id);
CREATE INDEX IF NOT EXISTS idx_saude_sexual_prontuario ON prontuario.saude_sexual(prontuario_id);
CREATE INDEX IF NOT EXISTS idx_medicacoes_prontuario ON prontuario.medicacoes(prontuario_id);
CREATE INDEX IF NOT EXISTS idx_saude_mental_prontuario ON prontuario.saude_mental(prontuario_id);
CREATE INDEX IF NOT EXISTS idx_contexto_social_prontuario ON prontuario.contexto_social(prontuario_id);
CREATE INDEX IF NOT EXISTS idx_exame_fisico_prontuario ON prontuario.exame_fisico(prontuario_id);
CREATE INDEX IF NOT EXISTS idx_exames_lab_prontuario ON prontuario.exames_laboratoriais(prontuario_id);
CREATE INDEX IF NOT EXISTS idx_avaliacao_orgaos_prontuario ON prontuario.avaliacao_orgaos(prontuario_id);
CREATE INDEX IF NOT EXISTS idx_acompanhamento_prontuario ON prontuario.acompanhamento_interprofissional(prontuario_id);
CREATE INDEX IF NOT EXISTS idx_alarmes_prontuario ON prontuario.alarmes(prontuario_id);

-- =====================================================
-- FUNCTION: Atualizar updated_at automaticamente
-- =====================================================
CREATE OR REPLACE FUNCTION prontuario.update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Triggers para atualizar updated_at
DROP TRIGGER IF EXISTS update_pacientes_updated_at ON prontuario.pacientes;
CREATE TRIGGER update_pacientes_updated_at BEFORE UPDATE ON prontuario.pacientes
    FOR EACH ROW EXECUTE FUNCTION prontuario.update_updated_at_column();

DROP TRIGGER IF EXISTS update_prontuarios_updated_at ON prontuario.prontuarios;
CREATE TRIGGER update_prontuarios_updated_at BEFORE UPDATE ON prontuario.prontuarios
    FOR EACH ROW EXECUTE FUNCTION prontuario.update_updated_at_column();

-- =====================================================
-- COMENTARIOS NAS TABELAS
-- =====================================================
COMMENT ON SCHEMA prontuario IS 'Schema do Prontuario Eletronico AnhangueraMed';
COMMENT ON TABLE prontuario.pacientes IS 'Dados de identificacao dos pacientes';
COMMENT ON TABLE prontuario.prontuarios IS 'Registro principal de cada consulta';
COMMENT ON TABLE prontuario.historico_clinico IS 'Historia pessoal, clinica e cirurgica';
COMMENT ON TABLE prontuario.saude_sexual IS 'Investigacao sexual e reprodutiva';
COMMENT ON TABLE prontuario.medicacoes IS 'Uso de medicacoes do paciente';
COMMENT ON TABLE prontuario.saude_mental IS 'Avaliacao mental e emocional';
COMMENT ON TABLE prontuario.contexto_social IS 'Enfrentamentos sociais e vulnerabilidades';
COMMENT ON TABLE prontuario.exame_fisico IS 'Dados do exame fisico geral';
COMMENT ON TABLE prontuario.exames_laboratoriais IS 'Resultados de exames laboratoriais';
COMMENT ON TABLE prontuario.avaliacao_orgaos IS 'Rastreamento e prevencao de cancer';
COMMENT ON TABLE prontuario.acompanhamento_interprofissional IS 'Equipes de acompanhamento';
COMMENT ON TABLE prontuario.alarmes IS 'Alarmes gerados pelo sistema';
COMMENT ON TABLE prontuario.alarmes_configurados IS 'Alarmes de acompanhamento periodico';

-- =====================================================
-- GRANT PERMISSIONS (para Supabase)
-- =====================================================
GRANT USAGE ON SCHEMA prontuario TO anon, authenticated;
GRANT ALL ON ALL TABLES IN SCHEMA prontuario TO anon, authenticated;
GRANT ALL ON ALL SEQUENCES IN SCHEMA prontuario TO anon, authenticated;
