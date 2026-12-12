class ClusterGun extends ONSGrenadeLauncher;



defaultproperties
{
    ItemName="Cluster Grenade Launcher"
    Description="Remote detonation scatters five bouncing charges with 0.7 second fuses."
    PickupClass=class'ClusterPickup'
    AttachmentClass=class'ClusterAttachment'
    Skins(0)=Texture'Cluster2004.Art.ClusterBody'
    IconMaterial=Texture'Cluster2004.Art.ClusterIcon'
    IconCoords=(X1=0,Y1=0,X2=72,Y2=39)
    FireModeClass(0)=class'ClusterFire'
}
