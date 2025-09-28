proc writeHelp() =
  echo """
NiStow 0.0.1 (manage your dotfiles hopefuly easily)

Allowed arguments:
  -h | --help       : show help
  -v | --version    : show version
  """

proc writeVersion() =
  echo "NiStow version 0.0.1"

proc cli*() =
  var
    simulate, verbose, force: bool = false
    app, dest: string = ""

  if paramCount() == 0:
    writeHelp()
    quit(0)

  for kind, key, val in getopt():
    case kind
    of cmdLongOption, cmdShortOption:
      case key
      of "help", "h":
        writeHelp()
        quit()
      of "version", "v":
        writeVersion()
        quit()
      else:
        discard
    else:
      discard
