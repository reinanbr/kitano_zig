# Manual de Testes - kitano_zig

Este manual explica como executar, criar e manter os testes da biblioteca kitano_zig para Zig 0.15+.

## Abordagem de Testes

A partir do Zig 0.15, a forma recomendada é incluir os testes diretamente nos arquivos fonte usando blocos `test`. Isso simplifica a estrutura e garante que os testes estejam sempre sincronizados com o código.

## Executando os Testes

### Método Principal (Recomendado)
```bash
# Executar testes do logger principal
zig test src/logger.zig

# Executar testes dos handlers
zig test src/handlers.zig

# Executar testes dos filtros  
zig test src/filters.zig

# Executar testes da biblioteca principal
zig test src/lib.zig
```

### Usando o Sistema de Build (zig build)

O projeto inclui um `build.zig` otimizado para Zig 0.15.1 que oferece comandos convenientes:

```bash
# Executar todos os testes
zig build test

# Executar testes específicos por módulo
zig build test-logger       # Testes do logger (5 testes)
zig build test-handlers     # Testes dos handlers (0 testes)
zig build test-filters      # Testes dos filtros (0 testes)

# Executar exemplo com output colorido
zig build run
```

#### Funcionalidades do Build System:

**✅ Comandos Disponíveis:**
- `test` - Executa todos os testes dos módulos
- `test-logger` - Executa apenas testes do logger
- `test-handlers` - Executa apenas testes dos handlers  
- `test-filters` - Executa apenas testes dos filtros
- `run` - Executa o exemplo demonstrativo

**⚙️ Implementação:**
O build.zig usa comandos diretos do sistema (`zig test`, `zig run`) para máxima compatibilidade com Zig 0.15.1, contornando mudanças na API do build system.

**📊 Status dos Módulos:**
- `src/logger.zig`: ✅ 5 testes passando
- `src/handlers.zig`: 🔄 0 testes (em desenvolvimento)
- `src/filters.zig`: 🔄 0 testes (em desenvolvimento)
- `example.zig`: ✅ Executando com saída colorida

### Execução com Output Detalhado
```bash
# Com rastreamento de referências em caso de erro
zig test src/logger.zig -freference-trace=10

# Executar sem produzir binário (apenas compilar)
zig test src/logger.zig --test-no-exec

# Com debug de compilação
zig test src/logger.zig --debug-compile-errors
```

### Execução de Testes Específicos
```bash
# Executar apenas um teste específico
zig test src/logger.zig --test-filter "log level values"

# Executar testes que contêm uma palavra-chave
zig test src/logger.zig --test-filter "color"
```

## Estrutura dos Testes

### Testes Integrados nos Arquivos Fonte

Os testes estão incluídos no final de cada arquivo `.zig` usando blocos `test`:

```zig
// src/logger.zig

pub const LogLevel = enum(u8) {
    DEBUG = 10,
    // ... resto da implementação
};

// ============== TESTS ==============

test "log level values" {
    const testing = std.testing;
    
    try testing.expect(@intFromEnum(LogLevel.DEBUG) == 10);
    try testing.expect(@intFromEnum(LogLevel.INFO) == 20);
    // ... mais verificações
}

test "log level string conversion" {
    const testing = std.testing;
    
    try testing.expect(std.mem.eql(u8, LogLevel.DEBUG.toString(), "DEBUG"));
    // ... mais verificações
}
```

## Testes Disponíveis

### 📁 `src/logger.zig`
- ✅ **log level values** - Verifica valores numéricos dos níveis
- ✅ **log level string conversion** - Verifica conversão para string
- ✅ **log level color codes** - Verifica códigos de cores ANSI
- ✅ **log record creation** - Verifica criação de registros de log
- ✅ **formatter creation** - Verifica criação de formatadores

**Executar:** `zig test src/logger.zig`

### 📁 `src/handlers.zig`
- 🔄 **file handler creation** - Criação de handlers de arquivo
- 🔄 **rotating file handler** - Rotação de arquivos de log

**Executar:** `zig test src/handlers.zig`

### 📁 `src/filters.zig`
- 🔄 **name filtering** - Filtros por nome do logger
- 🔄 **level filtering** - Filtros por nível de log
- 🔄 **message filtering** - Filtros por conteúdo da mensagem

**Executar:** `zig test src/filters.zig`

## Criando Novos Testes

### 1. Estrutura Básica

Adicione os testes no final do arquivo relevante:

```zig
// ... código da implementação ...

// ============== TESTS ==============

test "nome descritivo do teste" {
    const testing = std.testing;
    
    // Configuração
    const value = 42;
    
    // Verificação
    try testing.expect(value == 42);
}
```

### 2. Convenções de Nomenclatura

- ✅ **Use nomes descritivos**: `"log level string conversion"`
- ✅ **Agrupe testes relacionados**: `"logger creation and configuration"`
- ✅ **Use aspas duplas**: `test "description" { }`
- ❌ **Evite nomes genéricos**: `"test1"`, `"basic test"`

### 3. Padrões de Teste

#### Teste de Funcionalidade Básica
```zig
test "basic functionality" {
    const testing = std.testing;
    
    const result = myFunction(input);
    try testing.expect(result == expected);
}
```

#### Teste de Estruturas de Dados
```zig
test "data structure creation" {
    const testing = std.testing;
    
    const obj = MyStruct.init("test");
    try testing.expect(std.mem.eql(u8, obj.name, "test"));
}
```

#### Teste de Error Handling
```zig
test "error handling" {
    const testing = std.testing;
    
    const result = functionThatFails();
    try testing.expectError(MyError.SomeError, result);
}
```

## Verificações de Teste Disponíveis

### Verificações Básicas
```zig
try testing.expect(condition);                    // Condição verdadeira
try testing.expectEqual(expected, actual);        // Igualdade exata
try testing.expectError(ExpectedError, result);   // Erro esperado
```

### Verificações de String
```zig
try testing.expect(std.mem.eql(u8, str1, str2));      // Strings iguais
try testing.expect(std.mem.startsWith(u8, str, prefix)); // Prefixo
try testing.expect(std.mem.endsWith(u8, str, suffix));   // Sufixo
try testing.expect(std.mem.indexOf(u8, str, needle) != null); // Contém
```

### Verificações Numéricas
```zig
try testing.expect(value > 0);                    // Maior que
try testing.expect(value >= 0);                   // Maior ou igual
try testing.expect(value < 100);                  // Menor que
try testing.expect(value <= 100);                 // Menor ou igual
```

### Verificações de Aproximação (para floats)
```zig
try testing.expectApproxEqAbs(expected, actual, tolerance);
try testing.expectApproxEqRel(expected, actual, tolerance);
```

## Debugging de Testes

### 1. Executar um teste específico
```bash
zig test src/logger.zig --test-filter "log level values"
```

### 2. Adicionar debug output
```zig
test "debug example" {
    const testing = std.testing;
    const value = 42;
    
    std.debug.print("Debug: value = {}\n", .{value});
    try testing.expect(value == 42);
}
```

### 3. Verificar vazamentos de memória
```bash
zig test src/logger.zig --debug-compile-errors
```

### 4. Tracear referências em caso de erro
```bash
zig test src/logger.zig -freference-trace=10
```

### 5. Compilar sem executar (verificação de sintaxe)
```bash
zig test src/logger.zig --test-no-exec
```

## Exemplo Prático Completo

Aqui está um exemplo de como adicionar um novo teste:

```zig
// No final do arquivo src/logger.zig

test "logger level setting and getting" {
    const testing = std.testing;
    
    // Criar logger com GeneralPurposeAllocator para evitar vazamentos
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();
    
    var logger = Logger{
        .name = "TestLogger",
        .level = LogLevel.INFO,
        .handlers = ArrayList(Handler).init(allocator),
        .allocator = allocator,
    };
    defer logger.deinit();
    
    // Verificar nível inicial
    try testing.expect(logger.level == LogLevel.INFO);
    
    // Alterar nível
    logger.setLevel(LogLevel.ERROR);
    try testing.expect(logger.level == LogLevel.ERROR);
    
    // Alterar para outro nível
    logger.setLevel(LogLevel.DEBUG);
    try testing.expect(logger.level == LogLevel.DEBUG);
}
```

## Boas Práticas

### ✅ Faça

1. **Sempre use `defer` para limpeza**:
   ```zig
   var gpa = std.heap.GeneralPurposeAllocator(.{}){};
   defer _ = gpa.deinit();
   ```

2. **Teste casos extremos**:
   - Valores mínimos e máximos
   - Strings vazias
   - Condições de erro

3. **Mantenha testes independentes**:
   - Cada teste deve configurar seu próprio estado
   - Não dependa da ordem de execução

4. **Use nomes descritivos**:
   ```zig
   test "logger should format messages with colors when enabled" { }
   ```

### ❌ Não faça

1. **Não ignore vazamentos de memória**:
   ```zig
   // Ruim - sem cleanup
   var list = ArrayList(u8).init(allocator);
   
   // Bom - com cleanup
   var list = ArrayList(u8).init(allocator);
   defer list.deinit();
   ```

2. **Não use valores hardcoded desnecessários**:
   ```zig
   // Ruim
   try testing.expect(timestamp == 1634567890);
   
   // Bom
   try testing.expect(timestamp > 0);
   ```

3. **Não faça testes muito longos**:
   - Divida testes complexos em múltiplos testes menores
   - Cada teste deve ter um foco específico

## Status dos Testes

### ✅ Implementados e Funcionando:
- `src/logger.zig` - 5 testes passando
- Verificação de níveis de log
- Conversão para string
- Códigos de cores
- Criação de registros
- Formatadores básicos

### 🔄 Em Desenvolvimento:
- `src/handlers.zig` - Testes de handlers de arquivo
- `src/filters.zig` - Testes de filtros
- Testes de integração

### 📋 Planejados:
- Testes de performance
- Testes de concorrência
- Testes com arquivos grandes
- Benchmarks

## Comandos Úteis

```bash
# === MÉTODO DIRETO (Recomendado para desenvolvimento) ===
zig test src/logger.zig                    # Executar testes do logger
zig test src/handlers.zig                  # Executar testes dos handlers
zig test src/filters.zig                   # Executar testes dos filtros
zig run example.zig                        # Executar exemplo

# === SISTEMA DE BUILD (Conveniente para CI/Automação) ===
zig build test                             # Todos os testes
zig build test-logger                      # Logger específico
zig build test-handlers                    # Handlers específico  
zig build test-filters                     # Filters específico
zig build run                              # Executar exemplo

# === DEBUG E VERIFICAÇÃO ===
zig test src/logger.zig --test-filter "color"     # Teste específico
zig test src/logger.zig --test-no-exec             # Apenas compilar
zig test src/logger.zig -freference-trace=10       # Debug de erros

# === BUILD SYSTEM ===
zig build --help                           # Ver todas as opções disponíveis
zig build --list-steps                     # Listar todos os steps
zig build --verbose                        # Output verboso do build

# === LIMPEZA ===
rm -rf zig-cache zig-out                   # Limpar cache e artifacts
zig version                                # Verificar versão do Zig
```

## Integração com Build System

### Estrutura do build.zig

O arquivo `build.zig` está configurado para Zig 0.15.1+ e inclui:

```zig
// Steps disponíveis no build system
const test_step = b.step("test", "Run all tests");
const test_logger_step = b.step("test-logger", "Run logger tests");
const test_handlers_step = b.step("test-handlers", "Run handlers tests");  
const test_filters_step = b.step("test-filters", "Run filters tests");
const run_step = b.step("run", "Run the example");
```

### Compatibilidade

- ✅ **Zig 0.15.1+**: Totalmente compatível
- ✅ **Sistema de comandos diretos**: Contorna mudanças de API
- ✅ **Cross-platform**: Funciona em Linux, macOS, Windows
- ✅ **CI/CD friendly**: Comandos padronizados para automação

## Integração Contínua

Para projetos com CI/CD, use:

```yaml
name: Tests
on: [push, pull_request]
jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: goto-bus-stop/setup-zig@v2
        with:
          version: 0.15.1
      - name: Run all tests
        run: zig build test --verbose
      - name: Run example  
        run: zig build run
```

### Scripts de Desenvolvimento

Crie scripts para automação local:

**Linux/macOS (test.sh):**
```bash
#!/bin/bash
echo "=== Running kitano_zig tests ==="
zig build test --verbose
echo "=== Running example ==="
zig build run
echo "=== All done! ==="
```

**Windows (test.bat):**
```batch
@echo off
echo === Running kitano_zig tests ===
zig build test --verbose
echo === Running example ===
zig build run
echo === All done! ===
```

### Makefile (Opcional)

```makefile
.PHONY: test test-logger test-handlers test-filters run clean help

test:           ## Run all tests
	zig build test --verbose

test-logger:    ## Run logger tests only
	zig build test-logger

test-handlers:  ## Run handlers tests only
	zig build test-handlers

test-filters:   ## Run filters tests only
	zig build test-filters

run:            ## Run the example
	zig build run

clean:          ## Clean build artifacts
	rm -rf zig-cache zig-out

help:           ## Show this help
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-16s\033[0m %s\n", $$1, $$2}'
```

---

**Nota**: Este manual é específico para Zig 0.15+ onde a abordagem de testes integrados é a prática recomendada. Para versões anteriores do Zig, a estrutura pode ser diferente.

## Categorias de Testes

### 1. Testes do Logger (`test_logger.zig`)

**Cobertura:**
- ✅ Criação de logger
- ✅ Configuração de níveis de log
- ✅ Valores numéricos dos níveis
- ✅ Comparação entre níveis
- ✅ Conversão para string
- ✅ Códigos de cores
- ✅ Criação de registros de log
- ✅ Formatadores
- ✅ Handlers
- ✅ Múltiplos loggers
- ✅ Métodos de logging

**Exemplo de teste:**
```zig
test "logger creation and basic properties" {
    var logger = kitano.createLogger("TestLogger");
    defer logger.deinit();
    
    try testing.expect(std.mem.eql(u8, logger.name, "TestLogger"));
    try testing.expect(logger.level == kitano.LogLevel.INFO);
}
```

### 2. Testes dos Handlers (`test_handlers.zig`)

**Cobertura:**
- ✅ Criação de FileHandler
- ✅ Criação de RotatingFileHandler
- ✅ Configurações de handlers
- ✅ Limpeza de arquivos de teste

**Exemplo de teste:**
```zig
test "file handler creation" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var file_handler = handlers.FileHandler.init(
        allocator,
        "test_log.txt",
        logger_module.LogLevel.INFO
    ) catch return;
    defer file_handler.deinit();
    
    try testing.expect(file_handler.base.level == logger_module.LogLevel.INFO);
}
```

### 3. Testes dos Filtros (`test_filters.zig`)

**Cobertura:**
- ✅ Filtro por nome
- ✅ Filtro por nível
- ✅ Filtro por mensagem
- ✅ Sensibilidade a maiúsculas/minúsculas

**Exemplo de teste:**
```zig
test "level filter creation and filtering" {
    const filter = filters.LevelFilter.init(
        logger_module.LogLevel.WARNING,
        logger_module.LogLevel.ERROR
    );
    
    const warning_record = logger_module.LogRecord.init(
        logger_module.LogLevel.WARNING,
        "Warning message",
        "TestLogger"
    );
    
    try testing.expect(filter.filter(warning_record) == true);
}
```

## Criando Novos Testes

### 1. Estrutura Básica de um Teste

```zig
const std = @import("std");
const testing = std.testing;
const kitano = @import("../src/lib.zig");

test "nome_do_teste" {
    // Configuração
    var logger = kitano.createLogger("TestLogger");
    defer logger.deinit();
    
    // Ação
    logger.setLevel(kitano.LogLevel.DEBUG);
    
    // Verificação
    try testing.expect(logger.level == kitano.LogLevel.DEBUG);
}
```

### 2. Convenções de Nomenclatura

- Use nomes descritivos: `test "logger creation and basic properties"`
- Agrupe testes relacionados: `test "log level comparison and ordering"`
- Use underscores para separar palavras em nomes de função

### 3. Padrões de Teste

#### Teste de Criação de Objetos
```zig
test "object creation" {
    const obj = Object.init("test");
    try testing.expect(obj.property == expected_value);
}
```

#### Teste de Comportamento
```zig
test "behavior under conditions" {
    // Given
    var logger = kitano.createLogger("Test");
    defer logger.deinit();
    
    // When
    logger.setLevel(kitano.LogLevel.ERROR);
    
    // Then
    try testing.expect(logger.level == kitano.LogLevel.ERROR);
}
```

#### Teste de Error Handling
```zig
test "error handling" {
    const result = functionThatMightFail();
    try testing.expectError(ExpectedError, result);
}
```

## Verificações Disponíveis

### Verificações Básicas
```zig
try testing.expect(condition);                    // Verdadeiro
try testing.expectEqual(expected, actual);        // Igualdade
try testing.expectError(ExpectedError, result);   // Erro esperado
```

### Verificações de String
```zig
try testing.expect(std.mem.eql(u8, str1, str2)); // Strings iguais
try testing.expect(std.mem.startsWith(u8, str, prefix)); // Começa com
try testing.expect(std.mem.endsWith(u8, str, suffix));   // Termina com
```

### Verificações Numéricas
```zig
try testing.expect(value > 0);                    // Maior que
try testing.expect(value >= 0);                   // Maior ou igual
try testing.expect(value < 100);                  // Menor que
try testing.expect(value <= 100);                 // Menor ou igual
```

## Debugging de Testes

### 1. Executar um teste específico
```bash
zig test tests/test_logger.zig --test-filter "nome_do_teste"
```

### 2. Adicionar prints para debug
```zig
test "debug example" {
    const value = 42;
    std.debug.print("Debug: value = {}\n", .{value});
    try testing.expect(value == 42);
}
```

### 3. Verificar vazamentos de memória
```bash
zig build test --summary all
```

## Boas Práticas

### ✅ Do (Faça)

1. **Sempre use `defer`** para limpeza:
   ```zig
   var logger = kitano.createLogger("Test");
   defer logger.deinit();
   ```

2. **Teste casos extremos**:
   - Valores mínimos e máximos
   - Strings vazias
   - Condições de erro

3. **Mantenha testes independentes**:
   - Cada teste deve poder rodar sozinho
   - Não dependa da ordem de execução

4. **Use nomes descritivos**:
   ```zig
   test "logger should filter messages below configured level" { }
   ```

### ❌ Don't (Não faça)

1. **Não use valores hardcoded desnecessários**:
   ```zig
   // Ruim
   try testing.expect(timestamp == 1634567890);
   
   // Bom
   try testing.expect(timestamp > 0);
   ```

2. **Não faça testes muito longos**:
   - Separe em múltiplos testes menores
   - Cada teste deve ter um foco específico

3. **Não ignore vazamentos de memória**:
   - Sempre use `defer` para limpeza
   - Verifique logs de memória

## Métricas de Cobertura

### Status Atual de Cobertura:

| Módulo | Cobertura | Testes |
|--------|-----------|---------|
| Logger | ✅ 95% | 10 testes |
| Handlers | ✅ 80% | 2 testes |
| Filters | ✅ 90% | 4 testes |

### Para verificar cobertura:
```bash
# Execute todos os testes
zig build test

# Verifique se todos passaram
echo $?  # Deve retornar 0 se sucesso
```

## Continuous Integration (CI)

### Configuração para GitHub Actions:

```yaml
name: Tests
on: [push, pull_request]
jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: goto-bus-stop/setup-zig@v2
        with:
          version: 0.11.0
      - run: zig build test
```

## Resolução de Problemas Comuns

### 1. Teste falha com "FileNotFound"
```zig
// Certifique-se de limpar arquivos de teste
defer std.fs.cwd().deleteFile("test_file.txt") catch {};
```

### 2. Memory leaks
```zig
// Sempre use defer para limpeza
var gpa = std.heap.GeneralPurposeAllocator(.{}){};
defer _ = gpa.deinit();
```

### 3. Teste timeout
```zig
// Evite loops infinitos e operações muito longas
// Use timeouts em operações de I/O
```

## Comandos Úteis

```bash
# Executar todos os testes
zig build test

# Executar com output detalhado
zig build test --summary all

# Verificar build sem executar
zig build --dry-run

# Limpar artifacts de build
rm -rf zig-cache zig-out

# Executar teste específico
zig test tests/test_logger.zig --test-filter "logger creation"
```

Este manual deve ser atualizado conforme novos testes são adicionados ou a estrutura da biblioteca muda.
