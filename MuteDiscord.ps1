param([Parameter(Mandatory)][long]$WindowHandle)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName UIAutomationClient, UIAutomationTypes
Add-Type -TypeDefinition 'public static class DiscordWindow {
    [System.Runtime.InteropServices.DllImport("user32.dll")]
    public static extern System.IntPtr GetForegroundWindow();
}'

function Get-MicrophoneButton($Root) {
    $condition = [Windows.Automation.PropertyCondition]::new(
        [Windows.Automation.AutomationElement]::ControlTypeProperty,
        [Windows.Automation.ControlType]::Button)
    $buttons = $Root.FindAll([Windows.Automation.TreeScope]::Descendants, $condition)
    $candidates = @($buttons | Where-Object {
        $_.Current.Name -cin @('Mute', 'Unmute') -and
        !$_.Current.IsOffscreen -and $_.Current.IsEnabled
    })
    if ($candidates.Count -eq 1) { return $candidates[0] }
}

$handle = [IntPtr]$WindowHandle
if ($handle -eq [IntPtr]::Zero -or [DiscordWindow]::GetForegroundWindow() -ne $handle) { exit 1 }
$root = [Windows.Automation.AutomationElement]::FromHandle($handle)
if ((Get-Process -Id $root.Current.ProcessId).ProcessName -ine 'Discord') { exit 1 }
$button = Get-MicrophoneButton $root
if (!$button) { exit 1 }
if ($button.Current.Name -ceq 'Unmute') { exit 0 }
$invoke = $button.GetCurrentPattern([Windows.Automation.InvokePattern]::Pattern)
if ([DiscordWindow]::GetForegroundWindow() -ne $handle -or $button.Current.Name -cne 'Mute') { exit 1 }
$invoke.Invoke()
Start-Sleep -Milliseconds 500
$after = Get-MicrophoneButton $root
if ($after -and $after.Current.Name -ceq 'Unmute') { exit 0 }
exit 1
