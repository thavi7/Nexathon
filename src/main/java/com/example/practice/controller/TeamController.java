package com.example.practice.controller;

import com.example.practice.dto.*;
import com.example.practice.service.TeamService;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RequestMapping("/team")
@RestController
public class TeamController {

    @Autowired
    private TeamService teamService;

    @GetMapping()
    @PreAuthorize("hasAnyRole('ADMIN','PARTICIPANT')")
    ResponseEntity<List<TeamDTO>> getAllTeams(){
        return new ResponseEntity<>( teamService.getAll(), HttpStatus.OK);
    }

    @GetMapping("/{id}")
    @PreAuthorize("hasAnyRole('ADMIN','PARTICIPANT')")
    ResponseEntity<TeamDTO> getAllTeams(@PathVariable Long id){
        return new ResponseEntity<>( teamService.getById(id), HttpStatus.OK);
    }

    @PostMapping()
    @PreAuthorize("hasAnyRole('PARTICIPANT')")
    ResponseEntity<TeamDTO> createTeam(@Valid @RequestBody AddTeamDTO addTeamDTO){
        return new ResponseEntity<>( teamService.createTeam(addTeamDTO), HttpStatus.CREATED);
    }

    @PreAuthorize("hasAnyRole('PARTICIPANT')")
    @DeleteMapping("/{id}")
    ResponseEntity<TeamDTO> deleteTeam(@PathVariable Long id){
        return new ResponseEntity<>( teamService.deleteTeam(id), HttpStatus.NO_CONTENT);
    }


    @GetMapping("/{id}/user")
    @PreAuthorize("hasAnyRole('PARTICIPANT')")
    ResponseEntity<List<UserDTO>> getAllUsersOfTeam(@PathVariable Long id){
        return new ResponseEntity<>( teamService.getAllUsersOfTeam(id), HttpStatus.OK);
    }

    @PostMapping("/{teamid}/user/{userid}")
    @PreAuthorize("hasAnyRole('PARTICIPANT')")
    ResponseEntity<TeamDTO> addUserToTeam(@PathVariable Long teamid, @PathVariable Long userid){
        return new ResponseEntity<>( teamService.addUserToTeam(teamid,userid), HttpStatus.OK);
    }

    @DeleteMapping("/{teamid}/user/{userid}")
    @PreAuthorize("hasAnyRole('PARTICIPANT')")
    ResponseEntity<TeamDTO> removeUserFromTeam(@PathVariable Long teamid, @PathVariable Long userid){
        return new ResponseEntity<>( teamService.removeUserFromTeam(teamid,userid), HttpStatus.NO_CONTENT);
    }

    @GetMapping("/{id}/reg")
    @PreAuthorize("hasAnyRole('ADMIN','PARTICIPANT')")
    ResponseEntity<List<RegistrationDTO>>getRegOfAteam(@PathVariable Long id){
        return new ResponseEntity<>(teamService.getRegOfAteam(id),HttpStatus.OK);
    }

    @GetMapping("/{id}/sub")
    @PreAuthorize("hasAnyRole('ADMIN','PARTICIPANT')")
    ResponseEntity<List<SubmissionDTO>> getAllsubmissionOfaTeam(@PathVariable Long id){
        return new ResponseEntity<>( teamService.getAllsubmissionOfaTeam(id), HttpStatus.OK);
    }

}
