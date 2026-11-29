set -gx CARGO_HOME $XDG_DATA_HOME/cargo
set -gx CLIPPY_CONF_DIR $XDG_DATA_HOME/cargo/

set -gx CODELLDB_PATH (path resolve (command -v codelldb))
set -gx LIBLLDB_PATH (path resolve $CODELLDB_PATH/../../lldb/lib/liblldb.so)

fish_add_path -g $CARGO_HOME/bin
