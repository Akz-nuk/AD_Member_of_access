#This script adds a user to one or more Active Directory Groups
#You must have the Active Directory Module and the correct permissions

$member_access = @("Example_Group")

$target_user = "Example_User"

foreach($group in $member_access){
try {    Add-ADGroupMember -Identity $group -Members $target_user -ErrorAction STOP
        Write-Host "$target_user has been added to these groups $group"
}
catch {
    $message = $_
    Write-Warning -Message "$target_user hasn't been added to the $group because of $message" 
}

}
