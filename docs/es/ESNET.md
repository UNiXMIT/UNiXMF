# ES .NET Setup and Configuration

## Setup Script
[ES .NET Setup Script](..\..\windows\MFScripts\esNETsetup.ps1)  
Installs and Configures:  
- .NET / WCF FEATURES
- IIS MANAGEMENT TOOLS
- IIS WORLD WIDE WEB SERVICES
- IIS SECURITY
- SQL Server

After restarting, open an Enterprise Developer command prompt as Administrator and run: `wassetup`  

## Verifying a JES Region
### Create JCLDEMO Region
1. Open Enterprise Server for .NET Administration.
2. Regions > JES > Define Region
3. Database server instance: `(local)`
4. Region Name: `JCLDEMO`
5. Browse: `%ProgramData%\Micro Focus\Enterprise Developer\9.0\SEE\config\Region_JCLDEMO.config`
6. Finish.

### Start JCLDEMO Region
1. Regions > JES > JCLDEMO > Start/Stop Region > Cold Start > Start

### Configure and Start the Listener for the JCLDEMO Region
1. Configuration Editors > Listener > File Open
2. Open: `%ProgramFiles(x86)%\Micro Focus\Enterprise Developer\binAnyCPU\SEE\seelistener.exe.config`
3. In the Listener Configuration Editor, expand the Regions item and select the JCLDEMO region.
4. Database server instance: `(local)`
5. JCLDEMO > MFBINP > Port: `9122`
6. Click either File > Save, or the Save icon in the toolbar to save the file.
7. Click either Options > Start Listener, or the Start Listener icon in the toolbar to start the listener. 

### Run the JES Installation Verification Procedure
1. Regions > JES > JCLDEMO > Submit JCL
2. Browse: `%ProgramFiles(x86)%\Micro Focus\Enterprise Developer\etc\SEE\files\sys\JCLDEMO.jcl`
3. Submit Job as JES2.