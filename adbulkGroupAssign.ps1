# Import required module
Import-Module ActiveDirectory

# File path to the CSV (update this path before running)
$csvPath = "C:\Path\To\staff.csv"

# Define the AD groups (update as needed)
$groups = @(
    "Group_A",
    "Group_B",
    "Group_C",
    "Group_D",
    "Group_E"
)

# Import the CSV file and extract usernames
$users = Import-Csv -Path $csvPath | Select-Object -ExpandProperty Username

# Initialize tracking arrays
$addedUsers = @()
$notAddedUsers = @()

foreach ($user in $users) {
    $userAdded = $false
    
    foreach ($group in $groups) {
        try {
            # Check if the user exists in AD before adding
            $userCheck = Get-ADUser -Identity $user -ErrorAction Stop
            Add-ADGroupMember -Identity $group -Members $user -ErrorAction Stop
            $userAdded = $true
        } catch {
            # Ignore errors (e.g., user not found or already in group)
        }
    }

    # Track added/not added users
    if ($userAdded) {
        Write-Host "User $user was successfully added to a group." -ForegroundColor Green
        $addedUsers += $user
    } else {
        Write-Host "User $user could not be added." -ForegroundColor Red
        $notAddedUsers += $user
    }
}

# Summary report
Write-Host "`nTotal Users Added: $($addedUsers.Count)" -ForegroundColor Green
Write-Host "Total Users Not Added: $($notAddedUsers.Count)" -ForegroundColor Red
