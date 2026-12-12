package com.episecurity.epibrother.ai;

import java.util.List;
import java.util.regex.Pattern;

public final class DlpScanner {

    private static final List<Pattern> SECRET_PATTERNS = List.of(
            Pattern.compile("-----BEGIN [A-Z ]*PRIVATE KEY-----"),
            Pattern.compile("\\bAKIA[0-9A-Z]{16}\\b"),
            Pattern.compile("\\beyJ[A-Za-z0-9_-]{10,}\\.[A-Za-z0-9_-]{10,}\\.[A-Za-z0-9_-]{10,}\\b"),
            Pattern.compile("\\bsk-[A-Za-z0-9]{20,}\\b"),
            Pattern.compile("\\bgh[pousr]_[A-Za-z0-9]{30,}\\b"),
            Pattern.compile("\\bxox[baprs]-[A-Za-z0-9-]{10,}\\b"),
            Pattern.compile("(?i)\\b(password|passwd|mot de passe|mdp|api[_ -]?key|secret|token)\\b[\\w\\s']{0,30}?\\s*(\\bis\\b|\\best\\b|:|=)\\s*(?=\\S*[0-9!@#$%^&*_\\-])\\S{8,}")
    );

    private DlpScanner() {
    }

    public static boolean containsSecret(String content) {
        if (content == null || content.isBlank()) {
            return false;
        }
        for (Pattern pattern : SECRET_PATTERNS) {
            if (pattern.matcher(content).find()) {
                return true;
            }
        }
        return false;
    }
}
