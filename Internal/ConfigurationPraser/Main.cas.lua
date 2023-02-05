for _,FilePath in pairs(ConfigurationPraser.FileList) do
    local FileText = LoadResourceFile(GetCurrentResourceName(), FilePath)

    ConfigurationPraser.Prase(FileText)
end