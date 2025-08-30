const std = @import("std");
const kitano = @import("src/lib.zig");

pub fn main() !void {
    // Criar um logger
    var logger = kitano.createLogger("ExampleApp");
    defer logger.deinit();

    // Configurar nível de logging
    logger.setLevel(kitano.LogLevel.DEBUG);

    // Exemplos de logging
    logger.debug("Esta é uma mensagem de debug");
    logger.info("Aplicação iniciada com sucesso");
    logger.warning("Este é um aviso importante");
    logger.err("Ocorreu um erro durante a execução");
    logger.critical("Erro crítico - sistema pode falhar");

    // Criar outro logger com nome diferente
    var db_logger = kitano.createLogger("Database");
    defer db_logger.deinit();
    
    db_logger.info("Conectando ao banco de dados...");
    db_logger.info("Conexão estabelecida");
    db_logger.warning("Query lenta detectada");
}
