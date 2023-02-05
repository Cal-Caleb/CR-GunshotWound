ConfigurationPraser.Defaults.Main = [[
|| If you forget the default value for any of these, you can set the value to __DEFAULT__ ||


[FRAMEWORK OPTIONS]
on: false                               || If we enable framework compatability and options.
resource name: "qb-core"                || Resource name for your framework.
core export: "GetCoreObject"            || Export used to get the Core Object of your framework.


[ANALYTIC OPTIONS]
on: true                                || If you want to share analytics with CR Servers. I kindly ask you keep this on.
time between requests: 10               || Time between communications of your server and CR Servers, in minutes.


[LOCALIZATION OPTIONS]
active: "English"                       || Active Localization. Must be a file inside of "Localizations" Folder. Case Sensitive.


[DEVELOPER OPTIONS]
on: true                                || If developer options are enabled.
key: "RANDOM_GEN_KEY"                   || Private developer key. Don't try to guess at this.
]]