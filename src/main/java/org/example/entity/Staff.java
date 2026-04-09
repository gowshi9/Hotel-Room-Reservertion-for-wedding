package org.example.entity;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import jakarta.persistence.*;
import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Pattern;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;
import org.example.permission.StaffPermission;
import org.example.permission.StaffPermissionFactory;

/**
 * Entity class representing a staff member.
 */
@Entity
@Table(name = "staff")
@JsonIgnoreProperties(ignoreUnknown = true)
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Staff {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @NotBlank(message = "First name is required")
    @Column(name = "first_name", nullable = false)
    private String firstName;

    @NotBlank(message = "Last name is required")
    @Column(name = "last_name", nullable = false)
    private String lastName;

    @Email(message = "Invalid email format")
    @Column(name = "email", unique = true)
    private String email;

    @Pattern(regexp = "^[0-9\\-\\+\\s\\(\\)]+$", message = "Invalid phone number format")
    @Column(name = "phone_number")
    private String phoneNumber;

    @Column(name = "address")
    private String address;

    @NotNull(message = "Role is required")
    @Enumerated(EnumType.STRING)
    @Column(name = "role", nullable = false)
    private StaffRole role;

    // Convenience method to get full name
    public String getFullName() {
        return firstName + " " + lastName;
    }

    /**
     * Get the permission object for this staff member based on their role.
     * This implements the abstraction of staff permissions for different roles.
     * 
     * @return the permission object for this staff member
     */
    @Transient
    public StaffPermission getPermission() {
        return StaffPermissionFactory.getPermissionForRole(this.role);
    }
}
