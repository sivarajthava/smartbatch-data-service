package com.smartbadge.data.team.dto;

import com.smartbadge.data.team.MemberStatus;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class UpdateTeamMemberRequest {
    private String name;
    private MemberStatus status;
    private String role;
}
