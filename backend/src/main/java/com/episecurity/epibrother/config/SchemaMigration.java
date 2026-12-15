package com.episecurity.epibrother.config;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.core.Ordered;
import org.springframework.core.annotation.Order;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Component;

/**
 * Migrations de schéma idempotentes pour les bases déjà initialisées
 * (init.sql n'est exécuté par Postgres qu'à la création du volume).
 */
@Component
@Order(Ordered.HIGHEST_PRECEDENCE)
public class SchemaMigration implements ApplicationRunner {

    private static final Logger log = LoggerFactory.getLogger(SchemaMigration.class);

    private final JdbcTemplate jdbcTemplate;

    public SchemaMigration(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    @Override
    public void run(ApplicationArguments args) {
        // Autorise le statut RESOLVED (clôture d'un signalement)
        jdbcTemplate.execute("ALTER TABLE signalements DROP CONSTRAINT IF EXISTS signalements_status_check");
        jdbcTemplate.execute("ALTER TABLE signalements ADD CONSTRAINT signalements_status_check "
                + "CHECK (status IN ('PENDING', 'REVIEWED', 'DISMISSED', 'RESOLVED'))");
        log.info("Contrainte signalements_status_check mise à jour (RESOLVED autorisé)");
    }
}
