Get-ChildItem * | Rename-Item -NewName { $_.Name -replace '\-extractpics.webp','.webp' }
Get-ChildItem * | Rename-Item -NewName { $_.Name -replace '\-0','0' }