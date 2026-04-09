package org.example.entity;

/**
 * Enum representing different roles of hotel staff.
 */
public enum StaffRole {
    MANAGER("Manager"),
    RECEPTIONIST("Receptionist"),
    HOUSEKEEPER("Housekeeper"),
    CHEF("Chef");

    private final String displayName;

    StaffRole(String displayName) {
        this.displayName = displayName;
    }

    public String getDisplayName() {
        return displayName;
    }

    @Override
    public String toString() {
        return displayName;
    }
}
