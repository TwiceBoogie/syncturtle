package com.syncturtle.services.workspace.controller;

import static org.assertj.core.api.Assertions.assertThat;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.verifyNoMoreInteractions;
import static org.mockito.Mockito.when;

import java.util.List;
import java.util.UUID;

import org.junit.jupiter.api.Test;
import org.springframework.http.HttpHeaders;
import org.springframework.http.ResponseEntity;

import com.syncturtle.services.workspace.dto.response.WorkspaceResponse;
import com.syncturtle.services.workspace.service.WorkspaceService;

class UserWorkspaceControllerTest {

    @Test
    void currentUserWorkspaceListIsNotStoredOrVaried() {
        UUID userId = UUID.randomUUID();
        WorkspaceService service = mock(WorkspaceService.class);
        List<WorkspaceResponse> workspaces = List.of();
        when(service.getCurrentUserWorkspaces(userId)).thenReturn(workspaces);

        ResponseEntity<List<WorkspaceResponse>> response = new UserWorkspaceController(service)
                .getCurrentUserWorkspace(userId);

        assertThat(response.getHeaders().getCacheControl()).contains("no-store");
        assertThat(response.getHeaders().get(HttpHeaders.VARY)).isNull();
        assertThat(response.getBody()).isSameAs(workspaces);
        verify(service).getCurrentUserWorkspaces(userId);
        verifyNoMoreInteractions(service);
    }

}
