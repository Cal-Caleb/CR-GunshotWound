RegisterKeyMapping('+S/D/C/MR', 'Revival', 'KEYBOARD', 'E')
RegisterKeyMapping('+CR/HS/R/ENT', 'Enter Hospital', 'KEYBOARD', 'E')

if not Config.Framework then
    RegisterKeyMapping('+CR/SM/P', 'Pickup Medical Item', 'KEYBOARD', 'E')
    RegisterKeyMapping('+CR/SM/OMM', 'Open Medical Menu', 'KEYBOARD', 'H')
    RegisterKeyMapping('+CR/SM/OMM/M', 'Open Medical Menu Modifier', 'KEYBOARD', 'LCONTROL')
end