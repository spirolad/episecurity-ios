package com.episecurity.epibrother.security;

import com.episecurity.epibrother.dto.request.AnalyzeMessageRequest;
import com.episecurity.epibrother.dto.request.SendMessageRequest;
import jakarta.servlet.FilterChain;
import jakarta.validation.Validation;
import jakarta.validation.Validator;
import org.junit.jupiter.api.Test;
import org.springframework.mock.web.MockHttpServletRequest;
import org.springframework.mock.web.MockHttpServletResponse;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

class RequestSizeLimitTest {

    @Test
    void oversizedContentLengthIsRejectedWith413() throws Exception {
        RequestSizeLimitFilter filter = new RequestSizeLimitFilter();
        MockHttpServletRequest request = new MockHttpServletRequest("POST", "/api/messages/analyze");
        request.setContent(new byte[(int) RequestSizeLimitFilter.MAX_BODY_BYTES + 1]);
        MockHttpServletResponse response = new MockHttpServletResponse();
        FilterChain chain = mock(FilterChain.class);
        filter.doFilter(request, response, chain);
        assertEquals(413, response.getStatus());
        verifyNoInteractions(chain);
    }

    @Test
    void messageFieldsAreLimitedInSize() {
        Validator validator = Validation.buildDefaultValidatorFactory().getValidator();
        AnalyzeMessageRequest analyze = new AnalyzeMessageRequest();
        analyze.setContent("A".repeat(4001));
        assertFalse(validator.validate(analyze).isEmpty());
        analyze.setContent("A".repeat(4000));
        assertTrue(validator.validate(analyze).isEmpty());

        SendMessageRequest send = new SendMessageRequest(1L, 2L, "ENC:" + "A".repeat(24000));
        assertFalse(validator.validate(send).isEmpty());
        send = new SendMessageRequest(1L, 2L, "ENC:abc");
        send.setAnalysisContent("A".repeat(4001));
        assertFalse(validator.validate(send).isEmpty());
    }
}
