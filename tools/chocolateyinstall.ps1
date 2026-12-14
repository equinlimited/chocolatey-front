$ErrorActionPreference = 'Stop'

$packageName = $env:ChocolateyPackageName

$url = "https://dl.frontapp.com/desktop/builds/3.83.1/Front-machine-3.83.1-x64.msi"

Write-Host "NOTE: This is an UNOFFICIAL, community-maintained Chocolatey package for Front."
Write-Host "It is not maintained or endorsed by Front and may lag behind official releases."

$packageArgs = @{
  packageName   = $packageName
  fileType      = 'MSI'
  url           = $url

  softwareName  = 'Front'

  checksum      = '7647AFCD6C51FB46694C6BB9C1728BD449189063190E3ABB7142C8B459014F95'
  checksumType  = 'sha256'

  silentArgs    = "/qn /norestart /l*v `"$($env:TEMP)\$($packageName).3.83.1.MsiInstall.log`""
  validExitCodes= @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs