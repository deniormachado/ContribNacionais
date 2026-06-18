# Importação Completa - Duas Planilhas Excel

## 📋 Visão Geral

Sistema de importação que processa **duas planilhas relacionadas** em um único arquivo Excel:
- **Sheet 0:** Valores mensais de contribuição
- **Sheet 1:** Dados cadastrais (CPF, Telefone, Email)

**Relacionamento:** Ambas as planilhas são relacionadas pelo campo **NOME** (usando NOME_SEM_ACENTO para evitar problemas com acentuação).

---

## 📊 Estrutura das Planilhas

### Sheet 0: Valores Mensais

```
┌──────────────┬──────────┬──────┬──────────┬──────────┬─────────┬─────────┬──────────┬──────────┐
│ Nome         │ Regional │ Tipo │ Setembro │ Setembro │ Outubro │ Outubro │ Novembro │ Novembro │
├──────────────┼──────────┼──────┼──────────┼──────────┼─────────┼─────────┼──────────┼──────────┤
│ José Silva   │ SP       │ PIX  │ 50.00    │ 30.00    │ 80.00   │         │ 100.00   │          │
│ Maria Santos │ RJ       │ DEP  │ 75.00    │          │ 75.00   │ 25.00   │          │ 80.00    │
└──────────────┴──────────┴──────┴──────────┴──────────┴─────────┴─────────┴──────────┴──────────┘
```

**Características:**
- Colunas 0-2: Dados fixos (Nome, Regional, Tipo)
- Coluna 3+: Meses (quantidade variável, nomes podem repetir)
- **Meses duplicados:** Valores são **somados**
- **Exemplo:** Setembro aparece 2x → 50 + 30 = 80 (valor final)

### Sheet 1: Dados Cadastrais

```
┌──────────────┬──────┬──────────────┬──────────────┬─────────────────────┐
│ Nome         │ Tipo │ CPF          │ Telefone     │ Email               │
├──────────────┼──────┼──────────────┼──────────────┼─────────────────────┤
│ José Silva   │ PIX  │ 12345678901  │ 51999887766  │ jose@email.com      │
│ Maria Santos │ DEP  │ 98765432100  │ 21988776655  │ maria@email.com     │
└──────────────┴──────┴──────────────┴──────────────┴─────────────────────┘
```

**Características:**
- Dados complementares ao Sheet 0
- Mesmo contribuinte deve ter mesmo nome em ambas as planilhas
- Sistema tolera diferenças de acentuação

---

## 🔄 Fluxo de Importação

### Fase 1: Carregar Dados Cadastrais em Memória

```
┌─────────────────────────────────────────┐
│ 1. Ler Sheet 1 (Cadastro)               │
│    ↓                                    │
│ 2. Para cada linha:                     │
│    - Ler Nome, CPF, Tel, Email          │
│    - Validar dados                      │
│    - Normalizar: NOME_SEM_ACENTO        │
│    ↓                                    │
│ 3. Armazenar em TDictionary             │
│    Key: "JOSE SILVA" (sem acento)       │
│    Value: {CPF, Tel, Email}             │
└─────────────────────────────────────────┘
```

**Por que em memória?**
- Acesso O(1) por nome sem acento
- Evita múltiplas buscas no banco
- Performance otimizada

### Fase 2: Processar Valores Mensais

```
┌─────────────────────────────────────────┐
│ 1. Identificar colunas de meses         │
│    - Ler cabeçalho (linha 0)            │
│    - ParseMesAno("Setembro") → 09/2024  │
│    - Armazenar índices das colunas      │
│    ↓                                    │
│ 2. Para cada linha de dados:            │
│    ↓                                    │
│    2.1. Buscar/Criar contribuinte       │
│        - Busca por NOME_SEM_ACENTO      │
│        - Se não existe: INSERT          │
│        - Se existe: EDIT                │
│    ↓                                    │
│    2.2. Atualizar dados básicos         │
│        - Nome, Regional, Tipo           │
│    ↓                                    │
│    2.3. Buscar dados cadastrais         │
│        - Lookup no TDictionary          │
│        - Se encontrou: Atualiza CPF,    │
│          Telefone, Email                │
│    ↓                                    │
│    2.4. Processar valores mensais       │
│        - Ler cada coluna de mês         │
│        - Somar valores duplicados       │
│        - Armazenar em TDictionary       │
│    ↓                                    │
│    2.5. APAGAR valores antigos          │
│        - Delete em nxtblContribuicoes   │
│          WHERE ID_CONTRIB = ?           │
│    ↓                                    │
│    2.6. GRAVAR valores novos            │
│        - INSERT em nxtblContribuicoes   │
│        - Para cada mês com valor        │
└─────────────────────────────────────────┘
```

---

## 🔑 Lógica de Relacionamento por Nome

### Como funciona a vinculação entre as planilhas

```delphi
// Sheet 0: "José da Silva"
// Sheet 1: "Jose da Silva" (sem acento)

NomeSemAcento1 := AnsiUpperCase(SemAcentos("José da Silva"))  → "JOSE DA SILVA"
NomeSemAcento2 := AnsiUpperCase(SemAcentos("Jose da Silva"))  → "JOSE DA SILVA"

// Match! ✓ Mesmo contribuinte
```

### Tabela de Exemplos

| Sheet 0 (Valores) | Sheet 1 (Cadastro) | Match? | Motivo |
|-------------------|---------------------|--------|--------|
| "José Silva" | "José Silva" | ✅ | Nomes idênticos |
| "José Silva" | "Jose Silva" | ✅ | Sem acento = com acento |
| "José Silva" | "JOSÉ SILVA" | ✅ | Case insensitive |
| "José da Silva" | "Jose Silva" | ❌ | "da" faltando |
| "Maria Santos" | "Maria Santtos" | ❌ | Erro de digitação |

**⚠️ IMPORTANTE:** Os nomes devem ser **exatamente iguais** (tirando acentos e case). Erros de digitação não fazem match!

---

## 💾 Lógica de Valores Mensais

### Problema: Meses Duplicados

```
Cabeçalho: [Nome] [Regional] [Tipo] [Setembro] [Setembro] [Outubro]
Linha:     [José]     [SP]    [PIX]    [50.00]    [30.00]    [80.00]
```

### Solução: Somar Valores do Mesmo Mês

```delphi
// Etapa 1: Ler valores e agrupar por mês
ValoresPorMes := TDictionary<TDateTime, Currency>.Create;

// Coluna 3: Setembro = 50.00
MesAno := EncodeDate(2024, 9, 1);
ValoresPorMes.Add(MesAno, 50.00);

// Coluna 4: Setembro = 30.00 (duplicado!)
if ValoresPorMes.ContainsKey(MesAno) then
  ValoresPorMes[MesAno] := ValoresPorMes[MesAno] + 30.00;  // 50 + 30 = 80

// Coluna 5: Outubro = 80.00
MesAno := EncodeDate(2024, 10, 1);
ValoresPorMes.Add(MesAno, 80.00);

// Resultado final:
// Set/2024: 80.00
// Out/2024: 80.00
```

### Gravação no Banco

```delphi
// IMPORTANTE: APAGAR valores antigos antes de gravar novos!

// 1. Apagar
DELETE FROM Contribuicoes WHERE ID_CONTRIB = 123;

// 2. Inserir novos
INSERT INTO Contribuicoes (ID_CONTRIB, MES_ANO, VALOR) VALUES (123, '2024-09-01', 80.00);
INSERT INTO Contribuicoes (ID_CONTRIB, MES_ANO, VALOR) VALUES (123, '2024-10-01', 80.00);
```

**Por que apagar?**
- Evita valores duplicados
- Remove meses que não vieram na nova planilha
- Mantém apenas os últimos 12 meses

---

## 📅 Parser de Mês/Ano

### Função ParseMesAno

Converte cabeçalhos de coluna em TDateTime:

```delphi
ParseMesAno("Setembro")       → 01/09/2026 (usa ano atual)
ParseMesAno("Setembro 2024")  → 01/09/2024
ParseMesAno("Set/24")         → 01/09/2024
ParseMesAno("Out-2025")       → 01/10/2025
ParseMesAno("Nov")            → 01/11/2026
```

### Lógica de Identificação

1. **Extrair ano** (se presente):
   - "2024", "2025", "2026" → ano completo
   - "24", "25", "26" → 20XX
   - Se não tem ano → usa ano atual

2. **Identificar mês** (case insensitive):
   - "JAN", "JANEIRO", "January" → 1
   - "SET", "SETEMBRO", "September" → 9
   - etc.

3. **Retornar:**
   - `EncodeDate(Ano, Mes, 1)` → primeiro dia do mês

---

## 🎯 Algoritmo de UPDATE vs INSERT

```pascal
// Buscar por NOME_SEM_ACENTO
NomeSemAcento := AnsiUpperCase(SemAcentos("José Silva"));  // "JOSE SILVA"

if DM.nxtblContribuintes.Locate('NOME_SEM_ACENTO', NomeSemAcento, []) then
begin
  // ENCONTROU = Atualizar
  DM.nxtblContribuintes.Edit;
  IdContrib := DM.nxtblContribuintes.FieldByName('ID_CONTRIB').AsInteger;
  
  // Atualiza dados
  UpdateField('NOME', "José Silva");  // Atualiza COM acento correto
  UpdateField('Regional', "SP");
  
  // Buscar dados cadastrais
  if DictCadastro.TryGetValue(NomeSemAcento, DadosCad) then
  begin
    UpdateField('CPF', DadosCad.CPF);
    UpdateField('Email', DadosCad.Email);
  end;
  
  DM.nxtblContribuintes.Post;
end
else
begin
  // NÃO ENCONTROU = Inserir
  DM.nxtblContribuintes.Insert;
  
  // Preenche tudo
  UpdateField('NOME', "José Silva");
  UpdateField('Regional', "SP");
  // ... etc
  
  DM.nxtblContribuintes.Post;
  
  // ID é preenchido automaticamente (auto-increment)
  IdContrib := DM.nxtblContribuintes.FieldByName('ID_CONTRIB').AsInteger;
end;

// Agora processa valores mensais usando IdContrib
```

---

## 🔄 Fluxo Completo - Exemplo Prático

### Dados de Entrada

**Sheet 0 (Valores):**
```
Nome          | Regional | Tipo | Set | Set | Out
José Silva    | SP       | PIX  | 50  | 30  | 80
```

**Sheet 1 (Cadastro):**
```
Nome          | Tipo | CPF         | Telefone    | Email
Jose Silva    | PIX  | 12345678901 | 51999887766 | jose@email.com
```

### Processamento

```
1. Fase 1: Carregar cadastro em memória
   ✓ Chave: "JOSE SILVA"
   ✓ Valor: {CPF: 12345678901, Tel: 51999887766, Email: jose@email.com}

2. Fase 2: Processar valores
   
   2.1. Identificar colunas de meses
        ✓ Col 3: Set/2024
        ✓ Col 4: Set/2024 (duplicado!)
        ✓ Col 5: Out/2024
   
   2.2. Processar linha "José Silva"
        
        2.2.1. Buscar contribuinte
               → Busca "JOSE SILVA" no banco
               → Não encontra → INSERT
        
        2.2.2. Atualizar dados básicos
               ✓ NOME = "José Silva" (com acento)
               ✓ REGIONAL = "SP"
               ✓ TIPO_PAG = "PIX"
               ✓ NOME_SEM_ACENTO = "JOSE SILVA" (automático)
        
        2.2.3. Buscar cadastro (dictionary lookup)
               ✓ Encontrou "JOSE SILVA"
               ✓ CPF = "12345678901"
               ✓ TELEFONE = "51999887766"
               ✓ EMAIL = "jose@email.com"
        
        2.2.4. POST
               ✓ ID_CONTRIB gerado = 123
        
        2.2.5. Processar valores mensais
               - Col 3: Set/2024 = 50.00
               - Col 4: Set/2024 = 30.00 (soma!)
               - Col 5: Out/2024 = 80.00
               
               Valores finais:
               ✓ Set/2024: 50 + 30 = 80.00
               ✓ Out/2024: 80.00
        
        2.2.6. Apagar valores antigos
               DELETE FROM Contribuicoes WHERE ID_CONTRIB = 123
        
        2.2.7. Gravar valores novos
               ✓ INSERT (123, '2024-09-01', 80.00)
               ✓ INSERT (123, '2024-10-01', 80.00)
```

### Resultado no Banco

**Tabela Contribuintes:**
```sql
ID_CONTRIB | NOME         | NOME_SEM_ACENTO | CPF         | TELEFONE    | EMAIL
123        | José Silva   | JOSE SILVA      | 12345678901 | 51999887766 | jose@email.com
```

**Tabela Contribuicoes:**
```sql
ID_REC | ID_CONTRIB | MES_ANO    | VALOR
1      | 123        | 2024-09-01 | 80.00
2      | 123        | 2024-10-01 | 80.00
```

---

## ⚙️ Configurações Importantes

### Indices durante importação

```delphi
// Antes
DM.nxtblContribuintes.IndexFieldNames := 'NOME_SEM_ACENTO';

// Durante processamento
// ... importação ...

// Depois (restaurar)
DM.nxtblContribuintes.IndexFieldNames := 'regional;nome';
```

### Performance

```
• DisableControls: ✅ (evita refresh do grid)
• Filtered := False: ✅ (desabilita filtros)
• Batch Processing: ✅ (commit a cada 100)
• Índice otimizado: ✅ (NOME_SEM_ACENTO)
```

---

## 🎛️ Estruturas de Dados Utilizadas

### TDictionary para Cadastro

```delphi
type
  TDadosCadastrais = record
    Nome: string;
    Tipo: string;
    CPF: string;
    Telefone: string;
    Email: string;
  end;

var
  DictCadastro: TDictionary<string, TDadosCadastrais>;

// Uso:
DictCadastro.Add('JOSE SILVA', DadosCad);

// Lookup:
if DictCadastro.TryGetValue('JOSE SILVA', DadosCad) then
  // Encontrou!
```

**Vantagens:**
- Acesso O(1) (instantâneo)
- Não precisa percorrer lista
- Case insensitive via normalização

### TDictionary para Valores Mensais

```delphi
var
  ValoresPorMes: TDictionary<TDateTime, Currency>;

// Adicionar/Somar:
if ValoresPorMes.TryGetValue(MesAno, ValorAtual) then
  ValoresPorMes[MesAno] := ValorAtual + NovoValor  // Soma
else
  ValoresPorMes.Add(MesAno, NovoValor);            // Adiciona

// Iterar:
for MesAno in ValoresPorMes.Keys do
begin
  Valor := ValoresPorMes[MesAno];
  // Gravar no banco...
end;
```

**Vantagens:**
- Agrupa valores duplicados automaticamente
- Mantém apenas último 12 meses
- Fácil de iterar

---

## 🚨 Tratamento de Erros

### Validações Implementadas

1. **Nome vazio:** Ignora linha
2. **CPF inválido:** Log de erro, continua
3. **Email inválido:** Log de erro, continua
4. **Mês não identificado:** Ignora coluna
5. **Valor inválido:** Trata como 0

### Log de Erros

```
Cadastro Linha 5: CPF inválido "123" - Nome: "João Silva"
Cadastro Linha 8: Email inválido "maria.com" - Nome: "Maria Santos"
ERRO Valores Linha 12: Cannot convert variant of type (Null) to type (Currency) | Nome: "Pedro Souza"
```

---

## ✅ Checklist de Implementação

### Preparação do Arquivo Excel

- [ ] Sheet 0: Nome | Regional | Tipo | Mês1 | Mês2 | ...
- [ ] Sheet 1: Nome | Tipo | CPF | Telefone | Email
- [ ] Nomes consistentes entre as planilhas
- [ ] Cabeçalhos de meses identificáveis

### Código

- [ ] Function ParseMesAno implementada
- [ ] TDictionary<string, TDadosCadastrais> criado
- [ ] Fase 1: ImportarDadosCadastrais
- [ ] Fase 2: ImportarValoresMensais
- [ ] Lógica de soma de valores duplicados
- [ ] DELETE de valores antigos antes de INSERT

### Testes

- [ ] Testar com meses duplicados
- [ ] Testar com nomes com acentos diferentes
- [ ] Testar com Sheet 1 vazia
- [ ] Testar com valores zerados
- [ ] Verificar se valores antigos são apagados

---

## 📊 Resultados Esperados

### Exemplo de Relatório Final

```
=== FASE 1: IMPORTANDO DADOS CADASTRAIS (Sheet 1) ===
Total de linhas no cadastro: 150
✓ 145 registros cadastrais carregados

=== FASE 2: IMPORTANDO VALORES MENSAIS (Sheet 0) ===
Identificando colunas de meses...
  Col 3 ("Setembro") = Set/2024
  Col 4 ("Setembro") = Set/2024
  Col 5 ("Outubro") = Out/2024
  Col 6 ("Novembro") = Nov/2024
✓ 4 colunas de meses identificadas

=== IMPORTAÇÃO CONCLUÍDA ===
✓ Incluídos: 25
✓ Alterados: 120
⊘ Ignorados: 5
✗ Erros: 3

=== ERROS DETALHADOS ===
Cadastro Linha 45: Email inválido "teste" - Nome: "Ana Costa"
ERRO Valores Linha 78: Null value | Nome: "Carlos Dias"
```

---

**Data:** 2026-02-13  
**Versão:** 3.0  
**Tipo:** Importação Completa (Duas Planilhas)
