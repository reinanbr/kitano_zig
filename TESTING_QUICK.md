# Resumo Rápido - Testes kitano_zig

## Comandos Essenciais

```bash
# === EXECUÇÃO DIRETA (Desenvolvimento) ===
zig test src/logger.zig     # 5 testes do logger
zig run example.zig         # Executar exemplo

# === BUILD SYSTEM (Automação) ===
zig build test              # Todos os testes
zig build test-logger       # Apenas logger (5 testes)
zig build test-handlers     # Apenas handlers (0 testes)
zig build test-filters      # Apenas filters (0 testes)
zig build run               # Executar exemplo com cores

# === DEBUG ===
zig test src/logger.zig --test-filter "color"      # Teste específico
zig test src/logger.zig --test-no-exec             # Apenas compilar
zig test src/logger.zig -freference-trace=10       # Debug de erros
zig build --help                                   # Ver opções do build
```

## Build System Features ⚙️

**Comandos disponíveis:**
- `test` - Executa todos os testes (logger + handlers + filters)
- `test-logger` - Executa 5 testes do logger ✅
- `test-handlers` - Executa testes dos handlers 🔄
- `test-filters` - Executa testes dos filters 🔄
- `run` - Executa exemplo com output colorido ✅

**Compatibilidade:**
- ✅ Zig 0.15.1+
- ✅ Cross-platform (Linux/macOS/Windows)
- ✅ CI/CD ready

## Status dos Testes ✅

- **src/logger.zig**: 5 testes passando
  - ✅ log level values
  - ✅ log level string conversion  
  - ✅ log level color codes
  - ✅ log record creation
  - ✅ formatter creation

## Como Adicionar Novos Testes

1. Adicione no final do arquivo `.zig`:
```zig
test "nome do teste" {
    const testing = std.testing;
    try testing.expect(condition);
}
```

2. Execute: `zig test src/arquivo.zig`

## Estrutura Recomendada

```zig
// ============== TESTS ==============

test "funcionalidade específica" {
    const testing = std.testing;
    
    // Configuração
    const input = "test";
    
    // Ação  
    const result = myFunction(input);
    
    // Verificação
    try testing.expect(std.mem.eql(u8, result, "expected"));
}
```

Consulte `TESTING.md` para documentação completa.
