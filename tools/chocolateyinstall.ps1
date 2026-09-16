$ErrorActionPreference = 'Stop'

$packageName = $env:ChocolateyPackageName

$url = "https://dl.frontapp.com/desktop/builds/3.77.0/Front-machine-3.77.0-x64.msi"

Write-Host "NOTE: This is an UNOFFICIAL, community-maintained Chocolatey package for Front."
Write-Host "It is not maintained or endorsed by Front and may lag behind official releases."

$packageArgs = @{
  packageName   = $packageName
  fileType      = 'MSI'
  url           = $url

  softwareName  = 'Front'

  checksum      = '8D31F5BAE39B002E80515074448355AB689A6770B340D75D6373528942523AAB'
  checksumType  = 'sha256'

  silentArgs    = "/qn /norestart /l*v `"$($env:TEMP)\$($packageName).3.77.0.MsiInstall.log`""
  validExitCodes= @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs