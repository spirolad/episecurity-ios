package com.episecurity.epibrother.dto.request;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;

public class AnalyzeMessageRequest {

    @NotBlank(message = "Le contenu du message ne peut pas être vide")
    @Size(max = 4000, message = "Le contenu à analyser est trop long (4000 caractères maximum)")
    private String content;

    public String getContent() {
        return content;
    }

    public void setContent(String content) {
        this.content = content;
    }
}