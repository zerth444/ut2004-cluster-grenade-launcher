class ClusterMutator extends Mutator;

function PreBeginPlay()
{
    Super.PreBeginPlay();
    if (Level.NetMode != NM_Standalone)
        AddToPackageMap();
}

function string GetInventoryClassOverride(string InventoryClassName)
{
    InventoryClassName = Super.GetInventoryClassOverride(InventoryClassName);
    if (InventoryClassName ~= "Onslaught.ONSGrenadeLauncher")
        return "Cluster2004.ClusterGun";
    if (InventoryClassName ~= "Onslaught.ONSGrenadeAmmo")
        return "Cluster2004.ClusterAmmo";
    return InventoryClassName;
}

function class<Weapon> GetDefaultWeapon()
{
    local class<Weapon> Result;

    Result = Super.GetDefaultWeapon();
    if (Result == class'ONSGrenadeLauncher')
        return class'ClusterGun';
    return Result;
}

function bool CheckReplacement(Actor Other, out byte bSuperRelevant)
{
    local xWeaponBase WeaponBase;
    local WeaponLocker Locker;
    local int Index;

    WeaponBase = xWeaponBase(Other);
    if (WeaponBase != None && WeaponBase.WeaponType == class'ONSGrenadeLauncher')
        WeaponBase.WeaponType = class'ClusterGun';

    Locker = WeaponLocker(Other);
    if (Locker != None)
        for (Index = 0; Index < Locker.Weapons.Length; Index++)
            if (Locker.Weapons[Index].WeaponClass == class'ONSGrenadeLauncher')
                Locker.Weapons[Index].WeaponClass = class'ClusterGun';

    if (Other.Class == class'ONSGrenadePickup')
        return !ReplaceWith(Other, "Cluster2004.ClusterPickup");
    if (Other.Class == class'ONSGrenadeAmmoPickup' && ReplaceAmmo(ONSGrenadeAmmoPickup(Other)))
        return false;
    return Super.CheckReplacement(Other, bSuperRelevant);
}

function bool ReplaceAmmo(ONSGrenadeAmmoPickup Original)
{
    local ClusterAmmoPickup Replacement;

    Replacement = Spawn(class'ClusterAmmoPickup', Original.Owner, Original.Tag,
        Original.Location, Original.Rotation);
    if (Replacement == None)
        return false;
    Replacement.AmmoAmount = Original.AmmoAmount;
    Replacement.RespawnTime = Original.RespawnTime;
    Replacement.Event = Original.Event;
    if (Original.MyMarker != None)
    {
        Replacement.MyMarker = Original.MyMarker;
        Replacement.MyMarker.MarkedItem = Replacement;
        Original.MyMarker = None;
    }
    return true;
}

defaultproperties
{
    FriendlyName="Cluster Grenade Launcher"
    Description="Remote detonation scatters five bouncing charges with 0.7 second fuses."
    GroupName="ClusterGun"
}
