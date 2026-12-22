use zed_extension_api as zed;

struct Blood;

impl zed::Extension for Blood {
    fn new() -> Self {
        Self
    }

    fn language_server_command(
        &mut self,
        _: &zed::LanguageServerId,
        worktree: &zed::Worktree,
    ) -> zed::Result<zed::Command> {
        let command = worktree.which("blood").ok_or_else(|| {
            "Install Blood and put blood on your PATH to enable language support.".to_string()
        })?;

        Ok(zed::Command {
            command,
            args: vec!["lsp".into()],
            env: Default::default(),
        })
    }
}

zed::register_extension!(Blood);
