# Setup do Banco de Dados - Prontuario Eletronico

## Passo 1: Executar o Schema no Supabase

1. Acesse o painel do Supabase: https://supabase.com/dashboard
2. Selecione seu projeto
3. Va em **SQL Editor** no menu lateral
4. Copie todo o conteudo do arquivo `schema.sql`
5. Cole no editor e clique em **Run**

## Passo 2: Obter as Credenciais do Supabase

No painel do Supabase:
1. Va em **Project Settings** (icone de engrenagem)
2. Clique em **API**
3. Copie:
   - **Project URL** (ex: https://xyxlspeqncdmqqtwnmsv.supabase.co)
   - **anon public key** (chave publica para o frontend)

## Passo 3: Configurar o Frontend

Edite o arquivo `TelaInicial/supabase-config.js` com suas credenciais:

```javascript
const SUPABASE_URL = 'SUA_URL_AQUI';
const SUPABASE_ANON_KEY = 'SUA_CHAVE_AQUI';
```

## Estrutura das Tabelas Criadas

| Tabela | Descricao |
|--------|-----------|
| pacientes | Dados de identificacao |
| prontuarios | Registro principal de cada consulta |
| historico_clinico | Historia pessoal e hormonioterapia |
| saude_sexual | Investigacao sexual e reprodutiva |
| medicacoes | Uso de medicacoes |
| saude_mental | Avaliacao mental e emocional |
| contexto_social | Enfrentamentos sociais |
| exame_fisico | Dados do exame fisico |
| exames_laboratoriais | Resultados de exames |
| avaliacao_orgaos | Rastreamento e prevencao |
| acompanhamento_interprofissional | Equipes de acompanhamento |
| alarmes | Alarmes do sistema |
| alarmes_configurados | Alarmes periodicos |

## Relacionamentos

```
pacientes (1) ---> (N) prontuarios
prontuarios (1) ---> (1) historico_clinico
prontuarios (1) ---> (1) saude_sexual
prontuarios (1) ---> (1) medicacoes
prontuarios (1) ---> (1) saude_mental
prontuarios (1) ---> (1) contexto_social
prontuarios (1) ---> (1) exame_fisico
prontuarios (1) ---> (1) exames_laboratoriais
prontuarios (1) ---> (1) avaliacao_orgaos
prontuarios (1) ---> (1) acompanhamento_interprofissional
prontuarios (1) ---> (N) alarmes
prontuarios (1) ---> (1) alarmes_configurados
```
