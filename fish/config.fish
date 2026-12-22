# add homebrew to PATH
if test -f /opt/homebrew/bin/brew
    eval (/opt/homebrew/bin/brew shellenv)
end

if status is-interactive
    # Commands to run in interactive sessions can go here
end

# >>> JVM installed by coursier >>>
set -gx JAVA_HOME "/Users/xihe.xie/Library/Caches/Coursier/arc/https/corretto.aws/downloads/resources/17.0.21.1.2/amazon-corretto-17.0.21.1.2-macosx-aarch64.tar.gz/amazon-corretto-17.jdk/Contents/Home"
# <<< JVM installed by coursier <<<

# starship prompt initialization
starship init fish | source

# thefuck
thefuck --alias | source
