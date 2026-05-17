package com.smartbadge.data.shared.config;

import com.smartbadge.data.staff.Staff;
import com.smartbadge.data.staff.StaffDto;
import com.smartbadge.data.staff.StaffProfileDto;

import org.modelmapper.ModelMapper;
import org.modelmapper.convention.MatchingStrategies;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class ModelMapperConfig {

    @Bean
    public ModelMapper modelMapper() {
        ModelMapper modelMapper = new ModelMapper();
        modelMapper.getConfiguration()
                .setMatchingStrategy(MatchingStrategies.STRICT)
                .setSkipNullEnabled(true);

        modelMapper.typeMap(Staff.class, StaffDto.class)
                .addMapping(Staff::getAddresses, StaffDto::setAddresses);
        modelMapper.typeMap(Staff.class, StaffProfileDto.class)
                .addMapping(Staff::getAddresses, StaffProfileDto::setAddress);

        return modelMapper;
    }
}
