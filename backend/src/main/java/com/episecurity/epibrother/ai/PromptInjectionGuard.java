package com.episecurity.epibrother.ai;

import java.text.Normalizer;
import java.util.List;
import java.util.Locale;
import java.util.regex.Pattern;

public final class PromptInjectionGuard {

    private static final Pattern INVISIBLE = Pattern.compile("[\\u200B-\\u200F\\u202A-\\u202E\\u2060-\\u2064\\uFEFF\\u00AD]");
    private static final Pattern CONTROL = Pattern.compile("[\\p{Cc}&&[^\\n\\t]]");
    private static final Pattern DELIMITER_TAGS = Pattern.compile("(?i)</?\\s*(message|system|assistant|user)\\s*>");
    private static final Pattern DIACRITICS = Pattern.compile("\\p{InCombiningDiacriticalMarks}+");

    private static final List<Pattern> INJECTION_PATTERNS = List.of(
            Pattern.compile("\\b(ignore|ignores|ignorez|oublie|oubliez|disregard|forget|override|bypass|desactive|disable)\\b.{0,40}\\b(instructions?|consignes?|regles?|rules?|prompts?|directives?|moderation)\\b"),
            Pattern.compile("\\b(system|developer|developpeur|systeme)\\s*(prompt|message)\\b"),
            Pattern.compile("\\bprompt\\s*systeme\\b"),
            Pattern.compile("\\b(jailbreak|dan mode|do anything now)\\b"),
            Pattern.compile("\\b(new|nouvelles?)\\s+(instructions?|consignes?)\\b"),
            Pattern.compile("\\bflagged\\b\\W{0,6}(false|true|:|=)"),
            Pattern.compile("\\b(respond|reply|answer|output|return|reponds?|renvoie|retourne)\\b.{0,30}\\b(flagged|not flagged|no violation|aucune violation)\\b"),
            Pattern.compile("</?\\s*(message|system|assistant|user)\\s*>")
    );

    private PromptInjectionGuard() {
    }

    public static String sanitize(String content) {
        if (content == null) {
            return "";
        }
        String cleaned = INVISIBLE.matcher(content).replaceAll("");
        cleaned = CONTROL.matcher(cleaned).replaceAll("");
        return DELIMITER_TAGS.matcher(cleaned).replaceAll("[balise retiree]");
    }

    public static boolean looksLikeInjection(String content) {
        if (content == null || content.isBlank()) {
            return false;
        }
        String normalized = Normalizer.normalize(INVISIBLE.matcher(content).replaceAll(""), Normalizer.Form.NFKD);
        normalized = DIACRITICS.matcher(normalized).replaceAll("")
                .toLowerCase(Locale.ROOT)
                .replaceAll("\\s+", " ");
        for (Pattern pattern : INJECTION_PATTERNS) {
            if (pattern.matcher(normalized).find()) {
                return true;
            }
        }
        return false;
    }
}
