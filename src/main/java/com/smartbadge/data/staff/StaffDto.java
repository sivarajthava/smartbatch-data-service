package com.smartbadge.data.staff;


import java.util.List;

import com.fasterxml.jackson.annotation.JsonInclude;
import com.smartbadge.data.leave.LeaveDocumentDto;
import com.smartbadge.data.team.TeamDocumentDto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@JsonInclude(JsonInclude.Include.NON_NULL)
public class StaffDto {
    private String staffId;
    private String name;
    private String email;
    private Title title;
    private String jobTitle;
    private String grade;
    private BusinessCardType businessCardType;
    private LeaveDocumentDto leaves;
    private TeamDocumentDto teamMembers;
    private List<AddressDto> addresses;
}
