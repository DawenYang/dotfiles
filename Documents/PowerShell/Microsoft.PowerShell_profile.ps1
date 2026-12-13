# PowerShell profile (Windows). Managed by chezmoi.

# --- Line editing ---
Set-PSReadLineOption -EditMode Vi
Set-PSReadLineOption -HistoryNoDuplicates -MaximumHistoryCount 100000
try { Set-PSReadLineOption -PredictionSource History } catch {}  # fails when output is redirected
Set-PSReadLineOption -ViModeIndicator Cursor

# --- PATH ---
# Order matters: MSYS2 must come before Strawberry, whose perl\bin ships
# conflicting libgcc/winpthread DLLs that make MSYS2's ld.exe fail silently.
$prepend = @(
    'C:\msys64\ucrt64\bin'
    'C:\Strawberry\perl\bin'
    'C:\Strawberry\perl\site\bin'
    'C:\pgsql\bin'
)
$env:PATH = (($prepend + ($env:PATH -split ';')) | Where-Object { $_ } | Select-Object -Unique) -join ';'

# --- Chezmoi workflows ---
function czpush([Parameter(Mandatory)][string]$Message) {
    chezmoi git -- add -A
    chezmoi git -- commit -m $Message
    chezmoi git -- push
}
function cza { chezmoi apply @args }
function czr { chezmoi re-add @args }
function czd { chezmoi diff @args }
function czs { chezmoi status @args }
Set-Alias cz chezmoi

# --- Aliases ---
function ll { Get-ChildItem @args }
function la { Get-ChildItem -Force @args }
Set-Alias g git

# --- Prompt ---
if (Get-Command starship -ErrorAction SilentlyContinue) {
    Invoke-Expression (&starship init powershell)
}
