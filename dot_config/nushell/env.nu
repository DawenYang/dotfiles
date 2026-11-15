# Nushell environment configuration

$env.PROMPT_INDICATOR_VI_INSERT = {|| "" }
$env.PROMPT_INDICATOR_VI_NORMAL = {|| "" }
$env.PROMPT_MULTILINE_INDICATOR = {|| "::: " }

$env.ENV_CONVERSIONS = {
    "PATH": {
        from_string: { |s| $s | split row (char esep) | path expand --no-symlink }
        to_string: { |v| $v | path expand --no-symlink | str join (char esep) }
    }
}

$env.NU_LIB_DIRS = [
    ($nu.default-config-dir | path join 'scripts')
]

$env.NU_PLUGIN_DIRS = [
    ($nu.default-config-dir | path join 'plugins')
]

# one-off starship configuration
if not ($nu.data-dir | path join "vendor/autoload/starship.nu" | path exists) {
    mkdir ($nu.data-dir | path join "vendor/autoload")
    starship init nu | save -f ($nu.data-dir | path join "vendor/autoload/starship.nu")
}

# Strawberry Perl (needed to build PostgreSQL)
# Order matters: MSYS2 must come before Strawberry, whose perl\bin ships
# conflicting libgcc/winpthread DLLs that make MSYS2's ld.exe fail silently.
$env.PATH = ($env.PATH | split row (char esep) | prepend [
    'C:\msys64\ucrt64\bin'
    'C:\Strawberry\perl\bin'
    'C:\Strawberry\perl\site\bin'
    'C:\pgsql\bin'
] | uniq)
