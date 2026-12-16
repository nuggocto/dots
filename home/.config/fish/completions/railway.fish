# Print an optspec for argparse to handle cmd's options that are independent of any subcommand.
function __fish_railway_global_optspecs
	string join \n h/help V/version
end

function __fish_railway_needs_command
	# Figure out if the current invocation already has a command.
	set -l cmd (commandline -opc)
	set -e cmd[1]
	argparse -s (__fish_railway_global_optspecs) -- $cmd 2>/dev/null
	or return
	if set -q argv[1]
		# Also print the command, so this can be used to figure out what it is.
		echo $argv[1]
		return 1
	end
	return 0
end

function __fish_railway_using_subcommand
	set -l cmd (__fish_railway_needs_command)
	test -z "$cmd"
	and return 1
	contains -- $cmd[1] $argv
end

complete -c railway -n "__fish_railway_needs_command" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_needs_command" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_needs_command" -f -a "add" -d 'Add a service to your project'
complete -c railway -n "__fish_railway_needs_command" -f -a "agent" -d 'Interact with the Railway Agent'
complete -c railway -n "__fish_railway_needs_command" -f -a "api" -d 'Query the Railway public GraphQL API'
complete -c railway -n "__fish_railway_needs_command" -f -a "autoupdate" -d 'Manage auto-update preferences'
complete -c railway -n "__fish_railway_needs_command" -f -a "cdn" -d 'Manage CDN caching for a service'
complete -c railway -n "__fish_railway_needs_command" -f -a "ca" -d 'Manage Railway cloud agents'
complete -c railway -n "__fish_railway_needs_command" -f -a "code" -d 'Launch a coding agent on a Railway cloud agent VM'
complete -c railway -n "__fish_railway_needs_command" -f -a "completion" -d 'Generate completion script'
complete -c railway -n "__fish_railway_needs_command" -f -a "config" -d 'Manage Railway configuration and IaC ownership'
complete -c railway -n "__fish_railway_needs_command" -f -a "connect" -d 'Connect to a database\'s shell (psql for Postgres, mongosh for MongoDB, etc.)'
complete -c railway -n "__fish_railway_needs_command" -f -a "cron" -d 'View recent runs of a cron service or trigger one off-schedule'
complete -c railway -n "__fish_railway_needs_command" -f -a "deploy" -d 'Provisions a template into your project'
complete -c railway -n "__fish_railway_needs_command" -f -a "dev" -d 'Run Railway services locally'
complete -c railway -n "__fish_railway_needs_command" -f -a "develop" -d 'Run Railway services locally'
complete -c railway -n "__fish_railway_needs_command" -f -a "domain" -d 'Add, list, inspect, update, or delete domains for a service'
complete -c railway -n "__fish_railway_needs_command" -f -a "docs" -d 'Open Railway Documentation in default browser, or print doc URLs in non-interactive mode'
complete -c railway -n "__fish_railway_needs_command" -f -a "down" -d 'Remove the most recent deployment'
complete -c railway -n "__fish_railway_needs_command" -f -a "environment" -d 'Create, delete or link an environment'
complete -c railway -n "__fish_railway_needs_command" -f -a "env" -d 'Create, delete or link an environment'
complete -c railway -n "__fish_railway_needs_command" -f -a "flag" -d 'Manage feature flags'
complete -c railway -n "__fish_railway_needs_command" -f -a "flags" -d 'Manage feature flags'
complete -c railway -n "__fish_railway_needs_command" -f -a "init" -d 'Create a new project'
complete -c railway -n "__fish_railway_needs_command" -f -a "new" -d 'Create a new project'
complete -c railway -n "__fish_railway_needs_command" -f -a "link" -d 'Associate existing project with current directory, may specify projectId as an argument'
complete -c railway -n "__fish_railway_needs_command" -f -a "login" -d 'Sign in to Railway — also creates a new account if you don\'t have one'
complete -c railway -n "__fish_railway_needs_command" -f -a "logout" -d 'Logout of your Railway account'
complete -c railway -n "__fish_railway_needs_command" -f -a "logs" -d 'View build, deploy, HTTP, network flow, or DNS logs'
complete -c railway -n "__fish_railway_needs_command" -f -a "mcp" -d 'Connects AI agents to Railway\'s MCP server, or installs the MCP config into AI coding tools'
complete -c railway -n "__fish_railway_needs_command" -f -a "metrics" -d 'View resource and HTTP metrics for a Railway service'
complete -c railway -n "__fish_railway_needs_command" -f -a "open" -d 'Open your project dashboard'
complete -c railway -n "__fish_railway_needs_command" -f -a "outbound-network" -d 'Manage outbound networking for a service'
complete -c railway -n "__fish_railway_needs_command" -f -a "mysql" -d 'Manage MySQL features: high availability and point-in-time recovery'
complete -c railway -n "__fish_railway_needs_command" -f -a "postgres" -d 'Manage Postgres features: point-in-time recovery, high availability, and connection pooling'
complete -c railway -n "__fish_railway_needs_command" -f -a "private-network" -d 'Manage private networking for a service'
complete -c railway -n "__fish_railway_needs_command" -f -a "run" -d 'Run a local command using variables from the active environment'
complete -c railway -n "__fish_railway_needs_command" -f -a "local" -d 'Run a local command using variables from the active environment'
complete -c railway -n "__fish_railway_needs_command" -f -a "sandbox" -d 'Manage ephemeral sandboxes'
complete -c railway -n "__fish_railway_needs_command" -f -a "sandboxes" -d 'Manage ephemeral sandboxes'
complete -c railway -n "__fish_railway_needs_command" -f -a "sbx" -d 'Manage ephemeral sandboxes'
complete -c railway -n "__fish_railway_needs_command" -f -a "service" -d 'Manage services'
complete -c railway -n "__fish_railway_needs_command" -f -a "setup" -d 'Set up your editor for Railway agent functionality (skills, MCP, login)'
complete -c railway -n "__fish_railway_needs_command" -f -a "shell" -d 'Open a local subshell with Railway variables available'
complete -c railway -n "__fish_railway_needs_command" -f -a "skills" -d 'Install Railway agent skills for AI coding tools (Claude Code, Cursor, Codex, OpenCode, GitHub Copilot, Factory Droid, Pi, Antigravity, and all tools that support .agents/skills)'
complete -c railway -n "__fish_railway_needs_command" -f -a "ssh" -d 'Connect to a service via SSH or manage SSH keys'
complete -c railway -n "__fish_railway_needs_command" -f -a "starship" -d 'Starship Metadata'
complete -c railway -n "__fish_railway_needs_command" -f -a "status" -d 'Show information about a Railway project'
complete -c railway -n "__fish_railway_needs_command" -f -a "telemetry_cmd" -d 'Manage telemetry preferences'
complete -c railway -n "__fish_railway_needs_command" -f -a "telemetry" -d 'Manage telemetry preferences'
complete -c railway -n "__fish_railway_needs_command" -f -a "tcp-proxy" -d 'Manage public TCP proxies for a service'
complete -c railway -n "__fish_railway_needs_command" -f -a "trace" -d 'Manage tracing for a service in an environment and inspect its traces'
complete -c railway -n "__fish_railway_needs_command" -f -a "traces" -d 'Manage tracing for a service in an environment and inspect its traces'
complete -c railway -n "__fish_railway_needs_command" -f -a "tracing" -d 'Manage tracing for a service in an environment and inspect its traces'
complete -c railway -n "__fish_railway_needs_command" -f -a "unlink" -d 'Disassociate project from current directory'
complete -c railway -n "__fish_railway_needs_command" -f -a "up" -d 'Upload and deploy project from the current directory'
complete -c railway -n "__fish_railway_needs_command" -f -a "upgrade" -d 'Upgrade the Railway CLI to the latest version. Use `--yes` for non-interactive agent/script usage'
complete -c railway -n "__fish_railway_needs_command" -f -a "usage" -d 'Show workspace usage and manage usage limits'
complete -c railway -n "__fish_railway_needs_command" -f -a "variable" -d 'Manage environment variables for a service'
complete -c railway -n "__fish_railway_needs_command" -f -a "variables" -d 'Manage environment variables for a service'
complete -c railway -n "__fish_railway_needs_command" -f -a "vars" -d 'Manage environment variables for a service'
complete -c railway -n "__fish_railway_needs_command" -f -a "var" -d 'Manage environment variables for a service'
complete -c railway -n "__fish_railway_needs_command" -f -a "waf" -d 'Manage WAF settings for a service'
complete -c railway -n "__fish_railway_needs_command" -f -a "whoami" -d 'Get the current logged in user'
complete -c railway -n "__fish_railway_needs_command" -f -a "redeploy" -d 'Redeploy the latest deployment of a service'
complete -c railway -n "__fish_railway_needs_command" -f -a "redis" -d 'Manage Redis features: high availability'
complete -c railway -n "__fish_railway_needs_command" -f -a "restart" -d 'Restart the latest deployment of a service (without rebuilding)'
complete -c railway -n "__fish_railway_needs_command" -f -a "scale"
complete -c railway -n "__fish_railway_needs_command" -f -a "functions" -d 'Manage project functions'
complete -c railway -n "__fish_railway_needs_command" -f -a "function" -d 'Manage project functions'
complete -c railway -n "__fish_railway_needs_command" -f -a "func" -d 'Manage project functions'
complete -c railway -n "__fish_railway_needs_command" -f -a "fn" -d 'Manage project functions'
complete -c railway -n "__fish_railway_needs_command" -f -a "funcs" -d 'Manage project functions'
complete -c railway -n "__fish_railway_needs_command" -f -a "fns" -d 'Manage project functions'
complete -c railway -n "__fish_railway_needs_command" -f -a "list" -d 'List all projects in your Railway account'
complete -c railway -n "__fish_railway_needs_command" -f -a "ls" -d 'List all projects in your Railway account'
complete -c railway -n "__fish_railway_needs_command" -f -a "delete" -d 'Delete a project'
complete -c railway -n "__fish_railway_needs_command" -f -a "rm" -d 'Delete a project'
complete -c railway -n "__fish_railway_needs_command" -f -a "remove" -d 'Delete a project'
complete -c railway -n "__fish_railway_needs_command" -f -a "project" -d 'Manage projects'
complete -c railway -n "__fish_railway_needs_command" -f -a "projects" -d 'Manage projects'
complete -c railway -n "__fish_railway_needs_command" -f -a "bucket" -d 'Manage project buckets'
complete -c railway -n "__fish_railway_needs_command" -f -a "buckets" -d 'Manage project buckets'
complete -c railway -n "__fish_railway_needs_command" -f -a "volume" -d 'Manage project volumes'
complete -c railway -n "__fish_railway_needs_command" -f -a "volumes" -d 'Manage project volumes'
complete -c railway -n "__fish_railway_needs_command" -f -a "deployment" -d 'Manage deployments'
complete -c railway -n "__fish_railway_needs_command" -f -a "deployments" -d 'Manage deployments'
complete -c railway -n "__fish_railway_needs_command" -f -a "templates" -d 'Discover Railway templates'
complete -c railway -n "__fish_railway_needs_command" -f -a "template" -d 'Discover Railway templates'
complete -c railway -n "__fish_railway_needs_command" -f -a "check_updates" -d 'Test the update check'
complete -c railway -n "__fish_railway_needs_command" -f -a "check-updates" -d 'Test the update check'
complete -c railway -n "__fish_railway_needs_command" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand add" -s d -l database -d 'The name of the database to add' -r -f -a "{postgres\t'',mysql\t'',redis\t'',mongo\t''}"
complete -c railway -n "__fish_railway_using_subcommand add" -s s -l service -d 'The name of the service to create (leave blank for randomly generated)' -r
complete -c railway -n "__fish_railway_using_subcommand add" -s r -l repo -d 'The repo to link to the service' -r
complete -c railway -n "__fish_railway_using_subcommand add" -l branch -d 'Branch to deploy from when creating a service from a GitHub repo' -r
complete -c railway -n "__fish_railway_using_subcommand add" -s i -l image -d 'The docker image to link to the service' -r
complete -c railway -n "__fish_railway_using_subcommand add" -s v -l variables -d 'The "{key}={value}" environment variable pair to set the service variables. Example:' -r
complete -c railway -n "__fish_railway_using_subcommand add" -l verbose -d 'Verbose logging' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand add" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand add" -s h -l help -d 'Print help (see more with \'--help\')'
complete -c railway -n "__fish_railway_using_subcommand add" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand agent" -s p -l prompt -d 'Send a single prompt (omit for interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand agent" -l thread-id -d 'Continue an existing chat thread' -r
complete -c railway -n "__fish_railway_using_subcommand agent" -s s -l service -d 'Service to scope the chat to (name or ID)' -r
complete -c railway -n "__fish_railway_using_subcommand agent" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand agent" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand agent" -l list -d 'List existing agent threads for the current environment'
complete -c railway -n "__fish_railway_using_subcommand agent" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand agent" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand api; and not __fish_seen_subcommand_from schema search describe help" -s f -l file -d 'Read the GraphQL document from a file. Use \'-\' to read from stdin' -r
complete -c railway -n "__fish_railway_using_subcommand api; and not __fish_seen_subcommand_from schema search describe help" -l variables -d 'JSON variables object, or @PATH to read JSON from a file. Use @- for stdin' -r
complete -c railway -n "__fish_railway_using_subcommand api; and not __fish_seen_subcommand_from schema search describe help" -l var -d 'Set a typed variable as KEY=VALUE. VALUE is parsed as JSON when possible' -r
complete -c railway -n "__fish_railway_using_subcommand api; and not __fish_seen_subcommand_from schema search describe help" -l raw-var -d 'Set a string variable as KEY=VALUE' -r
complete -c railway -n "__fish_railway_using_subcommand api; and not __fish_seen_subcommand_from schema search describe help" -l operation-name -d 'GraphQL operation name to execute when the document contains multiple operations' -r
complete -c railway -n "__fish_railway_using_subcommand api; and not __fish_seen_subcommand_from schema search describe help" -l compact -d 'Print compact JSON'
complete -c railway -n "__fish_railway_using_subcommand api; and not __fish_seen_subcommand_from schema search describe help" -l allow-errors -d 'Exit successfully even when the GraphQL response has an errors array'
complete -c railway -n "__fish_railway_using_subcommand api; and not __fish_seen_subcommand_from schema search describe help" -s h -l help -d 'Print help (see more with \'--help\')'
complete -c railway -n "__fish_railway_using_subcommand api; and not __fish_seen_subcommand_from schema search describe help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand api; and not __fish_seen_subcommand_from schema search describe help" -a "schema" -d 'Print the live GraphQL introspection schema'
complete -c railway -n "__fish_railway_using_subcommand api; and not __fish_seen_subcommand_from schema search describe help" -a "search" -d 'Search GraphQL types and fields'
complete -c railway -n "__fish_railway_using_subcommand api; and not __fish_seen_subcommand_from schema search describe help" -a "describe" -d 'Describe a GraphQL type or field'
complete -c railway -n "__fish_railway_using_subcommand api; and not __fish_seen_subcommand_from schema search describe help" -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand api; and __fish_seen_subcommand_from schema" -l compact -d 'Print compact JSON'
complete -c railway -n "__fish_railway_using_subcommand api; and __fish_seen_subcommand_from schema" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand api; and __fish_seen_subcommand_from schema" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand api; and __fish_seen_subcommand_from search" -l kind -d 'Restrict search results to a kind' -r -f -a "{all\t'',type\t'',query\t'',mutation\t'',subscription\t'',field\t'',input\t'',enum\t''}"
complete -c railway -n "__fish_railway_using_subcommand api; and __fish_seen_subcommand_from search" -l limit -d 'Maximum number of results to print' -r
complete -c railway -n "__fish_railway_using_subcommand api; and __fish_seen_subcommand_from search" -l compact -d 'Print compact JSON'
complete -c railway -n "__fish_railway_using_subcommand api; and __fish_seen_subcommand_from search" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand api; and __fish_seen_subcommand_from search" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand api; and __fish_seen_subcommand_from describe" -l compact -d 'Print compact JSON'
complete -c railway -n "__fish_railway_using_subcommand api; and __fish_seen_subcommand_from describe" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand api; and __fish_seen_subcommand_from describe" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand api; and __fish_seen_subcommand_from help" -f -a "schema" -d 'Print the live GraphQL introspection schema'
complete -c railway -n "__fish_railway_using_subcommand api; and __fish_seen_subcommand_from help" -f -a "search" -d 'Search GraphQL types and fields'
complete -c railway -n "__fish_railway_using_subcommand api; and __fish_seen_subcommand_from help" -f -a "describe" -d 'Describe a GraphQL type or field'
complete -c railway -n "__fish_railway_using_subcommand api; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand autoupdate; and not __fish_seen_subcommand_from enable on disable off status skip help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand autoupdate; and not __fish_seen_subcommand_from enable on disable off status skip help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand autoupdate; and not __fish_seen_subcommand_from enable on disable off status skip help" -f -a "enable" -d 'Enable automatic updates'
complete -c railway -n "__fish_railway_using_subcommand autoupdate; and not __fish_seen_subcommand_from enable on disable off status skip help" -f -a "on" -d 'Enable automatic updates'
complete -c railway -n "__fish_railway_using_subcommand autoupdate; and not __fish_seen_subcommand_from enable on disable off status skip help" -f -a "disable" -d 'Disable automatic updates'
complete -c railway -n "__fish_railway_using_subcommand autoupdate; and not __fish_seen_subcommand_from enable on disable off status skip help" -f -a "off" -d 'Disable automatic updates'
complete -c railway -n "__fish_railway_using_subcommand autoupdate; and not __fish_seen_subcommand_from enable on disable off status skip help" -f -a "status" -d 'Show current auto-update status'
complete -c railway -n "__fish_railway_using_subcommand autoupdate; and not __fish_seen_subcommand_from enable on disable off status skip help" -f -a "skip" -d 'Skip the current pending version (useful if a release is broken)'
complete -c railway -n "__fish_railway_using_subcommand autoupdate; and not __fish_seen_subcommand_from enable on disable off status skip help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand autoupdate; and __fish_seen_subcommand_from enable" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand autoupdate; and __fish_seen_subcommand_from enable" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand autoupdate; and __fish_seen_subcommand_from on" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand autoupdate; and __fish_seen_subcommand_from on" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand autoupdate; and __fish_seen_subcommand_from disable" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand autoupdate; and __fish_seen_subcommand_from disable" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand autoupdate; and __fish_seen_subcommand_from off" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand autoupdate; and __fish_seen_subcommand_from off" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand autoupdate; and __fish_seen_subcommand_from status" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand autoupdate; and __fish_seen_subcommand_from status" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand autoupdate; and __fish_seen_subcommand_from skip" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand autoupdate; and __fish_seen_subcommand_from skip" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand autoupdate; and __fish_seen_subcommand_from help" -f -a "enable" -d 'Enable automatic updates'
complete -c railway -n "__fish_railway_using_subcommand autoupdate; and __fish_seen_subcommand_from help" -f -a "disable" -d 'Disable automatic updates'
complete -c railway -n "__fish_railway_using_subcommand autoupdate; and __fish_seen_subcommand_from help" -f -a "status" -d 'Show current auto-update status'
complete -c railway -n "__fish_railway_using_subcommand autoupdate; and __fish_seen_subcommand_from help" -f -a "skip" -d 'Skip the current pending version (useful if a release is broken)'
complete -c railway -n "__fish_railway_using_subcommand autoupdate; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand cdn; and not __fish_seen_subcommand_from status enable disable update purge help" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand cdn; and not __fish_seen_subcommand_from status enable disable update purge help" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand cdn; and not __fish_seen_subcommand_from status enable disable update purge help" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand cdn; and not __fish_seen_subcommand_from status enable disable update purge help" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand cdn; and not __fish_seen_subcommand_from status enable disable update purge help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand cdn; and not __fish_seen_subcommand_from status enable disable update purge help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand cdn; and not __fish_seen_subcommand_from status enable disable update purge help" -f -a "status" -d 'Show CDN settings for a service'
complete -c railway -n "__fish_railway_using_subcommand cdn; and not __fish_seen_subcommand_from status enable disable update purge help" -f -a "enable" -d 'Enable CDN caching'
complete -c railway -n "__fish_railway_using_subcommand cdn; and not __fish_seen_subcommand_from status enable disable update purge help" -f -a "disable" -d 'Disable CDN caching'
complete -c railway -n "__fish_railway_using_subcommand cdn; and not __fish_seen_subcommand_from status enable disable update purge help" -f -a "update" -d 'Update CDN caching settings'
complete -c railway -n "__fish_railway_using_subcommand cdn; and not __fish_seen_subcommand_from status enable disable update purge help" -f -a "purge" -d 'Purge cached content'
complete -c railway -n "__fish_railway_using_subcommand cdn; and not __fish_seen_subcommand_from status enable disable update purge help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand cdn; and __fish_seen_subcommand_from status" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand cdn; and __fish_seen_subcommand_from status" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand cdn; and __fish_seen_subcommand_from status" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand cdn; and __fish_seen_subcommand_from status" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand cdn; and __fish_seen_subcommand_from status" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand cdn; and __fish_seen_subcommand_from status" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand cdn; and __fish_seen_subcommand_from enable" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand cdn; and __fish_seen_subcommand_from enable" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand cdn; and __fish_seen_subcommand_from enable" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand cdn; and __fish_seen_subcommand_from enable" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand cdn; and __fish_seen_subcommand_from enable" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand cdn; and __fish_seen_subcommand_from enable" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand cdn; and __fish_seen_subcommand_from disable" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand cdn; and __fish_seen_subcommand_from disable" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand cdn; and __fish_seen_subcommand_from disable" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand cdn; and __fish_seen_subcommand_from disable" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand cdn; and __fish_seen_subcommand_from disable" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand cdn; and __fish_seen_subcommand_from disable" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand cdn; and __fish_seen_subcommand_from update" -l html-caching -d 'HTML caching mode' -r -f -a "{auto\t'',force\t'',never\t''}"
complete -c railway -n "__fish_railway_using_subcommand cdn; and __fish_seen_subcommand_from update" -l default-ttl -d 'Default TTL: 30m, 1h, 2h, 4h, 12h, 1d, or matching seconds' -r
complete -c railway -n "__fish_railway_using_subcommand cdn; and __fish_seen_subcommand_from update" -l purge-on-deploy -d 'Cache purge policy after successful deploys' -r -f -a "{off\t'',html\t'',all\t''}"
complete -c railway -n "__fish_railway_using_subcommand cdn; and __fish_seen_subcommand_from update" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand cdn; and __fish_seen_subcommand_from update" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand cdn; and __fish_seen_subcommand_from update" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand cdn; and __fish_seen_subcommand_from update" -l swr -d 'Honor stale-while-revalidate Cache-Control directives'
complete -c railway -n "__fish_railway_using_subcommand cdn; and __fish_seen_subcommand_from update" -l no-swr -d 'Ignore stale-while-revalidate Cache-Control directives'
complete -c railway -n "__fish_railway_using_subcommand cdn; and __fish_seen_subcommand_from update" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand cdn; and __fish_seen_subcommand_from update" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand cdn; and __fish_seen_subcommand_from update" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand cdn; and __fish_seen_subcommand_from purge" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand cdn; and __fish_seen_subcommand_from purge" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand cdn; and __fish_seen_subcommand_from purge" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand cdn; and __fish_seen_subcommand_from purge" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand cdn; and __fish_seen_subcommand_from purge" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand cdn; and __fish_seen_subcommand_from purge" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand cdn; and __fish_seen_subcommand_from help" -f -a "status" -d 'Show CDN settings for a service'
complete -c railway -n "__fish_railway_using_subcommand cdn; and __fish_seen_subcommand_from help" -f -a "enable" -d 'Enable CDN caching'
complete -c railway -n "__fish_railway_using_subcommand cdn; and __fish_seen_subcommand_from help" -f -a "disable" -d 'Disable CDN caching'
complete -c railway -n "__fish_railway_using_subcommand cdn; and __fish_seen_subcommand_from help" -f -a "update" -d 'Update CDN caching settings'
complete -c railway -n "__fish_railway_using_subcommand cdn; and __fish_seen_subcommand_from help" -f -a "purge" -d 'Purge cached content'
complete -c railway -n "__fish_railway_using_subcommand cdn; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand ca; and not __fish_seen_subcommand_from bootstrap setup desktop manage list ls create new ssh connect wake sleep delete rm herdr start help" -l bootstrap -d 'Create from a named bootstrap instead of the local default' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and not __fish_seen_subcommand_from bootstrap setup desktop manage list ls create new ssh connect wake sleep delete rm herdr start help" -l name -d 'Name for a newly created agent (defaults to a generated one)' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and not __fish_seen_subcommand_from bootstrap setup desktop manage list ls create new ssh connect wake sleep delete rm herdr start help" -l variable -d 'Set variables on a new VM; repeat or separate with commas (supports service references)' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and not __fish_seen_subcommand_from bootstrap setup desktop manage list ls create new ssh connect wake sleep delete rm herdr start help" -l code-port -d 'Enable a code endpoint on this port (requires --new)' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and not __fish_seen_subcommand_from bootstrap setup desktop manage list ls create new ssh connect wake sleep delete rm herdr start help" -l env-file -d 'Load a .env file (repeatable; --variable overrides file values)' -r -F
complete -c railway -n "__fish_railway_using_subcommand ca; and not __fish_seen_subcommand_from bootstrap setup desktop manage list ls create new ssh connect wake sleep delete rm herdr start help" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and not __fish_seen_subcommand_from bootstrap setup desktop manage list ls create new ssh connect wake sleep delete rm herdr start help" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and not __fish_seen_subcommand_from bootstrap setup desktop manage list ls create new ssh connect wake sleep delete rm herdr start help" -l dir -d 'Remote project directory for Codex/OpenCode server mode (default: /app)' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and not __fish_seen_subcommand_from bootstrap setup desktop manage list ls create new ssh connect wake sleep delete rm herdr start help" -l agent -d 'Existing cloud agent for a local Codex/OpenCode client, by name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and not __fish_seen_subcommand_from bootstrap setup desktop manage list ls create new ssh connect wake sleep delete rm herdr start help" -l codex -d 'Select Codex'
complete -c railway -n "__fish_railway_using_subcommand ca; and not __fish_seen_subcommand_from bootstrap setup desktop manage list ls create new ssh connect wake sleep delete rm herdr start help" -l opencode -d 'Select OpenCode'
complete -c railway -n "__fish_railway_using_subcommand ca; and not __fish_seen_subcommand_from bootstrap setup desktop manage list ls create new ssh connect wake sleep delete rm herdr start help" -l claude -d 'Select Claude Code'
complete -c railway -n "__fish_railway_using_subcommand ca; and not __fish_seen_subcommand_from bootstrap setup desktop manage list ls create new ssh connect wake sleep delete rm herdr start help" -l grok -d 'Select Grok CLI'
complete -c railway -n "__fish_railway_using_subcommand ca; and not __fish_seen_subcommand_from bootstrap setup desktop manage list ls create new ssh connect wake sleep delete rm herdr start help" -l railway -d 'Select Railway Agent (latest local TUI connected to the VM)'
complete -c railway -n "__fish_railway_using_subcommand ca; and not __fish_seen_subcommand_from bootstrap setup desktop manage list ls create new ssh connect wake sleep delete rm herdr start help" -l new -d 'Create a new VM'
complete -c railway -n "__fish_railway_using_subcommand ca; and not __fish_seen_subcommand_from bootstrap setup desktop manage list ls create new ssh connect wake sleep delete rm herdr start help" -l no-bootstrap -d 'Create without the local default bootstrap'
complete -c railway -n "__fish_railway_using_subcommand ca; and not __fish_seen_subcommand_from bootstrap setup desktop manage list ls create new ssh connect wake sleep delete rm herdr start help" -l keep-awake -d 'Accepted for compatibility; agents now always stay running on disconnect. `railway ca sleep` stops the compute bill'
complete -c railway -n "__fish_railway_using_subcommand ca; and not __fish_seen_subcommand_from bootstrap setup desktop manage list ls create new ssh connect wake sleep delete rm herdr start help" -l rm -d 'Delete this environment\'s agent and disk (prefer railway ca delete)'
complete -c railway -n "__fish_railway_using_subcommand ca; and not __fish_seen_subcommand_from bootstrap setup desktop manage list ls create new ssh connect wake sleep delete rm herdr start help" -l refresh-auth -d 'Replace cached Claude credentials with a new setup token'
complete -c railway -n "__fish_railway_using_subcommand ca; and not __fish_seen_subcommand_from bootstrap setup desktop manage list ls create new ssh connect wake sleep delete rm herdr start help" -l code-endpoint -d 'Enable a code endpoint on port 4096 (requires --new; automatic for local clients)'
complete -c railway -n "__fish_railway_using_subcommand ca; and not __fish_seen_subcommand_from bootstrap setup desktop manage list ls create new ssh connect wake sleep delete rm herdr start help" -l connection-json -d 'Return Codex/OpenCode credentials or Railway endpoint details as JSON'
complete -c railway -n "__fish_railway_using_subcommand ca; and not __fish_seen_subcommand_from bootstrap setup desktop manage list ls create new ssh connect wake sleep delete rm herdr start help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand ca; and not __fish_seen_subcommand_from bootstrap setup desktop manage list ls create new ssh connect wake sleep delete rm herdr start help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand ca; and not __fish_seen_subcommand_from bootstrap setup desktop manage list ls create new ssh connect wake sleep delete rm herdr start help" -a "bootstrap" -d 'Save and select reusable cloud-agent bootstraps'
complete -c railway -n "__fish_railway_using_subcommand ca; and not __fish_seen_subcommand_from bootstrap setup desktop manage list ls create new ssh connect wake sleep delete rm herdr start help" -a "setup" -d 'Configure how cloud agents are launched (default agent, skills)'
complete -c railway -n "__fish_railway_using_subcommand ca; and not __fish_seen_subcommand_from bootstrap setup desktop manage list ls create new ssh connect wake sleep delete rm herdr start help" -a "desktop" -d 'Connect a desktop coding app to a cloud agent'
complete -c railway -n "__fish_railway_using_subcommand ca; and not __fish_seen_subcommand_from bootstrap setup desktop manage list ls create new ssh connect wake sleep delete rm herdr start help" -a "manage" -d 'Open the TUI directly on the manage screen, skipping the first-run nudge'
complete -c railway -n "__fish_railway_using_subcommand ca; and not __fish_seen_subcommand_from bootstrap setup desktop manage list ls create new ssh connect wake sleep delete rm herdr start help" -a "list" -d 'List your cloud agents'
complete -c railway -n "__fish_railway_using_subcommand ca; and not __fish_seen_subcommand_from bootstrap setup desktop manage list ls create new ssh connect wake sleep delete rm herdr start help" -a "ls" -d 'List your cloud agents'
complete -c railway -n "__fish_railway_using_subcommand ca; and not __fish_seen_subcommand_from bootstrap setup desktop manage list ls create new ssh connect wake sleep delete rm herdr start help" -a "create" -d 'Create a cloud agent VM, without connecting to it'
complete -c railway -n "__fish_railway_using_subcommand ca; and not __fish_seen_subcommand_from bootstrap setup desktop manage list ls create new ssh connect wake sleep delete rm herdr start help" -a "new" -d 'Create a cloud agent VM, without connecting to it'
complete -c railway -n "__fish_railway_using_subcommand ca; and not __fish_seen_subcommand_from bootstrap setup desktop manage list ls create new ssh connect wake sleep delete rm herdr start help" -a "ssh" -d 'Connect to an existing cloud agent over SSH'
complete -c railway -n "__fish_railway_using_subcommand ca; and not __fish_seen_subcommand_from bootstrap setup desktop manage list ls create new ssh connect wake sleep delete rm herdr start help" -a "connect" -d 'Connect to an existing cloud agent over SSH'
complete -c railway -n "__fish_railway_using_subcommand ca; and not __fish_seen_subcommand_from bootstrap setup desktop manage list ls create new ssh connect wake sleep delete rm herdr start help" -a "wake" -d 'Wake a sleeping agent'
complete -c railway -n "__fish_railway_using_subcommand ca; and not __fish_seen_subcommand_from bootstrap setup desktop manage list ls create new ssh connect wake sleep delete rm herdr start help" -a "sleep" -d 'Put an agent to sleep, keeping its disk and stopping the compute bill'
complete -c railway -n "__fish_railway_using_subcommand ca; and not __fish_seen_subcommand_from bootstrap setup desktop manage list ls create new ssh connect wake sleep delete rm herdr start help" -a "delete" -d 'Delete an agent and everything on its disk'
complete -c railway -n "__fish_railway_using_subcommand ca; and not __fish_seen_subcommand_from bootstrap setup desktop manage list ls create new ssh connect wake sleep delete rm herdr start help" -a "rm" -d 'Delete an agent and everything on its disk'
complete -c railway -n "__fish_railway_using_subcommand ca; and not __fish_seen_subcommand_from bootstrap setup desktop manage list ls create new ssh connect wake sleep delete rm herdr start help" -a "herdr" -d 'Show cloud agents in herdr as machines (herdr 0.9+)'
complete -c railway -n "__fish_railway_using_subcommand ca; and not __fish_seen_subcommand_from bootstrap setup desktop manage list ls create new ssh connect wake sleep delete rm herdr start help" -a "start" -d 'Launch a coding agent on a cloud agent VM, without the TUI'
complete -c railway -n "__fish_railway_using_subcommand ca; and not __fish_seen_subcommand_from bootstrap setup desktop manage list ls create new ssh connect wake sleep delete rm herdr start help" -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from bootstrap" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from bootstrap" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from bootstrap" -f -a "list" -d 'List saved bootstraps and their status in an environment'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from bootstrap" -f -a "ls" -d 'List saved bootstraps and their status in an environment'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from bootstrap" -f -a "save" -d 'Save a running VM as a named bootstrap (or a new version of that name)'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from bootstrap" -f -a "default" -d 'Choose the default bootstrap for new VMs in an environment'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from bootstrap" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from setup" -s y -l yes -d 'Skip the prompts: keep any existing preferences, and otherwise pick the first detected agent with skills sync off. Also engaged automatically when stdout is not a terminal'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from setup" -l show -d 'Print the current preferences and exit'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from setup" -l reset -d 'Clear saved preferences and any cached Claude auth token, then exit without prompting. The same as choosing "Reset to default" from the interactive prompts, for a script or a machine with no terminal'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from setup" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from setup" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from desktop" -l agent -d 'Agent to point the app at, by name or id (defaults to this environment\'s, creating one if there is none)' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from desktop" -l dir -d 'Directory sessions open in on the agent' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from desktop" -l alias -d 'Host alias to write (Codex: railway-<name>; other apps: railway-agent-<name>)' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from desktop" -l ssh-config -d 'SSH config file to write' -r -F
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from desktop" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from desktop" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from desktop" -l claude -d 'Configure Claude Code Desktop'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from desktop" -l codex -d 'Alias for `railway code --codex desktop-only` when selected alone'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from desktop" -l opencode -d 'Start OpenCode on the agent and configure its Desktop app connection'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from desktop" -l new -d 'Always create a fresh agent instead of reusing this environment\'s'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from desktop" -l dry-run -d 'Print the changes without writing anything'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from desktop" -l remove -d 'Remove what this command wrote, for the same agent'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from desktop" -l no-verify -d 'Skip SSH probes (backend endpoint authentication is always checked)'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from desktop" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from desktop" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from manage" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from manage" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from list" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from list" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from list" -l all -d 'Include agents belonging to other members of the environment. Requires --environment, since "everyone\'s agents" is only a question about a place'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from list" -l json -d 'Output as JSON'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from list" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from list" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from ls" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from ls" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from ls" -l all -d 'Include agents belonging to other members of the environment. Requires --environment, since "everyone\'s agents" is only a question about a place'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from ls" -l json -d 'Output as JSON'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from ls" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from ls" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from create" -l code-port -d 'Provision the public code endpoint on this port' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from create" -l from-checkpoint -d 'Restore this cloud-agent checkpoint into the new VM' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from create" -l bootstrap -d 'Start from this named bootstrap instead of your local environment default' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from create" -l variable -d 'Set a variable on the agent (repeatable, comma-separable). Values may reference other variables — `DB_URL=postgres.DATABASE_URL` or the full `${{postgres.DATABASE_URL}}` form — resolved server-side at create time' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from create" -l env-file -d 'Load variables from a .env file (repeatable). `--variable` flags override file entries with the same key' -r -F
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from create" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from create" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from create" -l code-endpoint -d 'Provision the public code endpoint (defaults to port 4096)'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from create" -l no-bootstrap -d 'Create a clean VM without your local environment default bootstrap'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from create" -l no-wait -d 'Return as soon as the agent is requested, without waiting for it to finish booting'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from create" -l json -d 'Output as JSON'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from create" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from create" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from new" -l code-port -d 'Provision the public code endpoint on this port' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from new" -l from-checkpoint -d 'Restore this cloud-agent checkpoint into the new VM' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from new" -l bootstrap -d 'Start from this named bootstrap instead of your local environment default' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from new" -l variable -d 'Set a variable on the agent (repeatable, comma-separable). Values may reference other variables — `DB_URL=postgres.DATABASE_URL` or the full `${{postgres.DATABASE_URL}}` form — resolved server-side at create time' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from new" -l env-file -d 'Load variables from a .env file (repeatable). `--variable` flags override file entries with the same key' -r -F
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from new" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from new" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from new" -l code-endpoint -d 'Provision the public code endpoint (defaults to port 4096)'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from new" -l no-bootstrap -d 'Create a clean VM without your local environment default bootstrap'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from new" -l no-wait -d 'Return as soon as the agent is requested, without waiting for it to finish booting'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from new" -l json -d 'Output as JSON'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from new" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from new" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from ssh" -l session -d 'Attach to a durable session, optionally by name, instead of opening a shell' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from ssh" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from ssh" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from ssh" -l resume -d 'Resume the most recent Claude conversation in a new terminal session'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from ssh" -l keep-awake -d 'Accepted for compatibility; agents now always stay running on disconnect. `railway ca sleep` stops the compute bill'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from ssh" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from ssh" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from connect" -l session -d 'Attach to a durable session, optionally by name, instead of opening a shell' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from connect" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from connect" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from connect" -l resume -d 'Resume the most recent Claude conversation in a new terminal session'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from connect" -l keep-awake -d 'Accepted for compatibility; agents now always stay running on disconnect. `railway ca sleep` stops the compute bill'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from connect" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from connect" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from wake" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from wake" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from wake" -l no-wait -d 'Return as soon as the wake is requested, without waiting for the agent to come up'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from wake" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from wake" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from sleep" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from sleep" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from sleep" -l all -d 'Sleep every running agent you own (narrowed by --environment when given)'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from sleep" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from sleep" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from delete" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from delete" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from delete" -s y -l yes -d 'Skip the confirmation prompt'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from delete" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from delete" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from rm" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from rm" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from rm" -s y -l yes -d 'Skip the confirmation prompt'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from rm" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from rm" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from herdr" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from herdr" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from herdr" -f -a "install" -d 'Register the herdr plugin: write its manifest and link it'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from herdr" -f -a "new" -d 'Create a cloud agent and add it to herdr as a machine'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from herdr" -f -a "agents" -d 'Pick an agent: connect, sleep, wake, delete'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from herdr" -f -a "sync" -d 'Reconcile herdr\'s saved machines with your cloud agents'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from herdr" -f -a "bootstrap" -d 'Prepare an agent\'s VM for herdr: integrations, config, workspace'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from herdr" -f -a "watch" -d 'Follow cloud agent state and keep herdr\'s machines in step'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from herdr" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from start" -l bootstrap -d 'Create from a named bootstrap instead of the local default' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from start" -l name -d 'Name for a newly created agent (defaults to a generated one)' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from start" -l variable -d 'Set variables on a new VM; repeat or separate with commas (supports service references)' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from start" -l code-port -d 'Enable a code endpoint on this port (requires --new)' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from start" -l env-file -d 'Load a .env file (repeatable; --variable overrides file values)' -r -F
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from start" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from start" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from start" -l dir -d 'Remote project directory for Codex/OpenCode server mode (default: /app)' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from start" -l agent -d 'Existing cloud agent for a local Codex/OpenCode client, by name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from start" -l codex -d 'Select Codex'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from start" -l opencode -d 'Select OpenCode'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from start" -l claude -d 'Select Claude Code'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from start" -l grok -d 'Select Grok CLI'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from start" -l railway -d 'Select Railway Agent (latest local TUI connected to the VM)'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from start" -l new -d 'Create a new VM'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from start" -l no-bootstrap -d 'Create without the local default bootstrap'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from start" -l keep-awake -d 'Accepted for compatibility; agents now always stay running on disconnect. `railway ca sleep` stops the compute bill'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from start" -l rm -d 'Delete this environment\'s agent and disk (prefer railway ca delete)'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from start" -l refresh-auth -d 'Replace cached Claude credentials with a new setup token'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from start" -l code-endpoint -d 'Enable a code endpoint on port 4096 (requires --new; automatic for local clients)'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from start" -l connection-json -d 'Return Codex/OpenCode credentials or Railway endpoint details as JSON'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from start" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from start" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from help" -f -a "bootstrap" -d 'Save and select reusable cloud-agent bootstraps'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from help" -f -a "setup" -d 'Configure how cloud agents are launched (default agent, skills)'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from help" -f -a "desktop" -d 'Connect a desktop coding app to a cloud agent'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from help" -f -a "manage" -d 'Open the TUI directly on the manage screen, skipping the first-run nudge'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from help" -f -a "list" -d 'List your cloud agents'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from help" -f -a "create" -d 'Create a cloud agent VM, without connecting to it'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from help" -f -a "ssh" -d 'Connect to an existing cloud agent over SSH'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from help" -f -a "wake" -d 'Wake a sleeping agent'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from help" -f -a "sleep" -d 'Put an agent to sleep, keeping its disk and stopping the compute bill'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from help" -f -a "delete" -d 'Delete an agent and everything on its disk'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from help" -f -a "herdr" -d 'Show cloud agents in herdr as machines (herdr 0.9+)'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from help" -f -a "start" -d 'Launch a coding agent on a cloud agent VM, without the TUI'
complete -c railway -n "__fish_railway_using_subcommand ca; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand code; and not __fish_seen_subcommand_from get-config help" -l bootstrap -d 'Create from a named bootstrap instead of the local default' -r
complete -c railway -n "__fish_railway_using_subcommand code; and not __fish_seen_subcommand_from get-config help" -l name -d 'Name for a newly created agent (defaults to a generated one)' -r
complete -c railway -n "__fish_railway_using_subcommand code; and not __fish_seen_subcommand_from get-config help" -l variable -d 'Set variables on a new VM; repeat or separate with commas (supports service references)' -r
complete -c railway -n "__fish_railway_using_subcommand code; and not __fish_seen_subcommand_from get-config help" -l code-port -d 'Enable a code endpoint on this port (requires --new)' -r
complete -c railway -n "__fish_railway_using_subcommand code; and not __fish_seen_subcommand_from get-config help" -l env-file -d 'Load a .env file (repeatable; --variable overrides file values)' -r -F
complete -c railway -n "__fish_railway_using_subcommand code; and not __fish_seen_subcommand_from get-config help" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand code; and not __fish_seen_subcommand_from get-config help" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand code; and not __fish_seen_subcommand_from get-config help" -l dir -d 'Remote project directory for Codex/OpenCode server mode (default: /app)' -r
complete -c railway -n "__fish_railway_using_subcommand code; and not __fish_seen_subcommand_from get-config help" -l agent -d 'Existing cloud agent for a local Codex/OpenCode client, by name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand code; and not __fish_seen_subcommand_from get-config help" -l codex -d 'Select Codex'
complete -c railway -n "__fish_railway_using_subcommand code; and not __fish_seen_subcommand_from get-config help" -l opencode -d 'Select OpenCode'
complete -c railway -n "__fish_railway_using_subcommand code; and not __fish_seen_subcommand_from get-config help" -l connection-json -d 'Return Codex/OpenCode credentials or Railway endpoint details as JSON'
complete -c railway -n "__fish_railway_using_subcommand code; and not __fish_seen_subcommand_from get-config help" -l claude -d 'Select Claude Code'
complete -c railway -n "__fish_railway_using_subcommand code; and not __fish_seen_subcommand_from get-config help" -l grok -d 'Select Grok CLI'
complete -c railway -n "__fish_railway_using_subcommand code; and not __fish_seen_subcommand_from get-config help" -l railway -d 'Select Railway Agent (latest local TUI connected to the VM)'
complete -c railway -n "__fish_railway_using_subcommand code; and not __fish_seen_subcommand_from get-config help" -l new -d 'Create a new VM'
complete -c railway -n "__fish_railway_using_subcommand code; and not __fish_seen_subcommand_from get-config help" -l no-bootstrap -d 'Create without the local default bootstrap'
complete -c railway -n "__fish_railway_using_subcommand code; and not __fish_seen_subcommand_from get-config help" -l keep-awake -d 'Accepted for compatibility; agents now always stay running on disconnect. `railway ca sleep` stops the compute bill'
complete -c railway -n "__fish_railway_using_subcommand code; and not __fish_seen_subcommand_from get-config help" -l rm -d 'Delete this environment\'s agent and disk (prefer railway ca delete)'
complete -c railway -n "__fish_railway_using_subcommand code; and not __fish_seen_subcommand_from get-config help" -l refresh-auth -d 'Replace cached Claude credentials with a new setup token'
complete -c railway -n "__fish_railway_using_subcommand code; and not __fish_seen_subcommand_from get-config help" -l code-endpoint -d 'Enable a code endpoint on port 4096 (requires --new; automatic for local clients)'
complete -c railway -n "__fish_railway_using_subcommand code; and not __fish_seen_subcommand_from get-config help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand code; and not __fish_seen_subcommand_from get-config help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand code; and not __fish_seen_subcommand_from get-config help" -a "get-config" -d 'Show locally saved connection details for the latest or a named agent'
complete -c railway -n "__fish_railway_using_subcommand code; and not __fish_seen_subcommand_from get-config help" -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand code; and __fish_seen_subcommand_from get-config" -l json -d 'Output the saved configuration as JSON, including connection credentials'
complete -c railway -n "__fish_railway_using_subcommand code; and __fish_seen_subcommand_from get-config" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand code; and __fish_seen_subcommand_from get-config" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand code; and __fish_seen_subcommand_from help" -f -a "get-config" -d 'Show locally saved connection details for the latest or a named agent'
complete -c railway -n "__fish_railway_using_subcommand code; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand completion" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand completion" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand config; and not __fish_seen_subcommand_from plan stage apply init pull migrate partials help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand config; and not __fish_seen_subcommand_from plan stage apply init pull migrate partials help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand config; and not __fish_seen_subcommand_from plan stage apply init pull migrate partials help" -f -a "plan" -d 'Preview the changes Railway would make from the authoring file without applying them'
complete -c railway -n "__fish_railway_using_subcommand config; and not __fish_seen_subcommand_from plan stage apply init pull migrate partials help" -f -a "stage" -d 'Staged Railway configuration changes are not available yet; use `railway config plan` or `railway config apply`'
complete -c railway -n "__fish_railway_using_subcommand config; and not __fish_seen_subcommand_from plan stage apply init pull migrate partials help" -f -a "apply" -d 'Apply the changes from the authoring file to the linked Railway project'
complete -c railway -n "__fish_railway_using_subcommand config; and not __fish_seen_subcommand_from plan stage apply init pull migrate partials help" -f -a "init" -d 'Create .railway/railway.ts (or .py / .go) for this repo or import from the linked project'
complete -c railway -n "__fish_railway_using_subcommand config; and not __fish_seen_subcommand_from plan stage apply init pull migrate partials help" -f -a "pull" -d 'Import the linked Railway project\'s current configuration into the authoring file'
complete -c railway -n "__fish_railway_using_subcommand config; and not __fish_seen_subcommand_from plan stage apply init pull migrate partials help" -f -a "migrate" -d 'Translate railway.json / railway.toml into an authoring file'
complete -c railway -n "__fish_railway_using_subcommand config; and not __fish_seen_subcommand_from plan stage apply init pull migrate partials help" -f -a "partials" -d 'List, release, or transfer named IaC partial ownership without changing resources'
complete -c railway -n "__fish_railway_using_subcommand config; and not __fish_seen_subcommand_from plan stage apply init pull migrate partials help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from plan" -l file -d 'Path to the Railway configuration file. Defaults to nearest .railway/railway.{ts,py,go}' -r -F
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from plan" -l environment -d 'Environment name or ID. Defaults to the linked environment' -r
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from plan" -l runner -d 'Optional TypeScript runner binary. When set, plan/apply use railway-iac-ts instead of the CLI engine' -r
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from plan" -l out -d 'Write a pinned plan artifact. Plan only' -r -F
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from plan" -l plan -d 'Apply this pinned plan without re-evaluating the authoring file. Apply only' -r -F
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from plan" -l source-tree -d 'Tree written into `--out`. Defaults to `git rev-parse HEAD:.railway`' -r
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from plan" -l json -d 'Output raw runner JSON'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from plan" -l yes -d 'Confirm prompts and proceed non-interactively'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from plan" -l confirm-destructive -d 'Allow destructive applies in non-interactive or agent sessions'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from plan" -l decrypt-variables -d 'Ask Railway to decrypt variables while planning, when authorized'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from plan" -l include-types -d 'Include generated graph TypeScript types in runner output'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from plan" -l verbose -d 'Show full change details'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from plan" -l detailed-exit-code -d 'Exit 2 when changes are pending, 0 when none (plan only). For CI gating'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from plan" -l show-values -d 'Print variable values in the plan instead of redacting them'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from plan" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from plan" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from stage" -l file -d 'Path to the Railway configuration file. Defaults to nearest .railway/railway.{ts,py,go}' -r -F
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from stage" -l environment -d 'Environment name or ID. Defaults to the linked environment' -r
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from stage" -l runner -d 'Optional TypeScript runner binary. When set, plan/apply use railway-iac-ts instead of the CLI engine' -r
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from stage" -l out -d 'Write a pinned plan artifact. Plan only' -r -F
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from stage" -l plan -d 'Apply this pinned plan without re-evaluating the authoring file. Apply only' -r -F
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from stage" -l source-tree -d 'Tree written into `--out`. Defaults to `git rev-parse HEAD:.railway`' -r
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from stage" -l json -d 'Output raw runner JSON'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from stage" -l yes -d 'Confirm prompts and proceed non-interactively'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from stage" -l confirm-destructive -d 'Allow destructive applies in non-interactive or agent sessions'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from stage" -l decrypt-variables -d 'Ask Railway to decrypt variables while planning, when authorized'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from stage" -l include-types -d 'Include generated graph TypeScript types in runner output'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from stage" -l verbose -d 'Show full change details'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from stage" -l detailed-exit-code -d 'Exit 2 when changes are pending, 0 when none (plan only). For CI gating'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from stage" -l show-values -d 'Print variable values in the plan instead of redacting them'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from stage" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from stage" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from apply" -l file -d 'Path to the Railway configuration file. Defaults to nearest .railway/railway.{ts,py,go}' -r -F
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from apply" -l environment -d 'Environment name or ID. Defaults to the linked environment' -r
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from apply" -l runner -d 'Optional TypeScript runner binary. When set, plan/apply use railway-iac-ts instead of the CLI engine' -r
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from apply" -l out -d 'Write a pinned plan artifact. Plan only' -r -F
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from apply" -l plan -d 'Apply this pinned plan without re-evaluating the authoring file. Apply only' -r -F
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from apply" -l source-tree -d 'Tree written into `--out`. Defaults to `git rev-parse HEAD:.railway`' -r
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from apply" -l json -d 'Output raw runner JSON'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from apply" -l yes -d 'Confirm prompts and proceed non-interactively'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from apply" -l confirm-destructive -d 'Allow destructive applies in non-interactive or agent sessions'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from apply" -l decrypt-variables -d 'Ask Railway to decrypt variables while planning, when authorized'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from apply" -l include-types -d 'Include generated graph TypeScript types in runner output'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from apply" -l verbose -d 'Show full change details'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from apply" -l detailed-exit-code -d 'Exit 2 when changes are pending, 0 when none (plan only). For CI gating'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from apply" -l show-values -d 'Print variable values in the plan instead of redacting them'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from apply" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from apply" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from init" -l variables -d 'Who owns service variables when importing: `managed` or `unmanaged`' -r -f -a "{managed\t'',unmanaged\t''}"
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from init" -l force -d 'Overwrite an existing authoring file'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from init" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from init" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from pull" -l environment -d 'Environment name or ID. Defaults to the linked environment' -r
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from pull" -l runner -d 'Optional TypeScript runner binary. When set, plan/apply use railway-iac-ts instead of the CLI engine' -r
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from pull" -l variables -d 'Who owns service variables: `managed` or `unmanaged`' -r -f -a "{managed\t'',unmanaged\t''}"
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from pull" -l force -d 'Overwrite an existing authoring file'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from pull" -l json -d 'Output raw imported graph JSON instead of writing files'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from pull" -l omit-preserved-variables -d 'Omit unknown imported variables instead of rendering them as preserve()'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from pull" -l include-variables -d 'Decrypt and inline non-sealed variable values into the authoring file'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from pull" -l agent -d 'Ask an agent to turn imported state into idiomatic authoring code'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from pull" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from pull" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from migrate" -l service -d 'Migrate only the service with this name in the linked environment' -r
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from migrate" -l lang -d 'Authoring language to emit: `ts` (default), `py`, or `go`' -r
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from migrate" -l variables -d 'Who owns service variables: `managed` or `unmanaged`' -r -f -a "{managed\t'',unmanaged\t''}"
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from migrate" -l apply -d 'Write `.railway/railway.ts` (default is dry-run). This only touches the filesystem. Services keep reading Config as Code until you run `railway config migrate cutover`'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from migrate" -l force -d 'Overwrite an existing `.railway/railway.ts`'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from migrate" -l show -d 'Print the full generated authoring file instead of a summary'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from migrate" -l delete-files -d 'Delete discovered `railway.json` / `railway.toml` from disk. Push the deletions only after cutover; the platform reads them until then'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from migrate" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from migrate" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from migrate" -f -a "cutover" -d 'Switch services off Config as Code so IaC can manage them. Saves a snapshot of the current config-file paths so the switch is reversible'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from migrate" -f -a "undo" -d 'Restore the Config as Code paths saved by the last cutover'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from migrate" -f -a "status" -d 'Show migration progress: which services still read Config as Code'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from migrate" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from partials" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from partials" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from partials" -f -a "list" -d 'List partials and their owned resource addresses in the linked environment'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from partials" -f -a "release" -d 'Release selected resources, or the entire partial when --resource is omitted'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from partials" -f -a "transfer" -d 'Transfer selected resources, or the entire source when --resource is omitted'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from partials" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from help" -f -a "plan" -d 'Preview the changes Railway would make from the authoring file without applying them'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from help" -f -a "stage" -d 'Staged Railway configuration changes are not available yet; use `railway config plan` or `railway config apply`'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from help" -f -a "apply" -d 'Apply the changes from the authoring file to the linked Railway project'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from help" -f -a "init" -d 'Create .railway/railway.ts (or .py / .go) for this repo or import from the linked project'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from help" -f -a "pull" -d 'Import the linked Railway project\'s current configuration into the authoring file'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from help" -f -a "migrate" -d 'Translate railway.json / railway.toml into an authoring file'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from help" -f -a "partials" -d 'List, release, or transfer named IaC partial ownership without changing resources'
complete -c railway -n "__fish_railway_using_subcommand config; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand connect" -s e -l environment -d 'Environment to pull variables from (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand connect" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand connect" -s P -l port -d 'Local port to bind for the SSH tunnel (defaults to an ephemeral port)' -r
complete -c railway -n "__fish_railway_using_subcommand connect" -l ssh -d 'Tunnel to the database over SSH instead of a public TCP proxy. Works without a public domain; auto-enabled when the service has no public proxy URL'
complete -c railway -n "__fish_railway_using_subcommand connect" -l no-ssh -d 'Force the public TCP proxy path and never fall back to SSH'
complete -c railway -n "__fish_railway_using_subcommand connect" -l tunnel-only -d 'Open the local tunnel without launching a database client. Prints connection details for external tools (TablePlus, DBeaver, pgAdmin, ...) and holds the tunnel open until Ctrl+C. Implies --ssh'
complete -c railway -n "__fish_railway_using_subcommand connect" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand connect" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand cron; and not __fish_seen_subcommand_from list ls runs run trigger help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand cron; and not __fish_seen_subcommand_from list ls runs run trigger help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand cron; and not __fish_seen_subcommand_from list ls runs run trigger help" -f -a "list" -d 'List recent runs of a cron service with status, start time and duration'
complete -c railway -n "__fish_railway_using_subcommand cron; and not __fish_seen_subcommand_from list ls runs run trigger help" -f -a "ls" -d 'List recent runs of a cron service with status, start time and duration'
complete -c railway -n "__fish_railway_using_subcommand cron; and not __fish_seen_subcommand_from list ls runs run trigger help" -f -a "runs" -d 'List recent runs of a cron service with status, start time and duration'
complete -c railway -n "__fish_railway_using_subcommand cron; and not __fish_seen_subcommand_from list ls runs run trigger help" -f -a "run" -d 'Trigger an off-schedule run of a cron service now'
complete -c railway -n "__fish_railway_using_subcommand cron; and not __fish_seen_subcommand_from list ls runs run trigger help" -f -a "trigger" -d 'Trigger an off-schedule run of a cron service now'
complete -c railway -n "__fish_railway_using_subcommand cron; and not __fish_seen_subcommand_from list ls runs run trigger help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand cron; and __fish_seen_subcommand_from list" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand cron; and __fish_seen_subcommand_from list" -s e -l environment -d 'Environment (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand cron; and __fish_seen_subcommand_from list" -s p -l project -d 'Project ID or name (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand cron; and __fish_seen_subcommand_from list" -l limit -d 'Maximum number of runs to show (default: 20, max: 1000)' -r
complete -c railway -n "__fish_railway_using_subcommand cron; and __fish_seen_subcommand_from list" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand cron; and __fish_seen_subcommand_from list" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand cron; and __fish_seen_subcommand_from list" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand cron; and __fish_seen_subcommand_from ls" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand cron; and __fish_seen_subcommand_from ls" -s e -l environment -d 'Environment (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand cron; and __fish_seen_subcommand_from ls" -s p -l project -d 'Project ID or name (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand cron; and __fish_seen_subcommand_from ls" -l limit -d 'Maximum number of runs to show (default: 20, max: 1000)' -r
complete -c railway -n "__fish_railway_using_subcommand cron; and __fish_seen_subcommand_from ls" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand cron; and __fish_seen_subcommand_from ls" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand cron; and __fish_seen_subcommand_from ls" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand cron; and __fish_seen_subcommand_from runs" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand cron; and __fish_seen_subcommand_from runs" -s e -l environment -d 'Environment (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand cron; and __fish_seen_subcommand_from runs" -s p -l project -d 'Project ID or name (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand cron; and __fish_seen_subcommand_from runs" -l limit -d 'Maximum number of runs to show (default: 20, max: 1000)' -r
complete -c railway -n "__fish_railway_using_subcommand cron; and __fish_seen_subcommand_from runs" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand cron; and __fish_seen_subcommand_from runs" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand cron; and __fish_seen_subcommand_from runs" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand cron; and __fish_seen_subcommand_from run" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand cron; and __fish_seen_subcommand_from run" -s e -l environment -d 'Environment (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand cron; and __fish_seen_subcommand_from run" -s p -l project -d 'Project ID or name (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand cron; and __fish_seen_subcommand_from run" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand cron; and __fish_seen_subcommand_from run" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand cron; and __fish_seen_subcommand_from run" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand cron; and __fish_seen_subcommand_from run" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand cron; and __fish_seen_subcommand_from trigger" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand cron; and __fish_seen_subcommand_from trigger" -s e -l environment -d 'Environment (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand cron; and __fish_seen_subcommand_from trigger" -s p -l project -d 'Project ID or name (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand cron; and __fish_seen_subcommand_from trigger" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand cron; and __fish_seen_subcommand_from trigger" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand cron; and __fish_seen_subcommand_from trigger" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand cron; and __fish_seen_subcommand_from trigger" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand cron; and __fish_seen_subcommand_from help" -f -a "list" -d 'List recent runs of a cron service with status, start time and duration'
complete -c railway -n "__fish_railway_using_subcommand cron; and __fish_seen_subcommand_from help" -f -a "run" -d 'Trigger an off-schedule run of a cron service now'
complete -c railway -n "__fish_railway_using_subcommand cron; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand deploy" -s t -l template -d 'The code of the template to deploy' -r
complete -c railway -n "__fish_railway_using_subcommand deploy" -s v -l variable -d 'The "{key}={value}" environment variable pair to set the template variables' -r
complete -c railway -n "__fish_railway_using_subcommand deploy" -s h -l help -d 'Print help (see more with \'--help\')'
complete -c railway -n "__fish_railway_using_subcommand deploy" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand dev; and not __fish_seen_subcommand_from up start down stop clean reset configure config help" -s v -l verbose -d 'Show verbose domain replacement info (for default \'up\' command)'
complete -c railway -n "__fish_railway_using_subcommand dev; and not __fish_seen_subcommand_from up start down stop clean reset configure config help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand dev; and not __fish_seen_subcommand_from up start down stop clean reset configure config help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand dev; and not __fish_seen_subcommand_from up start down stop clean reset configure config help" -f -a "up" -d 'Start services (default when no subcommand provided)'
complete -c railway -n "__fish_railway_using_subcommand dev; and not __fish_seen_subcommand_from up start down stop clean reset configure config help" -f -a "start" -d 'Start services (default when no subcommand provided)'
complete -c railway -n "__fish_railway_using_subcommand dev; and not __fish_seen_subcommand_from up start down stop clean reset configure config help" -f -a "down" -d 'Stop services'
complete -c railway -n "__fish_railway_using_subcommand dev; and not __fish_seen_subcommand_from up start down stop clean reset configure config help" -f -a "stop" -d 'Stop services'
complete -c railway -n "__fish_railway_using_subcommand dev; and not __fish_seen_subcommand_from up start down stop clean reset configure config help" -f -a "clean" -d 'Stop services and remove volumes/data'
complete -c railway -n "__fish_railway_using_subcommand dev; and not __fish_seen_subcommand_from up start down stop clean reset configure config help" -f -a "reset" -d 'Stop services and remove volumes/data'
complete -c railway -n "__fish_railway_using_subcommand dev; and not __fish_seen_subcommand_from up start down stop clean reset configure config help" -f -a "configure" -d 'Configure local code services'
complete -c railway -n "__fish_railway_using_subcommand dev; and not __fish_seen_subcommand_from up start down stop clean reset configure config help" -f -a "config" -d 'Configure local code services'
complete -c railway -n "__fish_railway_using_subcommand dev; and not __fish_seen_subcommand_from up start down stop clean reset configure config help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand dev; and __fish_seen_subcommand_from up" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand dev; and __fish_seen_subcommand_from up" -s o -l output -d 'Output path for docker-compose.yml (defaults to ~/.railway/develop/<project_id>/docker-compose.yml)' -r -F
complete -c railway -n "__fish_railway_using_subcommand dev; and __fish_seen_subcommand_from up" -l dry-run -d 'Only generate docker-compose.yml, don\'t run docker compose up'
complete -c railway -n "__fish_railway_using_subcommand dev; and __fish_seen_subcommand_from up" -l no-https -d 'Disable HTTPS and pretty URLs (use localhost instead)'
complete -c railway -n "__fish_railway_using_subcommand dev; and __fish_seen_subcommand_from up" -s v -l verbose -d 'Show verbose domain replacement info'
complete -c railway -n "__fish_railway_using_subcommand dev; and __fish_seen_subcommand_from up" -l no-tui -d 'Disable TUI, stream logs to stdout instead'
complete -c railway -n "__fish_railway_using_subcommand dev; and __fish_seen_subcommand_from up" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand dev; and __fish_seen_subcommand_from up" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand dev; and __fish_seen_subcommand_from start" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand dev; and __fish_seen_subcommand_from start" -s o -l output -d 'Output path for docker-compose.yml (defaults to ~/.railway/develop/<project_id>/docker-compose.yml)' -r -F
complete -c railway -n "__fish_railway_using_subcommand dev; and __fish_seen_subcommand_from start" -l dry-run -d 'Only generate docker-compose.yml, don\'t run docker compose up'
complete -c railway -n "__fish_railway_using_subcommand dev; and __fish_seen_subcommand_from start" -l no-https -d 'Disable HTTPS and pretty URLs (use localhost instead)'
complete -c railway -n "__fish_railway_using_subcommand dev; and __fish_seen_subcommand_from start" -s v -l verbose -d 'Show verbose domain replacement info'
complete -c railway -n "__fish_railway_using_subcommand dev; and __fish_seen_subcommand_from start" -l no-tui -d 'Disable TUI, stream logs to stdout instead'
complete -c railway -n "__fish_railway_using_subcommand dev; and __fish_seen_subcommand_from start" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand dev; and __fish_seen_subcommand_from start" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand dev; and __fish_seen_subcommand_from down" -s o -l output -d 'Output path for docker-compose.yml (defaults to ~/.railway/develop/<project_id>/docker-compose.yml)' -r -F
complete -c railway -n "__fish_railway_using_subcommand dev; and __fish_seen_subcommand_from down" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand dev; and __fish_seen_subcommand_from down" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand dev; and __fish_seen_subcommand_from stop" -s o -l output -d 'Output path for docker-compose.yml (defaults to ~/.railway/develop/<project_id>/docker-compose.yml)' -r -F
complete -c railway -n "__fish_railway_using_subcommand dev; and __fish_seen_subcommand_from stop" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand dev; and __fish_seen_subcommand_from stop" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand dev; and __fish_seen_subcommand_from clean" -s o -l output -d 'Output path for docker-compose.yml (defaults to ~/.railway/develop/<project_id>/docker-compose.yml)' -r -F
complete -c railway -n "__fish_railway_using_subcommand dev; and __fish_seen_subcommand_from clean" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand dev; and __fish_seen_subcommand_from clean" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand dev; and __fish_seen_subcommand_from reset" -s o -l output -d 'Output path for docker-compose.yml (defaults to ~/.railway/develop/<project_id>/docker-compose.yml)' -r -F
complete -c railway -n "__fish_railway_using_subcommand dev; and __fish_seen_subcommand_from reset" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand dev; and __fish_seen_subcommand_from reset" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand dev; and __fish_seen_subcommand_from configure" -l service -d 'Specific service to configure (by name)' -r
complete -c railway -n "__fish_railway_using_subcommand dev; and __fish_seen_subcommand_from configure" -l remove -d 'Remove configuration for a service (optionally specify service name)' -r
complete -c railway -n "__fish_railway_using_subcommand dev; and __fish_seen_subcommand_from configure" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand dev; and __fish_seen_subcommand_from configure" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand dev; and __fish_seen_subcommand_from config" -l service -d 'Specific service to configure (by name)' -r
complete -c railway -n "__fish_railway_using_subcommand dev; and __fish_seen_subcommand_from config" -l remove -d 'Remove configuration for a service (optionally specify service name)' -r
complete -c railway -n "__fish_railway_using_subcommand dev; and __fish_seen_subcommand_from config" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand dev; and __fish_seen_subcommand_from config" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand dev; and __fish_seen_subcommand_from help" -f -a "up" -d 'Start services (default when no subcommand provided)'
complete -c railway -n "__fish_railway_using_subcommand dev; and __fish_seen_subcommand_from help" -f -a "down" -d 'Stop services'
complete -c railway -n "__fish_railway_using_subcommand dev; and __fish_seen_subcommand_from help" -f -a "clean" -d 'Stop services and remove volumes/data'
complete -c railway -n "__fish_railway_using_subcommand dev; and __fish_seen_subcommand_from help" -f -a "configure" -d 'Configure local code services'
complete -c railway -n "__fish_railway_using_subcommand dev; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand develop; and not __fish_seen_subcommand_from up start down stop clean reset configure config help" -s v -l verbose -d 'Show verbose domain replacement info (for default \'up\' command)'
complete -c railway -n "__fish_railway_using_subcommand develop; and not __fish_seen_subcommand_from up start down stop clean reset configure config help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand develop; and not __fish_seen_subcommand_from up start down stop clean reset configure config help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand develop; and not __fish_seen_subcommand_from up start down stop clean reset configure config help" -f -a "up" -d 'Start services (default when no subcommand provided)'
complete -c railway -n "__fish_railway_using_subcommand develop; and not __fish_seen_subcommand_from up start down stop clean reset configure config help" -f -a "start" -d 'Start services (default when no subcommand provided)'
complete -c railway -n "__fish_railway_using_subcommand develop; and not __fish_seen_subcommand_from up start down stop clean reset configure config help" -f -a "down" -d 'Stop services'
complete -c railway -n "__fish_railway_using_subcommand develop; and not __fish_seen_subcommand_from up start down stop clean reset configure config help" -f -a "stop" -d 'Stop services'
complete -c railway -n "__fish_railway_using_subcommand develop; and not __fish_seen_subcommand_from up start down stop clean reset configure config help" -f -a "clean" -d 'Stop services and remove volumes/data'
complete -c railway -n "__fish_railway_using_subcommand develop; and not __fish_seen_subcommand_from up start down stop clean reset configure config help" -f -a "reset" -d 'Stop services and remove volumes/data'
complete -c railway -n "__fish_railway_using_subcommand develop; and not __fish_seen_subcommand_from up start down stop clean reset configure config help" -f -a "configure" -d 'Configure local code services'
complete -c railway -n "__fish_railway_using_subcommand develop; and not __fish_seen_subcommand_from up start down stop clean reset configure config help" -f -a "config" -d 'Configure local code services'
complete -c railway -n "__fish_railway_using_subcommand develop; and not __fish_seen_subcommand_from up start down stop clean reset configure config help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand develop; and __fish_seen_subcommand_from up" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand develop; and __fish_seen_subcommand_from up" -s o -l output -d 'Output path for docker-compose.yml (defaults to ~/.railway/develop/<project_id>/docker-compose.yml)' -r -F
complete -c railway -n "__fish_railway_using_subcommand develop; and __fish_seen_subcommand_from up" -l dry-run -d 'Only generate docker-compose.yml, don\'t run docker compose up'
complete -c railway -n "__fish_railway_using_subcommand develop; and __fish_seen_subcommand_from up" -l no-https -d 'Disable HTTPS and pretty URLs (use localhost instead)'
complete -c railway -n "__fish_railway_using_subcommand develop; and __fish_seen_subcommand_from up" -s v -l verbose -d 'Show verbose domain replacement info'
complete -c railway -n "__fish_railway_using_subcommand develop; and __fish_seen_subcommand_from up" -l no-tui -d 'Disable TUI, stream logs to stdout instead'
complete -c railway -n "__fish_railway_using_subcommand develop; and __fish_seen_subcommand_from up" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand develop; and __fish_seen_subcommand_from up" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand develop; and __fish_seen_subcommand_from start" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand develop; and __fish_seen_subcommand_from start" -s o -l output -d 'Output path for docker-compose.yml (defaults to ~/.railway/develop/<project_id>/docker-compose.yml)' -r -F
complete -c railway -n "__fish_railway_using_subcommand develop; and __fish_seen_subcommand_from start" -l dry-run -d 'Only generate docker-compose.yml, don\'t run docker compose up'
complete -c railway -n "__fish_railway_using_subcommand develop; and __fish_seen_subcommand_from start" -l no-https -d 'Disable HTTPS and pretty URLs (use localhost instead)'
complete -c railway -n "__fish_railway_using_subcommand develop; and __fish_seen_subcommand_from start" -s v -l verbose -d 'Show verbose domain replacement info'
complete -c railway -n "__fish_railway_using_subcommand develop; and __fish_seen_subcommand_from start" -l no-tui -d 'Disable TUI, stream logs to stdout instead'
complete -c railway -n "__fish_railway_using_subcommand develop; and __fish_seen_subcommand_from start" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand develop; and __fish_seen_subcommand_from start" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand develop; and __fish_seen_subcommand_from down" -s o -l output -d 'Output path for docker-compose.yml (defaults to ~/.railway/develop/<project_id>/docker-compose.yml)' -r -F
complete -c railway -n "__fish_railway_using_subcommand develop; and __fish_seen_subcommand_from down" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand develop; and __fish_seen_subcommand_from down" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand develop; and __fish_seen_subcommand_from stop" -s o -l output -d 'Output path for docker-compose.yml (defaults to ~/.railway/develop/<project_id>/docker-compose.yml)' -r -F
complete -c railway -n "__fish_railway_using_subcommand develop; and __fish_seen_subcommand_from stop" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand develop; and __fish_seen_subcommand_from stop" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand develop; and __fish_seen_subcommand_from clean" -s o -l output -d 'Output path for docker-compose.yml (defaults to ~/.railway/develop/<project_id>/docker-compose.yml)' -r -F
complete -c railway -n "__fish_railway_using_subcommand develop; and __fish_seen_subcommand_from clean" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand develop; and __fish_seen_subcommand_from clean" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand develop; and __fish_seen_subcommand_from reset" -s o -l output -d 'Output path for docker-compose.yml (defaults to ~/.railway/develop/<project_id>/docker-compose.yml)' -r -F
complete -c railway -n "__fish_railway_using_subcommand develop; and __fish_seen_subcommand_from reset" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand develop; and __fish_seen_subcommand_from reset" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand develop; and __fish_seen_subcommand_from configure" -l service -d 'Specific service to configure (by name)' -r
complete -c railway -n "__fish_railway_using_subcommand develop; and __fish_seen_subcommand_from configure" -l remove -d 'Remove configuration for a service (optionally specify service name)' -r
complete -c railway -n "__fish_railway_using_subcommand develop; and __fish_seen_subcommand_from configure" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand develop; and __fish_seen_subcommand_from configure" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand develop; and __fish_seen_subcommand_from config" -l service -d 'Specific service to configure (by name)' -r
complete -c railway -n "__fish_railway_using_subcommand develop; and __fish_seen_subcommand_from config" -l remove -d 'Remove configuration for a service (optionally specify service name)' -r
complete -c railway -n "__fish_railway_using_subcommand develop; and __fish_seen_subcommand_from config" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand develop; and __fish_seen_subcommand_from config" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand develop; and __fish_seen_subcommand_from help" -f -a "up" -d 'Start services (default when no subcommand provided)'
complete -c railway -n "__fish_railway_using_subcommand develop; and __fish_seen_subcommand_from help" -f -a "down" -d 'Stop services'
complete -c railway -n "__fish_railway_using_subcommand develop; and __fish_seen_subcommand_from help" -f -a "clean" -d 'Stop services and remove volumes/data'
complete -c railway -n "__fish_railway_using_subcommand develop; and __fish_seen_subcommand_from help" -f -a "configure" -d 'Configure local code services'
complete -c railway -n "__fish_railway_using_subcommand develop; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand domain; and not __fish_seen_subcommand_from list ls status delete remove rm update edit certificate help" -s p -l port -d 'The port to connect to the domain when creating a domain' -r
complete -c railway -n "__fish_railway_using_subcommand domain; and not __fish_seen_subcommand_from list ls status delete remove rm update edit certificate help" -s s -l service -d 'The name of the service to manage domains for' -r
complete -c railway -n "__fish_railway_using_subcommand domain; and not __fish_seen_subcommand_from list ls status delete remove rm update edit certificate help" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand domain; and not __fish_seen_subcommand_from list ls status delete remove rm update edit certificate help" -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand domain; and not __fish_seen_subcommand_from list ls status delete remove rm update edit certificate help" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand domain; and not __fish_seen_subcommand_from list ls status delete remove rm update edit certificate help" -s h -l help -d 'Print help (see more with \'--help\')'
complete -c railway -n "__fish_railway_using_subcommand domain; and not __fish_seen_subcommand_from list ls status delete remove rm update edit certificate help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand domain; and not __fish_seen_subcommand_from list ls status delete remove rm update edit certificate help" -a "list" -d 'List domains for a service'
complete -c railway -n "__fish_railway_using_subcommand domain; and not __fish_seen_subcommand_from list ls status delete remove rm update edit certificate help" -a "ls" -d 'List domains for a service'
complete -c railway -n "__fish_railway_using_subcommand domain; and not __fish_seen_subcommand_from list ls status delete remove rm update edit certificate help" -a "status" -d 'Show status and DNS details for a domain'
complete -c railway -n "__fish_railway_using_subcommand domain; and not __fish_seen_subcommand_from list ls status delete remove rm update edit certificate help" -a "delete" -d 'Delete a custom or service domain'
complete -c railway -n "__fish_railway_using_subcommand domain; and not __fish_seen_subcommand_from list ls status delete remove rm update edit certificate help" -a "remove" -d 'Delete a custom or service domain'
complete -c railway -n "__fish_railway_using_subcommand domain; and not __fish_seen_subcommand_from list ls status delete remove rm update edit certificate help" -a "rm" -d 'Delete a custom or service domain'
complete -c railway -n "__fish_railway_using_subcommand domain; and not __fish_seen_subcommand_from list ls status delete remove rm update edit certificate help" -a "update" -d 'Update a domain'
complete -c railway -n "__fish_railway_using_subcommand domain; and not __fish_seen_subcommand_from list ls status delete remove rm update edit certificate help" -a "edit" -d 'Update a domain'
complete -c railway -n "__fish_railway_using_subcommand domain; and not __fish_seen_subcommand_from list ls status delete remove rm update edit certificate help" -a "certificate" -d 'Manage custom domain certificates'
complete -c railway -n "__fish_railway_using_subcommand domain; and not __fish_seen_subcommand_from list ls status delete remove rm update edit certificate help" -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from list" -s s -l service -d 'The name of the service to manage domains for' -r
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from list" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from list" -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from list" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from list" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from list" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from ls" -s s -l service -d 'The name of the service to manage domains for' -r
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from ls" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from ls" -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from ls" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from ls" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from ls" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from status" -s s -l service -d 'The name of the service to manage domains for' -r
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from status" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from status" -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from status" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from status" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from status" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from delete" -s s -l service -d 'The name of the service to manage domains for' -r
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from delete" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from delete" -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from delete" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from delete" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from delete" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from delete" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from remove" -s s -l service -d 'The name of the service to manage domains for' -r
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from remove" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from remove" -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from remove" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from remove" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from remove" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from remove" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from rm" -s s -l service -d 'The name of the service to manage domains for' -r
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from rm" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from rm" -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from rm" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from rm" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from rm" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from rm" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from update" -l port -d 'The target port to route HTTP traffic to' -r
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from update" -l domain -d 'Rename a Railway-provided service domain. Accepts a full service domain or host label' -r
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from update" -s s -l service -d 'The name of the service to manage domains for' -r
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from update" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from update" -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from update" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from update" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from update" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from edit" -l port -d 'The target port to route HTTP traffic to' -r
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from edit" -l domain -d 'Rename a Railway-provided service domain. Accepts a full service domain or host label' -r
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from edit" -s s -l service -d 'The name of the service to manage domains for' -r
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from edit" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from edit" -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from edit" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from edit" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from edit" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from certificate" -s s -l service -d 'The name of the service to manage domains for' -r
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from certificate" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from certificate" -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from certificate" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from certificate" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from certificate" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from certificate" -f -a "retry" -d 'Retry certificate issuance for a custom domain'
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from certificate" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from help" -f -a "list" -d 'List domains for a service'
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from help" -f -a "status" -d 'Show status and DNS details for a domain'
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from help" -f -a "delete" -d 'Delete a custom or service domain'
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from help" -f -a "update" -d 'Update a domain'
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from help" -f -a "certificate" -d 'Manage custom domain certificates'
complete -c railway -n "__fish_railway_using_subcommand domain; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand docs" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand docs" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand down" -s s -l service -d 'Service to remove the deployment from (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand down" -s e -l environment -d 'Environment to remove the deployment from (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand down" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand down" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand down" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand down" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand environment; and not __fish_seen_subcommand_from link new create add delete rm remove edit update config show info list ls help" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand environment; and not __fish_seen_subcommand_from link new create add delete rm remove edit update config show info list ls help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand environment; and not __fish_seen_subcommand_from link new create add delete rm remove edit update config show info list ls help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand environment; and not __fish_seen_subcommand_from link new create add delete rm remove edit update config show info list ls help" -a "link" -d 'Link an environment to the current project'
complete -c railway -n "__fish_railway_using_subcommand environment; and not __fish_seen_subcommand_from link new create add delete rm remove edit update config show info list ls help" -a "new" -d 'Create a new environment'
complete -c railway -n "__fish_railway_using_subcommand environment; and not __fish_seen_subcommand_from link new create add delete rm remove edit update config show info list ls help" -a "create" -d 'Create a new environment'
complete -c railway -n "__fish_railway_using_subcommand environment; and not __fish_seen_subcommand_from link new create add delete rm remove edit update config show info list ls help" -a "add" -d 'Create a new environment'
complete -c railway -n "__fish_railway_using_subcommand environment; and not __fish_seen_subcommand_from link new create add delete rm remove edit update config show info list ls help" -a "delete" -d 'Delete an environment'
complete -c railway -n "__fish_railway_using_subcommand environment; and not __fish_seen_subcommand_from link new create add delete rm remove edit update config show info list ls help" -a "rm" -d 'Delete an environment'
complete -c railway -n "__fish_railway_using_subcommand environment; and not __fish_seen_subcommand_from link new create add delete rm remove edit update config show info list ls help" -a "remove" -d 'Delete an environment'
complete -c railway -n "__fish_railway_using_subcommand environment; and not __fish_seen_subcommand_from link new create add delete rm remove edit update config show info list ls help" -a "edit" -d 'Edit an environment\'s configuration'
complete -c railway -n "__fish_railway_using_subcommand environment; and not __fish_seen_subcommand_from link new create add delete rm remove edit update config show info list ls help" -a "update" -d 'Edit an environment\'s configuration'
complete -c railway -n "__fish_railway_using_subcommand environment; and not __fish_seen_subcommand_from link new create add delete rm remove edit update config show info list ls help" -a "config" -d 'Show environment configuration'
complete -c railway -n "__fish_railway_using_subcommand environment; and not __fish_seen_subcommand_from link new create add delete rm remove edit update config show info list ls help" -a "show" -d 'Show environment configuration'
complete -c railway -n "__fish_railway_using_subcommand environment; and not __fish_seen_subcommand_from link new create add delete rm remove edit update config show info list ls help" -a "info" -d 'Show environment configuration'
complete -c railway -n "__fish_railway_using_subcommand environment; and not __fish_seen_subcommand_from link new create add delete rm remove edit update config show info list ls help" -a "list" -d 'List all environments in the project'
complete -c railway -n "__fish_railway_using_subcommand environment; and not __fish_seen_subcommand_from link new create add delete rm remove edit update config show info list ls help" -a "ls" -d 'List all environments in the project'
complete -c railway -n "__fish_railway_using_subcommand environment; and not __fish_seen_subcommand_from link new create add delete rm remove edit update config show info list ls help" -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from link" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from link" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from link" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from new" -s d -s c -l duplicate -l copy -d 'The name/ID of the environment to duplicate' -r
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from new" -s s -l service-config -d 'Configure a service using dot-path notation' -r
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from new" -s v -l service-variable -d 'DEPRECATED: Use --service-config' -r
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from new" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from new" -s h -l help -d 'Print help (see more with \'--help\')'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from new" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from create" -s d -s c -l duplicate -l copy -d 'The name/ID of the environment to duplicate' -r
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from create" -s s -l service-config -d 'Configure a service using dot-path notation' -r
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from create" -s v -l service-variable -d 'DEPRECATED: Use --service-config' -r
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from create" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from create" -s h -l help -d 'Print help (see more with \'--help\')'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from create" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from add" -s d -s c -l duplicate -l copy -d 'The name/ID of the environment to duplicate' -r
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from add" -s s -l service-config -d 'Configure a service using dot-path notation' -r
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from add" -s v -l service-variable -d 'DEPRECATED: Use --service-config' -r
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from add" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from add" -s h -l help -d 'Print help (see more with \'--help\')'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from add" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from delete" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from delete" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from delete" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from delete" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from delete" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from rm" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from rm" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from rm" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from rm" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from rm" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from remove" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from remove" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from remove" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from remove" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from remove" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from edit" -s p -l project -d 'Project ID/name to edit (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from edit" -s e -l environment -d 'The environment to edit (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from edit" -s s -l service-config -d 'Configure a service using dot-path notation' -r
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from edit" -s v -l service-variable -d 'DEPRECATED: Use --service-config' -r
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from edit" -s m -l message -d 'Commit message for the changes' -r
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from edit" -l stage -d 'Stage changes without committing'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from edit" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from edit" -s h -l help -d 'Print help (see more with \'--help\')'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from edit" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from update" -s p -l project -d 'Project ID/name to edit (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from update" -s e -l environment -d 'The environment to edit (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from update" -s s -l service-config -d 'Configure a service using dot-path notation' -r
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from update" -s v -l service-variable -d 'DEPRECATED: Use --service-config' -r
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from update" -s m -l message -d 'Commit message for the changes' -r
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from update" -l stage -d 'Stage changes without committing'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from update" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from update" -s h -l help -d 'Print help (see more with \'--help\')'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from update" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from config" -s e -l environment -d 'Environment to show config for (defaults to linked)' -r
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from config" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from config" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from config" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from show" -s e -l environment -d 'Environment to show config for (defaults to linked)' -r
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from show" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from show" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from show" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from info" -s e -l environment -d 'Environment to show config for (defaults to linked)' -r
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from info" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from info" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from info" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from list" -l ephemeral -d 'Show only ephemeral (PR) environments'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from list" -l no-ephemeral -d 'Hide ephemeral (PR) environments'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from list" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from list" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from list" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from ls" -l ephemeral -d 'Show only ephemeral (PR) environments'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from ls" -l no-ephemeral -d 'Hide ephemeral (PR) environments'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from ls" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from ls" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from ls" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from help" -f -a "link" -d 'Link an environment to the current project'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from help" -f -a "new" -d 'Create a new environment'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from help" -f -a "delete" -d 'Delete an environment'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from help" -f -a "edit" -d 'Edit an environment\'s configuration'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from help" -f -a "config" -d 'Show environment configuration'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from help" -f -a "list" -d 'List all environments in the project'
complete -c railway -n "__fish_railway_using_subcommand environment; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand env; and not __fish_seen_subcommand_from link new create add delete rm remove edit update config show info list ls help" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand env; and not __fish_seen_subcommand_from link new create add delete rm remove edit update config show info list ls help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand env; and not __fish_seen_subcommand_from link new create add delete rm remove edit update config show info list ls help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand env; and not __fish_seen_subcommand_from link new create add delete rm remove edit update config show info list ls help" -a "link" -d 'Link an environment to the current project'
complete -c railway -n "__fish_railway_using_subcommand env; and not __fish_seen_subcommand_from link new create add delete rm remove edit update config show info list ls help" -a "new" -d 'Create a new environment'
complete -c railway -n "__fish_railway_using_subcommand env; and not __fish_seen_subcommand_from link new create add delete rm remove edit update config show info list ls help" -a "create" -d 'Create a new environment'
complete -c railway -n "__fish_railway_using_subcommand env; and not __fish_seen_subcommand_from link new create add delete rm remove edit update config show info list ls help" -a "add" -d 'Create a new environment'
complete -c railway -n "__fish_railway_using_subcommand env; and not __fish_seen_subcommand_from link new create add delete rm remove edit update config show info list ls help" -a "delete" -d 'Delete an environment'
complete -c railway -n "__fish_railway_using_subcommand env; and not __fish_seen_subcommand_from link new create add delete rm remove edit update config show info list ls help" -a "rm" -d 'Delete an environment'
complete -c railway -n "__fish_railway_using_subcommand env; and not __fish_seen_subcommand_from link new create add delete rm remove edit update config show info list ls help" -a "remove" -d 'Delete an environment'
complete -c railway -n "__fish_railway_using_subcommand env; and not __fish_seen_subcommand_from link new create add delete rm remove edit update config show info list ls help" -a "edit" -d 'Edit an environment\'s configuration'
complete -c railway -n "__fish_railway_using_subcommand env; and not __fish_seen_subcommand_from link new create add delete rm remove edit update config show info list ls help" -a "update" -d 'Edit an environment\'s configuration'
complete -c railway -n "__fish_railway_using_subcommand env; and not __fish_seen_subcommand_from link new create add delete rm remove edit update config show info list ls help" -a "config" -d 'Show environment configuration'
complete -c railway -n "__fish_railway_using_subcommand env; and not __fish_seen_subcommand_from link new create add delete rm remove edit update config show info list ls help" -a "show" -d 'Show environment configuration'
complete -c railway -n "__fish_railway_using_subcommand env; and not __fish_seen_subcommand_from link new create add delete rm remove edit update config show info list ls help" -a "info" -d 'Show environment configuration'
complete -c railway -n "__fish_railway_using_subcommand env; and not __fish_seen_subcommand_from link new create add delete rm remove edit update config show info list ls help" -a "list" -d 'List all environments in the project'
complete -c railway -n "__fish_railway_using_subcommand env; and not __fish_seen_subcommand_from link new create add delete rm remove edit update config show info list ls help" -a "ls" -d 'List all environments in the project'
complete -c railway -n "__fish_railway_using_subcommand env; and not __fish_seen_subcommand_from link new create add delete rm remove edit update config show info list ls help" -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from link" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from link" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from link" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from new" -s d -s c -l duplicate -l copy -d 'The name/ID of the environment to duplicate' -r
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from new" -s s -l service-config -d 'Configure a service using dot-path notation' -r
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from new" -s v -l service-variable -d 'DEPRECATED: Use --service-config' -r
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from new" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from new" -s h -l help -d 'Print help (see more with \'--help\')'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from new" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from create" -s d -s c -l duplicate -l copy -d 'The name/ID of the environment to duplicate' -r
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from create" -s s -l service-config -d 'Configure a service using dot-path notation' -r
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from create" -s v -l service-variable -d 'DEPRECATED: Use --service-config' -r
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from create" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from create" -s h -l help -d 'Print help (see more with \'--help\')'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from create" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from add" -s d -s c -l duplicate -l copy -d 'The name/ID of the environment to duplicate' -r
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from add" -s s -l service-config -d 'Configure a service using dot-path notation' -r
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from add" -s v -l service-variable -d 'DEPRECATED: Use --service-config' -r
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from add" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from add" -s h -l help -d 'Print help (see more with \'--help\')'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from add" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from delete" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from delete" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from delete" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from delete" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from delete" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from rm" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from rm" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from rm" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from rm" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from rm" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from remove" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from remove" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from remove" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from remove" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from remove" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from edit" -s p -l project -d 'Project ID/name to edit (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from edit" -s e -l environment -d 'The environment to edit (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from edit" -s s -l service-config -d 'Configure a service using dot-path notation' -r
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from edit" -s v -l service-variable -d 'DEPRECATED: Use --service-config' -r
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from edit" -s m -l message -d 'Commit message for the changes' -r
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from edit" -l stage -d 'Stage changes without committing'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from edit" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from edit" -s h -l help -d 'Print help (see more with \'--help\')'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from edit" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from update" -s p -l project -d 'Project ID/name to edit (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from update" -s e -l environment -d 'The environment to edit (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from update" -s s -l service-config -d 'Configure a service using dot-path notation' -r
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from update" -s v -l service-variable -d 'DEPRECATED: Use --service-config' -r
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from update" -s m -l message -d 'Commit message for the changes' -r
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from update" -l stage -d 'Stage changes without committing'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from update" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from update" -s h -l help -d 'Print help (see more with \'--help\')'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from update" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from config" -s e -l environment -d 'Environment to show config for (defaults to linked)' -r
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from config" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from config" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from config" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from show" -s e -l environment -d 'Environment to show config for (defaults to linked)' -r
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from show" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from show" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from show" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from info" -s e -l environment -d 'Environment to show config for (defaults to linked)' -r
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from info" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from info" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from info" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from list" -l ephemeral -d 'Show only ephemeral (PR) environments'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from list" -l no-ephemeral -d 'Hide ephemeral (PR) environments'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from list" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from list" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from list" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from ls" -l ephemeral -d 'Show only ephemeral (PR) environments'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from ls" -l no-ephemeral -d 'Hide ephemeral (PR) environments'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from ls" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from ls" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from ls" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from help" -f -a "link" -d 'Link an environment to the current project'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from help" -f -a "new" -d 'Create a new environment'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from help" -f -a "delete" -d 'Delete an environment'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from help" -f -a "edit" -d 'Edit an environment\'s configuration'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from help" -f -a "config" -d 'Show environment configuration'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from help" -f -a "list" -d 'List all environments in the project'
complete -c railway -n "__fish_railway_using_subcommand env; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand flag; and not __fish_seen_subcommand_from list ls set delete rm remove unset help" -l scope -d 'Project containing the flags, as project:<id> (defaults to the project token or linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand flag; and not __fish_seen_subcommand_from list ls set delete rm remove unset help" -l owner -d 'Deprecated. Use --scope' -r
complete -c railway -n "__fish_railway_using_subcommand flag; and not __fish_seen_subcommand_from list ls set delete rm remove unset help" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand flag; and not __fish_seen_subcommand_from list ls set delete rm remove unset help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand flag; and not __fish_seen_subcommand_from list ls set delete rm remove unset help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand flag; and not __fish_seen_subcommand_from list ls set delete rm remove unset help" -f -a "list" -d 'List feature flags for the current project'
complete -c railway -n "__fish_railway_using_subcommand flag; and not __fish_seen_subcommand_from list ls set delete rm remove unset help" -f -a "ls" -d 'List feature flags for the current project'
complete -c railway -n "__fish_railway_using_subcommand flag; and not __fish_seen_subcommand_from list ls set delete rm remove unset help" -f -a "set" -d 'Set a flag\'s default value, or set a targeting rule with --when'
complete -c railway -n "__fish_railway_using_subcommand flag; and not __fish_seen_subcommand_from list ls set delete rm remove unset help" -f -a "delete" -d 'Delete a feature flag'
complete -c railway -n "__fish_railway_using_subcommand flag; and not __fish_seen_subcommand_from list ls set delete rm remove unset help" -f -a "rm" -d 'Delete a feature flag'
complete -c railway -n "__fish_railway_using_subcommand flag; and not __fish_seen_subcommand_from list ls set delete rm remove unset help" -f -a "remove" -d 'Delete a feature flag'
complete -c railway -n "__fish_railway_using_subcommand flag; and not __fish_seen_subcommand_from list ls set delete rm remove unset help" -f -a "unset" -d 'Remove a rule from a flag'
complete -c railway -n "__fish_railway_using_subcommand flag; and not __fish_seen_subcommand_from list ls set delete rm remove unset help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from list" -l scope -d 'Project containing the flags, as project:<id> (defaults to the project token or linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from list" -l owner -d 'Deprecated. Use --scope' -r
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from list" -l full -d 'Show rule IDs and empty rule sections'
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from list" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from list" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from list" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from ls" -l scope -d 'Project containing the flags, as project:<id> (defaults to the project token or linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from ls" -l owner -d 'Deprecated. Use --scope' -r
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from ls" -l full -d 'Show rule IDs and empty rule sections'
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from ls" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from ls" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from ls" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from set" -l when -d 'CEL expression subset, e.g. workspace_plan == "enterprise" or bucket(workspace_id) < 0.25 (also accepts raw JSON)' -r
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from set" -l rule-id -d 'Stable rule id for --when (defaults to a hash of name + expression)' -r
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from set" -l type -d 'Flag type: bool, string, number, json (inferred from value when omitted)' -r
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from set" -l scope -d 'Project containing the flags, as project:<id> (defaults to the project token or linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from set" -l owner -d 'Deprecated. Use --scope' -r
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from set" -l force -d 'Allow replacing an existing flag\'s type (clears rules)'
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from set" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from set" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from set" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from delete" -l scope -d 'Project containing the flags, as project:<id> (defaults to the project token or linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from delete" -l owner -d 'Deprecated. Use --scope' -r
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from delete" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from delete" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from delete" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from rm" -l scope -d 'Project containing the flags, as project:<id> (defaults to the project token or linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from rm" -l owner -d 'Deprecated. Use --scope' -r
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from rm" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from rm" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from rm" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from remove" -l scope -d 'Project containing the flags, as project:<id> (defaults to the project token or linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from remove" -l owner -d 'Deprecated. Use --scope' -r
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from remove" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from remove" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from remove" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from unset" -l rule-id -d 'Rule id to remove' -r
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from unset" -l scope -d 'Project containing the flags, as project:<id> (defaults to the project token or linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from unset" -l owner -d 'Deprecated. Use --scope' -r
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from unset" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from unset" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from unset" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from help" -f -a "list" -d 'List feature flags for the current project'
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from help" -f -a "set" -d 'Set a flag\'s default value, or set a targeting rule with --when'
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from help" -f -a "delete" -d 'Delete a feature flag'
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from help" -f -a "unset" -d 'Remove a rule from a flag'
complete -c railway -n "__fish_railway_using_subcommand flag; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand flags; and not __fish_seen_subcommand_from list ls set delete rm remove unset help" -l scope -d 'Project containing the flags, as project:<id> (defaults to the project token or linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand flags; and not __fish_seen_subcommand_from list ls set delete rm remove unset help" -l owner -d 'Deprecated. Use --scope' -r
complete -c railway -n "__fish_railway_using_subcommand flags; and not __fish_seen_subcommand_from list ls set delete rm remove unset help" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand flags; and not __fish_seen_subcommand_from list ls set delete rm remove unset help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand flags; and not __fish_seen_subcommand_from list ls set delete rm remove unset help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand flags; and not __fish_seen_subcommand_from list ls set delete rm remove unset help" -f -a "list" -d 'List feature flags for the current project'
complete -c railway -n "__fish_railway_using_subcommand flags; and not __fish_seen_subcommand_from list ls set delete rm remove unset help" -f -a "ls" -d 'List feature flags for the current project'
complete -c railway -n "__fish_railway_using_subcommand flags; and not __fish_seen_subcommand_from list ls set delete rm remove unset help" -f -a "set" -d 'Set a flag\'s default value, or set a targeting rule with --when'
complete -c railway -n "__fish_railway_using_subcommand flags; and not __fish_seen_subcommand_from list ls set delete rm remove unset help" -f -a "delete" -d 'Delete a feature flag'
complete -c railway -n "__fish_railway_using_subcommand flags; and not __fish_seen_subcommand_from list ls set delete rm remove unset help" -f -a "rm" -d 'Delete a feature flag'
complete -c railway -n "__fish_railway_using_subcommand flags; and not __fish_seen_subcommand_from list ls set delete rm remove unset help" -f -a "remove" -d 'Delete a feature flag'
complete -c railway -n "__fish_railway_using_subcommand flags; and not __fish_seen_subcommand_from list ls set delete rm remove unset help" -f -a "unset" -d 'Remove a rule from a flag'
complete -c railway -n "__fish_railway_using_subcommand flags; and not __fish_seen_subcommand_from list ls set delete rm remove unset help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from list" -l scope -d 'Project containing the flags, as project:<id> (defaults to the project token or linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from list" -l owner -d 'Deprecated. Use --scope' -r
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from list" -l full -d 'Show rule IDs and empty rule sections'
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from list" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from list" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from list" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from ls" -l scope -d 'Project containing the flags, as project:<id> (defaults to the project token or linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from ls" -l owner -d 'Deprecated. Use --scope' -r
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from ls" -l full -d 'Show rule IDs and empty rule sections'
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from ls" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from ls" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from ls" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from set" -l when -d 'CEL expression subset, e.g. workspace_plan == "enterprise" or bucket(workspace_id) < 0.25 (also accepts raw JSON)' -r
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from set" -l rule-id -d 'Stable rule id for --when (defaults to a hash of name + expression)' -r
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from set" -l type -d 'Flag type: bool, string, number, json (inferred from value when omitted)' -r
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from set" -l scope -d 'Project containing the flags, as project:<id> (defaults to the project token or linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from set" -l owner -d 'Deprecated. Use --scope' -r
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from set" -l force -d 'Allow replacing an existing flag\'s type (clears rules)'
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from set" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from set" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from set" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from delete" -l scope -d 'Project containing the flags, as project:<id> (defaults to the project token or linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from delete" -l owner -d 'Deprecated. Use --scope' -r
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from delete" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from delete" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from delete" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from rm" -l scope -d 'Project containing the flags, as project:<id> (defaults to the project token or linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from rm" -l owner -d 'Deprecated. Use --scope' -r
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from rm" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from rm" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from rm" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from remove" -l scope -d 'Project containing the flags, as project:<id> (defaults to the project token or linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from remove" -l owner -d 'Deprecated. Use --scope' -r
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from remove" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from remove" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from remove" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from unset" -l rule-id -d 'Rule id to remove' -r
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from unset" -l scope -d 'Project containing the flags, as project:<id> (defaults to the project token or linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from unset" -l owner -d 'Deprecated. Use --scope' -r
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from unset" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from unset" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from unset" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from help" -f -a "list" -d 'List feature flags for the current project'
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from help" -f -a "set" -d 'Set a flag\'s default value, or set a targeting rule with --when'
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from help" -f -a "delete" -d 'Delete a feature flag'
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from help" -f -a "unset" -d 'Remove a rule from a flag'
complete -c railway -n "__fish_railway_using_subcommand flags; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand init" -s n -l name -d 'Project name' -r
complete -c railway -n "__fish_railway_using_subcommand init" -s w -l workspace -d 'Workspace ID or name' -r
complete -c railway -n "__fish_railway_using_subcommand init" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand init" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand init" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand new" -s n -l name -d 'Project name' -r
complete -c railway -n "__fish_railway_using_subcommand new" -s w -l workspace -d 'Workspace ID or name' -r
complete -c railway -n "__fish_railway_using_subcommand new" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand new" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand new" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand link" -s e -l environment -d 'Environment to link to' -r
complete -c railway -n "__fish_railway_using_subcommand link" -s p -l project -d 'Project to link to' -r
complete -c railway -n "__fish_railway_using_subcommand link" -s s -l service -d 'The service to link to' -r
complete -c railway -n "__fish_railway_using_subcommand link" -s t -l team -d 'The team to link to (deprecated: use --workspace instead)' -r
complete -c railway -n "__fish_railway_using_subcommand link" -s w -l workspace -d 'The workspace to link to' -r
complete -c railway -n "__fish_railway_using_subcommand link" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand link" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand link" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand login" -s b -l browserless -d 'Use a device-code flow instead of opening a browser. Prints a sign-in link + short code to use from any device. Only needed when this machine truly has no browser — the CLI already auto-detects SSH, CI, and missing DISPLAY. If a human is at this machine (including under a coding agent), omit this flag: the browser flow completes far more reliably'
complete -c railway -n "__fish_railway_using_subcommand login" -s h -l help -d 'Print help (see more with \'--help\')'
complete -c railway -n "__fish_railway_using_subcommand login" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand logout" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand logout" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand logs" -s s -l service -d 'Service to view logs from (defaults to linked service). Can be service name or service ID' -r
complete -c railway -n "__fish_railway_using_subcommand logs" -s e -l environment -d 'Environment to view logs from (defaults to linked environment). Can be environment name or environment ID' -r
complete -c railway -n "__fish_railway_using_subcommand logs" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand logs" -s n -l lines -l tail -d 'Number of log lines to fetch (disables streaming)' -r
complete -c railway -n "__fish_railway_using_subcommand logs" -s f -l filter -d 'Filter logs using Railway\'s query syntax' -r
complete -c railway -n "__fish_railway_using_subcommand logs" -l method -d 'Filter HTTP logs by request method (requires --http)' -r -f -a "{GET\t'',POST\t'',PUT\t'',DELETE\t'',PATCH\t'',HEAD\t'',OPTIONS\t''}"
complete -c railway -n "__fish_railway_using_subcommand logs" -l status -d 'Filter HTTP logs by status code, network flow logs by status (ok, dropped), or DNS logs by resolution status (ok, failed)' -r
complete -c railway -n "__fish_railway_using_subcommand logs" -l path -d 'Filter HTTP logs by request path (requires --http)' -r
complete -c railway -n "__fish_railway_using_subcommand logs" -l request-id -d 'Filter HTTP logs by request ID (requires --http)' -r
complete -c railway -n "__fish_railway_using_subcommand logs" -l protocol -d 'Filter network flow logs by layer 4 protocol' -r -f -a "{tcp\t'',udp\t'',icmp\t'',icmpv6\t'',unknown\t''}"
complete -c railway -n "__fish_railway_using_subcommand logs" -l direction -d 'Filter network flow logs by traffic direction' -r -f -a "{ingress\t'',egress\t''}"
complete -c railway -n "__fish_railway_using_subcommand logs" -l peer -d 'Filter network flow logs by peer service name/ID or a well-known peer (internet, dns, edge-proxy)' -r
complete -c railway -n "__fish_railway_using_subcommand logs" -l peer-kind -d 'Filter network flow logs by peer kind' -r -f -a "{service\t'',internet\t'',edge_proxy\t'',local_dns\t'',unknown\t''}"
complete -c railway -n "__fish_railway_using_subcommand logs" -l dropped -d 'Filter network flow logs by whether packets were dropped' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand logs" -l port -d 'Filter network flow logs by source or destination port' -r
complete -c railway -n "__fish_railway_using_subcommand logs" -l src -d 'Filter network flow logs by source IP' -r
complete -c railway -n "__fish_railway_using_subcommand logs" -l dst -d 'Filter network flow logs by destination IP' -r
complete -c railway -n "__fish_railway_using_subcommand logs" -l host -d 'Filter network flow logs by source or destination IP' -r
complete -c railway -n "__fish_railway_using_subcommand logs" -l drop-cause -d 'Filter network flow logs by drop cause' -r
complete -c railway -n "__fish_railway_using_subcommand logs" -l domain -d 'Filter DNS logs by domain, including its subdomains' -r
complete -c railway -n "__fish_railway_using_subcommand logs" -l qname -d 'Filter DNS logs by the exact name looked up' -r
complete -c railway -n "__fish_railway_using_subcommand logs" -l qtype -d 'Filter DNS logs by record type (e.g. A, AAAA, CNAME, TXT)' -r
complete -c railway -n "__fish_railway_using_subcommand logs" -l rcode -d 'Filter DNS logs by response code (e.g. NOERROR, NXDOMAIN, SERVFAIL)' -r
complete -c railway -n "__fish_railway_using_subcommand logs" -l zone -d 'Filter DNS logs by lookup zone' -r -f -a "{internal\t'',external\t''}"
complete -c railway -n "__fish_railway_using_subcommand logs" -s S -l since -d 'Show logs since a specific time (disables streaming). Accepts relative times (e.g., 30s, 5m, 2h, 1d, 1w) or ISO 8601 timestamps (e.g., 2024-01-15T10:30:00Z)' -r
complete -c railway -n "__fish_railway_using_subcommand logs" -s U -l until -d 'Show logs until a specific time (disables streaming). Same formats as --since' -r
complete -c railway -n "__fish_railway_using_subcommand logs" -s d -l deployment -d 'Show deployment logs'
complete -c railway -n "__fish_railway_using_subcommand logs" -s b -l build -d 'Show build logs'
complete -c railway -n "__fish_railway_using_subcommand logs" -l http -d 'Show HTTP request logs'
complete -c railway -n "__fish_railway_using_subcommand logs" -l network -d 'Show network flow logs'
complete -c railway -n "__fish_railway_using_subcommand logs" -l dns -d 'Show DNS query logs'
complete -c railway -n "__fish_railway_using_subcommand logs" -l json -d 'Output logs in JSON format. Each log line becomes a JSON object with timestamp, message, and any other attributes'
complete -c railway -n "__fish_railway_using_subcommand logs" -l latest -d 'Always show logs from the latest deployment, even if it failed or is still building'
complete -c railway -n "__fish_railway_using_subcommand logs" -s h -l help -d 'Print help (see more with \'--help\')'
complete -c railway -n "__fish_railway_using_subcommand logs" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand mcp; and not __fish_seen_subcommand_from install local proxy help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand mcp; and not __fish_seen_subcommand_from install local proxy help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand mcp; and not __fish_seen_subcommand_from install local proxy help" -f -a "install" -d 'Install Railway\'s MCP server config into AI coding tools (Claude Code, Cursor, OpenCode, Codex, Pi, Antigravity)'
complete -c railway -n "__fish_railway_using_subcommand mcp; and not __fish_seen_subcommand_from install local proxy help" -f -a "local" -d 'Serve the in-process MCP server over stdio, without reaching mcp.railway.com'
complete -c railway -n "__fish_railway_using_subcommand mcp; and not __fish_seen_subcommand_from install local proxy help" -f -a "proxy" -d 'Proxy the remote MCP server over stdio — what a bare `railway mcp` now does'
complete -c railway -n "__fish_railway_using_subcommand mcp; and not __fish_seen_subcommand_from install local proxy help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand mcp; and __fish_seen_subcommand_from install" -l agent -d 'Target specific agent(s) instead of all detected (e.g. --agent cursor)' -r
complete -c railway -n "__fish_railway_using_subcommand mcp; and __fish_seen_subcommand_from install" -l remote -d 'Configure the remote MCP server via the CLI proxy (`railway mcp proxy` → mcp.railway.com, auth via `railway login`). This is the default; the flag is kept as a compatibility alias. Ignored when `--oauth` is set'
complete -c railway -n "__fish_railway_using_subcommand mcp; and __fish_seen_subcommand_from install" -l local -d 'Configure the local GraphQL-backed MCP server (`railway mcp local`) instead of the remote CLI proxy default'
complete -c railway -n "__fish_railway_using_subcommand mcp; and __fish_seen_subcommand_from install" -l oauth -d 'Use editor OAuth against https://mcp.railway.com directly (not the CLI proxy). Takes precedence over `--remote`'
complete -c railway -n "__fish_railway_using_subcommand mcp; and __fish_seen_subcommand_from install" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand mcp; and __fish_seen_subcommand_from install" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand mcp; and __fish_seen_subcommand_from local" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand mcp; and __fish_seen_subcommand_from local" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand mcp; and __fish_seen_subcommand_from proxy" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand mcp; and __fish_seen_subcommand_from proxy" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand mcp; and __fish_seen_subcommand_from help" -f -a "install" -d 'Install Railway\'s MCP server config into AI coding tools (Claude Code, Cursor, OpenCode, Codex, Pi, Antigravity)'
complete -c railway -n "__fish_railway_using_subcommand mcp; and __fish_seen_subcommand_from help" -f -a "local" -d 'Serve the in-process MCP server over stdio, without reaching mcp.railway.com'
complete -c railway -n "__fish_railway_using_subcommand mcp; and __fish_seen_subcommand_from help" -f -a "proxy" -d 'Proxy the remote MCP server over stdio — what a bare `railway mcp` now does'
complete -c railway -n "__fish_railway_using_subcommand mcp; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand metrics" -s s -l service -d 'Service to view metrics for (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand metrics" -s e -l environment -d 'Environment to view metrics for (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand metrics" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand metrics" -s S -l since -d 'Time window start. Accepts relative (1h, 6h, 1d, 7d) or ISO 8601. Default: 1h' -r
complete -c railway -n "__fish_railway_using_subcommand metrics" -s U -l until -d 'Time window end. Same formats as --since. Default: now' -r
complete -c railway -n "__fish_railway_using_subcommand metrics" -l method -d 'Filter HTTP metrics by request method (requires --http)' -r -f -a "{GET\t'',POST\t'',PUT\t'',DELETE\t'',PATCH\t'',HEAD\t'',OPTIONS\t''}"
complete -c railway -n "__fish_railway_using_subcommand metrics" -l path -d 'Filter HTTP metrics by request path (requires --http)' -r
complete -c railway -n "__fish_railway_using_subcommand metrics" -s a -l all -d 'Show metrics for all services in the project'
complete -c railway -n "__fish_railway_using_subcommand metrics" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand metrics" -l cpu -d 'Show only CPU metrics'
complete -c railway -n "__fish_railway_using_subcommand metrics" -l memory -d 'Show only memory metrics'
complete -c railway -n "__fish_railway_using_subcommand metrics" -l network -d 'Show only public network traffic (egress/ingress)'
complete -c railway -n "__fish_railway_using_subcommand metrics" -l volume -d 'Show only volume/disk metrics'
complete -c railway -n "__fish_railway_using_subcommand metrics" -l http -d 'Show only HTTP metrics'
complete -c railway -n "__fish_railway_using_subcommand metrics" -l raw -d 'Output raw time-series data points instead of summaries'
complete -c railway -n "__fish_railway_using_subcommand metrics" -s w -l watch -d 'Live dashboard mode — continuously refresh metrics in a TUI'
complete -c railway -n "__fish_railway_using_subcommand metrics" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand metrics" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand open" -s p -l print -d 'Print the URL instead of opening it'
complete -c railway -n "__fish_railway_using_subcommand open" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand open" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand outbound-network; and not __fish_seen_subcommand_from status static-ip ipv6 help" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand outbound-network; and not __fish_seen_subcommand_from status static-ip ipv6 help" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand outbound-network; and not __fish_seen_subcommand_from status static-ip ipv6 help" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand outbound-network; and not __fish_seen_subcommand_from status static-ip ipv6 help" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand outbound-network; and not __fish_seen_subcommand_from status static-ip ipv6 help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand outbound-network; and not __fish_seen_subcommand_from status static-ip ipv6 help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand outbound-network; and not __fish_seen_subcommand_from status static-ip ipv6 help" -f -a "status" -d 'Show outbound networking status'
complete -c railway -n "__fish_railway_using_subcommand outbound-network; and not __fish_seen_subcommand_from status static-ip ipv6 help" -f -a "static-ip" -d 'Manage Static Outbound IPs'
complete -c railway -n "__fish_railway_using_subcommand outbound-network; and not __fish_seen_subcommand_from status static-ip ipv6 help" -f -a "ipv6" -d 'Manage Outbound IPv6'
complete -c railway -n "__fish_railway_using_subcommand outbound-network; and not __fish_seen_subcommand_from status static-ip ipv6 help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand outbound-network; and __fish_seen_subcommand_from status" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand outbound-network; and __fish_seen_subcommand_from status" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand outbound-network; and __fish_seen_subcommand_from status" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand outbound-network; and __fish_seen_subcommand_from status" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand outbound-network; and __fish_seen_subcommand_from status" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand outbound-network; and __fish_seen_subcommand_from status" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand outbound-network; and __fish_seen_subcommand_from static-ip" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand outbound-network; and __fish_seen_subcommand_from static-ip" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand outbound-network; and __fish_seen_subcommand_from static-ip" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand outbound-network; and __fish_seen_subcommand_from static-ip" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand outbound-network; and __fish_seen_subcommand_from static-ip" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand outbound-network; and __fish_seen_subcommand_from static-ip" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand outbound-network; and __fish_seen_subcommand_from static-ip" -f -a "status" -d 'Show Static Outbound IP status'
complete -c railway -n "__fish_railway_using_subcommand outbound-network; and __fish_seen_subcommand_from static-ip" -f -a "enable" -d 'Enable Static Outbound IPs'
complete -c railway -n "__fish_railway_using_subcommand outbound-network; and __fish_seen_subcommand_from static-ip" -f -a "disable" -d 'Disable Static Outbound IPs'
complete -c railway -n "__fish_railway_using_subcommand outbound-network; and __fish_seen_subcommand_from static-ip" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand outbound-network; and __fish_seen_subcommand_from ipv6" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand outbound-network; and __fish_seen_subcommand_from ipv6" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand outbound-network; and __fish_seen_subcommand_from ipv6" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand outbound-network; and __fish_seen_subcommand_from ipv6" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand outbound-network; and __fish_seen_subcommand_from ipv6" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand outbound-network; and __fish_seen_subcommand_from ipv6" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand outbound-network; and __fish_seen_subcommand_from ipv6" -f -a "status" -d 'Show Outbound IPv6 status'
complete -c railway -n "__fish_railway_using_subcommand outbound-network; and __fish_seen_subcommand_from ipv6" -f -a "enable" -d 'Stage enabling Outbound IPv6'
complete -c railway -n "__fish_railway_using_subcommand outbound-network; and __fish_seen_subcommand_from ipv6" -f -a "disable" -d 'Stage disabling Outbound IPv6'
complete -c railway -n "__fish_railway_using_subcommand outbound-network; and __fish_seen_subcommand_from ipv6" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand outbound-network; and __fish_seen_subcommand_from help" -f -a "status" -d 'Show outbound networking status'
complete -c railway -n "__fish_railway_using_subcommand outbound-network; and __fish_seen_subcommand_from help" -f -a "static-ip" -d 'Manage Static Outbound IPs'
complete -c railway -n "__fish_railway_using_subcommand outbound-network; and __fish_seen_subcommand_from help" -f -a "ipv6" -d 'Manage Outbound IPv6'
complete -c railway -n "__fish_railway_using_subcommand outbound-network; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand mysql; and not __fish_seen_subcommand_from ha pitr history help" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand mysql; and not __fish_seen_subcommand_from ha pitr history help" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand mysql; and not __fish_seen_subcommand_from ha pitr history help" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand mysql; and not __fish_seen_subcommand_from ha pitr history help" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand mysql; and not __fish_seen_subcommand_from ha pitr history help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand mysql; and not __fish_seen_subcommand_from ha pitr history help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand mysql; and not __fish_seen_subcommand_from ha pitr history help" -f -a "ha" -d 'Manage high-availability clustering'
complete -c railway -n "__fish_railway_using_subcommand mysql; and not __fish_seen_subcommand_from ha pitr history help" -f -a "pitr" -d 'Manage point-in-time recovery (continuous backups)'
complete -c railway -n "__fish_railway_using_subcommand mysql; and not __fish_seen_subcommand_from ha pitr history help" -f -a "history" -d 'Show the local audit trail of MySQL operations'
complete -c railway -n "__fish_railway_using_subcommand mysql; and not __fish_seen_subcommand_from ha pitr history help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand mysql; and __fish_seen_subcommand_from ha" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand mysql; and __fish_seen_subcommand_from ha" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand mysql; and __fish_seen_subcommand_from ha" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand mysql; and __fish_seen_subcommand_from ha" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand mysql; and __fish_seen_subcommand_from ha" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand mysql; and __fish_seen_subcommand_from ha" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand mysql; and __fish_seen_subcommand_from ha" -f -a "status" -d 'Show HA cluster status'
complete -c railway -n "__fish_railway_using_subcommand mysql; and __fish_seen_subcommand_from ha" -f -a "convert" -d 'Convert a standalone service into an HA cluster'
complete -c railway -n "__fish_railway_using_subcommand mysql; and __fish_seen_subcommand_from ha" -f -a "revert" -d 'Revert an HA cluster back to a standalone service'
complete -c railway -n "__fish_railway_using_subcommand mysql; and __fish_seen_subcommand_from ha" -f -a "scale" -d 'Scale cluster replicas, coordinators, or edge nodes'
complete -c railway -n "__fish_railway_using_subcommand mysql; and __fish_seen_subcommand_from ha" -f -a "switchover" -d 'Promote a replica to primary (brief downtime)'
complete -c railway -n "__fish_railway_using_subcommand mysql; and __fish_seen_subcommand_from ha" -f -a "promote" -d 'Promote a replica to primary (brief downtime)'
complete -c railway -n "__fish_railway_using_subcommand mysql; and __fish_seen_subcommand_from ha" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand mysql; and __fish_seen_subcommand_from pitr" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand mysql; and __fish_seen_subcommand_from pitr" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand mysql; and __fish_seen_subcommand_from pitr" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand mysql; and __fish_seen_subcommand_from pitr" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand mysql; and __fish_seen_subcommand_from pitr" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand mysql; and __fish_seen_subcommand_from pitr" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand mysql; and __fish_seen_subcommand_from pitr" -f -a "status" -d 'Show PITR status'
complete -c railway -n "__fish_railway_using_subcommand mysql; and __fish_seen_subcommand_from pitr" -f -a "enable" -d 'Enable point-in-time recovery'
complete -c railway -n "__fish_railway_using_subcommand mysql; and __fish_seen_subcommand_from pitr" -f -a "disable" -d 'Disable point-in-time recovery'
complete -c railway -n "__fish_railway_using_subcommand mysql; and __fish_seen_subcommand_from pitr" -f -a "progress" -d 'Show HA PITR enable/disable workflow progress (HA clusters only)'
complete -c railway -n "__fish_railway_using_subcommand mysql; and __fish_seen_subcommand_from pitr" -f -a "cancel" -d 'Cancel a stuck HA PITR enable/disable workflow (HA clusters only)'
complete -c railway -n "__fish_railway_using_subcommand mysql; and __fish_seen_subcommand_from pitr" -f -a "clear" -d 'Clear a completed HA PITR workflow\'s progress snapshot (HA clusters only)'
complete -c railway -n "__fish_railway_using_subcommand mysql; and __fish_seen_subcommand_from pitr" -f -a "restore" -d 'Restore to a point in time into a new service'
complete -c railway -n "__fish_railway_using_subcommand mysql; and __fish_seen_subcommand_from pitr" -f -a "backup" -d 'Manage on-demand backups'
complete -c railway -n "__fish_railway_using_subcommand mysql; and __fish_seen_subcommand_from pitr" -f -a "schedule" -d 'Manage the automatic backup schedule'
complete -c railway -n "__fish_railway_using_subcommand mysql; and __fish_seen_subcommand_from pitr" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand mysql; and __fish_seen_subcommand_from history" -l limit -d 'Maximum entries to show (newest last)' -r
complete -c railway -n "__fish_railway_using_subcommand mysql; and __fish_seen_subcommand_from history" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand mysql; and __fish_seen_subcommand_from history" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand mysql; and __fish_seen_subcommand_from history" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand mysql; and __fish_seen_subcommand_from history" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand mysql; and __fish_seen_subcommand_from history" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand mysql; and __fish_seen_subcommand_from history" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand mysql; and __fish_seen_subcommand_from help" -f -a "ha" -d 'Manage high-availability clustering'
complete -c railway -n "__fish_railway_using_subcommand mysql; and __fish_seen_subcommand_from help" -f -a "pitr" -d 'Manage point-in-time recovery (continuous backups)'
complete -c railway -n "__fish_railway_using_subcommand mysql; and __fish_seen_subcommand_from help" -f -a "history" -d 'Show the local audit trail of MySQL operations'
complete -c railway -n "__fish_railway_using_subcommand mysql; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand postgres; and not __fish_seen_subcommand_from pitr ha pgbouncer history help" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand postgres; and not __fish_seen_subcommand_from pitr ha pgbouncer history help" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand postgres; and not __fish_seen_subcommand_from pitr ha pgbouncer history help" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand postgres; and not __fish_seen_subcommand_from pitr ha pgbouncer history help" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand postgres; and not __fish_seen_subcommand_from pitr ha pgbouncer history help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand postgres; and not __fish_seen_subcommand_from pitr ha pgbouncer history help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand postgres; and not __fish_seen_subcommand_from pitr ha pgbouncer history help" -f -a "pitr" -d 'Manage point-in-time recovery (continuous backups)'
complete -c railway -n "__fish_railway_using_subcommand postgres; and not __fish_seen_subcommand_from pitr ha pgbouncer history help" -f -a "ha" -d 'Manage high-availability clustering'
complete -c railway -n "__fish_railway_using_subcommand postgres; and not __fish_seen_subcommand_from pitr ha pgbouncer history help" -f -a "pgbouncer" -d 'Manage PgBouncer connection pooling'
complete -c railway -n "__fish_railway_using_subcommand postgres; and not __fish_seen_subcommand_from pitr ha pgbouncer history help" -f -a "history" -d 'Show the local audit trail of Postgres operations'
complete -c railway -n "__fish_railway_using_subcommand postgres; and not __fish_seen_subcommand_from pitr ha pgbouncer history help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from pitr" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from pitr" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from pitr" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from pitr" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from pitr" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from pitr" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from pitr" -f -a "status" -d 'Show PITR status'
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from pitr" -f -a "enable" -d 'Enable point-in-time recovery'
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from pitr" -f -a "disable" -d 'Disable point-in-time recovery'
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from pitr" -f -a "progress" -d 'Show HA PITR enable/disable workflow progress (HA clusters only)'
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from pitr" -f -a "cancel" -d 'Cancel a stuck HA PITR enable/disable workflow (HA clusters only)'
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from pitr" -f -a "clear" -d 'Clear a completed HA PITR workflow\'s progress snapshot (HA clusters only)'
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from pitr" -f -a "restore" -d 'Restore to a point in time into a new service'
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from pitr" -f -a "backup" -d 'Manage on-demand backups'
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from pitr" -f -a "schedule" -d 'Manage the automatic backup schedule'
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from pitr" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from ha" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from ha" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from ha" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from ha" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from ha" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from ha" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from ha" -f -a "status" -d 'Show HA cluster status'
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from ha" -f -a "convert" -d 'Convert a standalone service into an HA cluster'
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from ha" -f -a "revert" -d 'Revert an HA cluster back to a standalone service'
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from ha" -f -a "scale" -d 'Scale cluster replicas, coordinators, or edge nodes'
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from ha" -f -a "switchover" -d 'Promote a replica to primary (brief downtime)'
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from ha" -f -a "promote" -d 'Promote a replica to primary (brief downtime)'
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from ha" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from pgbouncer" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from pgbouncer" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from pgbouncer" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from pgbouncer" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from pgbouncer" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from pgbouncer" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from pgbouncer" -f -a "status" -d 'Show PgBouncer status'
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from pgbouncer" -f -a "add" -d 'Add PgBouncer in front of the database'
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from pgbouncer" -f -a "remove" -d 'Remove PgBouncer'
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from pgbouncer" -f -a "configure" -d 'Configure pool mode and connection knobs'
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from pgbouncer" -f -a "scale" -d 'Scale PgBouncer replicas'
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from pgbouncer" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from history" -l limit -d 'Maximum entries to show (newest last)' -r
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from history" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from history" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from history" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from history" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from history" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from history" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from help" -f -a "pitr" -d 'Manage point-in-time recovery (continuous backups)'
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from help" -f -a "ha" -d 'Manage high-availability clustering'
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from help" -f -a "pgbouncer" -d 'Manage PgBouncer connection pooling'
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from help" -f -a "history" -d 'Show the local audit trail of Postgres operations'
complete -c railway -n "__fish_railway_using_subcommand postgres; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand private-network; and not __fish_seen_subcommand_from status update help" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand private-network; and not __fish_seen_subcommand_from status update help" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand private-network; and not __fish_seen_subcommand_from status update help" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand private-network; and not __fish_seen_subcommand_from status update help" -l network -d 'Private network name, ID, or DNS name' -r
complete -c railway -n "__fish_railway_using_subcommand private-network; and not __fish_seen_subcommand_from status update help" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand private-network; and not __fish_seen_subcommand_from status update help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand private-network; and not __fish_seen_subcommand_from status update help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand private-network; and not __fish_seen_subcommand_from status update help" -f -a "status" -d 'Show private networking status'
complete -c railway -n "__fish_railway_using_subcommand private-network; and not __fish_seen_subcommand_from status update help" -f -a "update" -d 'Update the private networking endpoint name'
complete -c railway -n "__fish_railway_using_subcommand private-network; and not __fish_seen_subcommand_from status update help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand private-network; and __fish_seen_subcommand_from status" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand private-network; and __fish_seen_subcommand_from status" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand private-network; and __fish_seen_subcommand_from status" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand private-network; and __fish_seen_subcommand_from status" -l network -d 'Private network name, ID, or DNS name' -r
complete -c railway -n "__fish_railway_using_subcommand private-network; and __fish_seen_subcommand_from status" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand private-network; and __fish_seen_subcommand_from status" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand private-network; and __fish_seen_subcommand_from status" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand private-network; and __fish_seen_subcommand_from update" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand private-network; and __fish_seen_subcommand_from update" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand private-network; and __fish_seen_subcommand_from update" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand private-network; and __fish_seen_subcommand_from update" -l network -d 'Private network name, ID, or DNS name' -r
complete -c railway -n "__fish_railway_using_subcommand private-network; and __fish_seen_subcommand_from update" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand private-network; and __fish_seen_subcommand_from update" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand private-network; and __fish_seen_subcommand_from update" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand private-network; and __fish_seen_subcommand_from help" -f -a "status" -d 'Show private networking status'
complete -c railway -n "__fish_railway_using_subcommand private-network; and __fish_seen_subcommand_from help" -f -a "update" -d 'Update the private networking endpoint name'
complete -c railway -n "__fish_railway_using_subcommand private-network; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand run" -s s -l service -d 'Service to pull variables from (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand run" -s e -l environment -d 'Environment to pull variables from (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand run" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand run" -l no-local -d 'Skip local develop overrides even if docker-compose.yml exists'
complete -c railway -n "__fish_railway_using_subcommand run" -s v -l verbose -d 'Show verbose domain replacement info'
complete -c railway -n "__fish_railway_using_subcommand run" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand run" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand local" -s s -l service -d 'Service to pull variables from (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand local" -s e -l environment -d 'Environment to pull variables from (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand local" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand local" -l no-local -d 'Skip local develop overrides even if docker-compose.yml exists'
complete -c railway -n "__fish_railway_using_subcommand local" -s v -l verbose -d 'Show verbose domain replacement info'
complete -c railway -n "__fish_railway_using_subcommand local" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand local" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "create" -d 'Create a sandbox and remember it as the active sandbox'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "new" -d 'Create a sandbox and remember it as the active sandbox'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "fork" -d 'Fork an existing sandbox into a new one and make it active'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "template" -d 'Manage sandbox templates (pre-built filesystem snapshots)'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "checkpoint" -d 'Manage sandbox checkpoints (named disk snapshots captured from running sandboxes, bootable with `create --checkpoint`)'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "list" -d 'List sandboxes in the environment'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "ls" -d 'List sandboxes in the environment'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "ssh" -d 'Connect to a sandbox over SSH (defaults to the active sandbox)'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "connect" -d 'Connect to a sandbox over SSH (defaults to the active sandbox)'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "exec" -d 'Run a single command inside a sandbox (defaults to the active sandbox)'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "forward" -d 'Forward local ports into a sandbox (defaults to the active sandbox)'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "port-forward" -d 'Forward local ports into a sandbox (defaults to the active sandbox)'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "fwd" -d 'Forward local ports into a sandbox (defaults to the active sandbox)'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "destroy" -d 'Destroy a sandbox (defaults to the active sandbox)'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "rm" -d 'Destroy a sandbox (defaults to the active sandbox)'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "delete" -d 'Destroy a sandbox (defaults to the active sandbox)'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from create" -l idle-timeout-minutes -d 'Minutes the sandbox may sit idle before it is auto-destroyed' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from create" -l variable -d 'Set a variable on the sandbox (repeatable, comma-separable). Values may reference other variables — `DB_URL=postgres.DATABASE_URL` or the full `${{postgres.DATABASE_URL}}` form — resolved server-side at create time' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from create" -l env-file -d 'Load variables from a .env file (repeatable). `--variable` flags override file entries with the same key' -r -F
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from create" -l template -d 'Create from a built template, by local name or template id (see `railway sandbox template build`)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from create" -l checkpoint -d 'Create from a named checkpoint (see `railway sandbox checkpoint create`). Checkpoints are stored server-side, so this works from any machine' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from create" -l domain -d 'Publish an HTTP domain on a port, optionally with a prefix (repeatable). Requires --private-network' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from create" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from create" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from create" -l private-network -d 'Join the environment\'s private network (default: isolated, public egress only). Needed to reach internal hosts like `postgres.railway.internal`'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from create" -l json -d 'Output the created sandbox as JSON'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from create" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from create" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from new" -l idle-timeout-minutes -d 'Minutes the sandbox may sit idle before it is auto-destroyed' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from new" -l variable -d 'Set a variable on the sandbox (repeatable, comma-separable). Values may reference other variables — `DB_URL=postgres.DATABASE_URL` or the full `${{postgres.DATABASE_URL}}` form — resolved server-side at create time' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from new" -l env-file -d 'Load variables from a .env file (repeatable). `--variable` flags override file entries with the same key' -r -F
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from new" -l template -d 'Create from a built template, by local name or template id (see `railway sandbox template build`)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from new" -l checkpoint -d 'Create from a named checkpoint (see `railway sandbox checkpoint create`). Checkpoints are stored server-side, so this works from any machine' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from new" -l domain -d 'Publish an HTTP domain on a port, optionally with a prefix (repeatable). Requires --private-network' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from new" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from new" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from new" -l private-network -d 'Join the environment\'s private network (default: isolated, public egress only). Needed to reach internal hosts like `postgres.railway.internal`'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from new" -l json -d 'Output the created sandbox as JSON'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from new" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from new" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from fork" -l id -d 'Source sandbox ID (alternative to the positional argument)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from fork" -l idle-timeout-minutes -d 'Minutes the new sandbox may sit idle before it is auto-destroyed' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from fork" -l variable -d 'Set a variable on the fork (repeatable, comma-separable). The fork does not inherit the source\'s variables; values may reference other variables — `DB_URL=postgres.DATABASE_URL` or the full `${{postgres.DATABASE_URL}}` form — resolved server-side at fork time' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from fork" -l env-file -d 'Load variables from a .env file (repeatable). `--variable` flags override file entries with the same key' -r -F
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from fork" -l domain -d 'Publish an HTTP domain on a port, optionally with a prefix (repeatable). Requires --private-network; forks do not inherit source domains' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from fork" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from fork" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from fork" -l private-network -d 'Join the environment\'s private network (default: isolated, public egress only). The fork does not inherit the source\'s network mode'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from fork" -l json -d 'Output the created sandbox as JSON'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from fork" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from fork" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from template" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from template" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from template" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from template" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from template" -f -a "build" -d 'Build a template from shell instructions. Templates are content-addressed and cached server-side, so re-running the same build is an instant cache hit'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from template" -f -a "create" -d 'Build a template from shell instructions. Templates are content-addressed and cached server-side, so re-running the same build is an instant cache hit'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from template" -f -a "new" -d 'Build a template from shell instructions. Templates are content-addressed and cached server-side, so re-running the same build is an instant cache hit'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from template" -f -a "status" -d 'Show the build status of a template'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from template" -f -a "list" -d 'List templates this CLI has built'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from template" -f -a "ls" -d 'List templates this CLI has built'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from template" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from checkpoint" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from checkpoint" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from checkpoint" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from checkpoint" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from checkpoint" -f -a "create" -d 'Capture a sandbox\'s current disk into a named checkpoint. Synchronous: the checkpoint is bootable as soon as this returns. Reusing a name replaces the previous checkpoint'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from checkpoint" -f -a "capture" -d 'Capture a sandbox\'s current disk into a named checkpoint. Synchronous: the checkpoint is bootable as soon as this returns. Reusing a name replaces the previous checkpoint'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from checkpoint" -f -a "save" -d 'Capture a sandbox\'s current disk into a named checkpoint. Synchronous: the checkpoint is bootable as soon as this returns. Reusing a name replaces the previous checkpoint'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from checkpoint" -f -a "list" -d 'List named checkpoints in the environment'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from checkpoint" -f -a "ls" -d 'List named checkpoints in the environment'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from checkpoint" -f -a "rename" -d 'Rename a checkpoint'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from checkpoint" -f -a "delete" -d 'Delete a checkpoint and its underlying disk snapshot'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from checkpoint" -f -a "rm" -d 'Delete a checkpoint and its underlying disk snapshot'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from checkpoint" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from list" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from list" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from list" -l json -d 'Output as JSON'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from list" -l all -d 'Include destroyed sandboxes (hidden by default)'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from list" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from list" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from ls" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from ls" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from ls" -l json -d 'Output as JSON'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from ls" -l all -d 'Include destroyed sandboxes (hidden by default)'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from ls" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from ls" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from ssh" -l id -d 'Sandbox ID to connect to (defaults to the active sandbox)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from ssh" -s i -l identity-file -d 'Path to an identity (private key) file, like `ssh -i`' -r -F
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from ssh" -l session -d 'Resume a durable session by name (the relay announces the name on connect: "Railway durable session: <name>")' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from ssh" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from ssh" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from ssh" -l resume-from-last-read -d 'When resuming, continue from the last-read position instead of replaying the retained scrollback'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from ssh" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from ssh" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from connect" -l id -d 'Sandbox ID to connect to (defaults to the active sandbox)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from connect" -s i -l identity-file -d 'Path to an identity (private key) file, like `ssh -i`' -r -F
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from connect" -l session -d 'Resume a durable session by name (the relay announces the name on connect: "Railway durable session: <name>")' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from connect" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from connect" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from connect" -l resume-from-last-read -d 'When resuming, continue from the last-read position instead of replaying the retained scrollback'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from connect" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from connect" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from exec" -l id -d 'Sandbox ID to run in (defaults to the active sandbox)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from exec" -l timeout -d 'Client-side deadline in seconds; on expiry the command is terminated and the CLI exits 124' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from exec" -l session -d 'Reattach to a durable session by name (a command is then optional)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from exec" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from exec" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from exec" -l resume-from-last-read -d 'When reattaching, resume from the last-read position instead of replaying the retained output'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from exec" -l detach -d 'Start the command, print its durable session name to stdout, and exit while it keeps running (reattach with --session)'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from exec" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from exec" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from forward" -l id -d 'Sandbox ID to forward into (defaults to the active sandbox)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from forward" -s i -l identity-file -d 'Path to an identity (private key) file, like `ssh -i`' -r -F
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from forward" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from forward" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from forward" -l strict -d 'Fail if a requested local port is busy instead of picking a nearby free one'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from forward" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from forward" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from port-forward" -l id -d 'Sandbox ID to forward into (defaults to the active sandbox)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from port-forward" -s i -l identity-file -d 'Path to an identity (private key) file, like `ssh -i`' -r -F
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from port-forward" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from port-forward" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from port-forward" -l strict -d 'Fail if a requested local port is busy instead of picking a nearby free one'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from port-forward" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from port-forward" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from fwd" -l id -d 'Sandbox ID to forward into (defaults to the active sandbox)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from fwd" -s i -l identity-file -d 'Path to an identity (private key) file, like `ssh -i`' -r -F
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from fwd" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from fwd" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from fwd" -l strict -d 'Fail if a requested local port is busy instead of picking a nearby free one'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from fwd" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from fwd" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from destroy" -l id -d 'Sandbox ID (alternative to the positional argument)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from destroy" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from destroy" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from destroy" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from destroy" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from rm" -l id -d 'Sandbox ID (alternative to the positional argument)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from rm" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from rm" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from rm" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from rm" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from delete" -l id -d 'Sandbox ID (alternative to the positional argument)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from delete" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from delete" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from delete" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from delete" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from help" -f -a "create" -d 'Create a sandbox and remember it as the active sandbox'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from help" -f -a "fork" -d 'Fork an existing sandbox into a new one and make it active'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from help" -f -a "template" -d 'Manage sandbox templates (pre-built filesystem snapshots)'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from help" -f -a "checkpoint" -d 'Manage sandbox checkpoints (named disk snapshots captured from running sandboxes, bootable with `create --checkpoint`)'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from help" -f -a "list" -d 'List sandboxes in the environment'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from help" -f -a "ssh" -d 'Connect to a sandbox over SSH (defaults to the active sandbox)'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from help" -f -a "exec" -d 'Run a single command inside a sandbox (defaults to the active sandbox)'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from help" -f -a "forward" -d 'Forward local ports into a sandbox (defaults to the active sandbox)'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from help" -f -a "destroy" -d 'Destroy a sandbox (defaults to the active sandbox)'
complete -c railway -n "__fish_railway_using_subcommand sandbox; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "create" -d 'Create a sandbox and remember it as the active sandbox'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "new" -d 'Create a sandbox and remember it as the active sandbox'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "fork" -d 'Fork an existing sandbox into a new one and make it active'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "template" -d 'Manage sandbox templates (pre-built filesystem snapshots)'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "checkpoint" -d 'Manage sandbox checkpoints (named disk snapshots captured from running sandboxes, bootable with `create --checkpoint`)'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "list" -d 'List sandboxes in the environment'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "ls" -d 'List sandboxes in the environment'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "ssh" -d 'Connect to a sandbox over SSH (defaults to the active sandbox)'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "connect" -d 'Connect to a sandbox over SSH (defaults to the active sandbox)'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "exec" -d 'Run a single command inside a sandbox (defaults to the active sandbox)'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "forward" -d 'Forward local ports into a sandbox (defaults to the active sandbox)'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "port-forward" -d 'Forward local ports into a sandbox (defaults to the active sandbox)'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "fwd" -d 'Forward local ports into a sandbox (defaults to the active sandbox)'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "destroy" -d 'Destroy a sandbox (defaults to the active sandbox)'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "rm" -d 'Destroy a sandbox (defaults to the active sandbox)'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "delete" -d 'Destroy a sandbox (defaults to the active sandbox)'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from create" -l idle-timeout-minutes -d 'Minutes the sandbox may sit idle before it is auto-destroyed' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from create" -l variable -d 'Set a variable on the sandbox (repeatable, comma-separable). Values may reference other variables — `DB_URL=postgres.DATABASE_URL` or the full `${{postgres.DATABASE_URL}}` form — resolved server-side at create time' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from create" -l env-file -d 'Load variables from a .env file (repeatable). `--variable` flags override file entries with the same key' -r -F
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from create" -l template -d 'Create from a built template, by local name or template id (see `railway sandbox template build`)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from create" -l checkpoint -d 'Create from a named checkpoint (see `railway sandbox checkpoint create`). Checkpoints are stored server-side, so this works from any machine' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from create" -l domain -d 'Publish an HTTP domain on a port, optionally with a prefix (repeatable). Requires --private-network' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from create" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from create" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from create" -l private-network -d 'Join the environment\'s private network (default: isolated, public egress only). Needed to reach internal hosts like `postgres.railway.internal`'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from create" -l json -d 'Output the created sandbox as JSON'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from create" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from create" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from new" -l idle-timeout-minutes -d 'Minutes the sandbox may sit idle before it is auto-destroyed' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from new" -l variable -d 'Set a variable on the sandbox (repeatable, comma-separable). Values may reference other variables — `DB_URL=postgres.DATABASE_URL` or the full `${{postgres.DATABASE_URL}}` form — resolved server-side at create time' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from new" -l env-file -d 'Load variables from a .env file (repeatable). `--variable` flags override file entries with the same key' -r -F
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from new" -l template -d 'Create from a built template, by local name or template id (see `railway sandbox template build`)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from new" -l checkpoint -d 'Create from a named checkpoint (see `railway sandbox checkpoint create`). Checkpoints are stored server-side, so this works from any machine' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from new" -l domain -d 'Publish an HTTP domain on a port, optionally with a prefix (repeatable). Requires --private-network' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from new" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from new" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from new" -l private-network -d 'Join the environment\'s private network (default: isolated, public egress only). Needed to reach internal hosts like `postgres.railway.internal`'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from new" -l json -d 'Output the created sandbox as JSON'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from new" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from new" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from fork" -l id -d 'Source sandbox ID (alternative to the positional argument)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from fork" -l idle-timeout-minutes -d 'Minutes the new sandbox may sit idle before it is auto-destroyed' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from fork" -l variable -d 'Set a variable on the fork (repeatable, comma-separable). The fork does not inherit the source\'s variables; values may reference other variables — `DB_URL=postgres.DATABASE_URL` or the full `${{postgres.DATABASE_URL}}` form — resolved server-side at fork time' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from fork" -l env-file -d 'Load variables from a .env file (repeatable). `--variable` flags override file entries with the same key' -r -F
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from fork" -l domain -d 'Publish an HTTP domain on a port, optionally with a prefix (repeatable). Requires --private-network; forks do not inherit source domains' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from fork" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from fork" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from fork" -l private-network -d 'Join the environment\'s private network (default: isolated, public egress only). The fork does not inherit the source\'s network mode'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from fork" -l json -d 'Output the created sandbox as JSON'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from fork" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from fork" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from template" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from template" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from template" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from template" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from template" -f -a "build" -d 'Build a template from shell instructions. Templates are content-addressed and cached server-side, so re-running the same build is an instant cache hit'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from template" -f -a "create" -d 'Build a template from shell instructions. Templates are content-addressed and cached server-side, so re-running the same build is an instant cache hit'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from template" -f -a "new" -d 'Build a template from shell instructions. Templates are content-addressed and cached server-side, so re-running the same build is an instant cache hit'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from template" -f -a "status" -d 'Show the build status of a template'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from template" -f -a "list" -d 'List templates this CLI has built'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from template" -f -a "ls" -d 'List templates this CLI has built'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from template" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from checkpoint" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from checkpoint" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from checkpoint" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from checkpoint" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from checkpoint" -f -a "create" -d 'Capture a sandbox\'s current disk into a named checkpoint. Synchronous: the checkpoint is bootable as soon as this returns. Reusing a name replaces the previous checkpoint'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from checkpoint" -f -a "capture" -d 'Capture a sandbox\'s current disk into a named checkpoint. Synchronous: the checkpoint is bootable as soon as this returns. Reusing a name replaces the previous checkpoint'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from checkpoint" -f -a "save" -d 'Capture a sandbox\'s current disk into a named checkpoint. Synchronous: the checkpoint is bootable as soon as this returns. Reusing a name replaces the previous checkpoint'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from checkpoint" -f -a "list" -d 'List named checkpoints in the environment'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from checkpoint" -f -a "ls" -d 'List named checkpoints in the environment'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from checkpoint" -f -a "rename" -d 'Rename a checkpoint'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from checkpoint" -f -a "delete" -d 'Delete a checkpoint and its underlying disk snapshot'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from checkpoint" -f -a "rm" -d 'Delete a checkpoint and its underlying disk snapshot'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from checkpoint" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from list" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from list" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from list" -l json -d 'Output as JSON'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from list" -l all -d 'Include destroyed sandboxes (hidden by default)'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from list" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from list" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from ls" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from ls" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from ls" -l json -d 'Output as JSON'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from ls" -l all -d 'Include destroyed sandboxes (hidden by default)'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from ls" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from ls" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from ssh" -l id -d 'Sandbox ID to connect to (defaults to the active sandbox)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from ssh" -s i -l identity-file -d 'Path to an identity (private key) file, like `ssh -i`' -r -F
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from ssh" -l session -d 'Resume a durable session by name (the relay announces the name on connect: "Railway durable session: <name>")' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from ssh" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from ssh" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from ssh" -l resume-from-last-read -d 'When resuming, continue from the last-read position instead of replaying the retained scrollback'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from ssh" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from ssh" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from connect" -l id -d 'Sandbox ID to connect to (defaults to the active sandbox)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from connect" -s i -l identity-file -d 'Path to an identity (private key) file, like `ssh -i`' -r -F
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from connect" -l session -d 'Resume a durable session by name (the relay announces the name on connect: "Railway durable session: <name>")' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from connect" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from connect" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from connect" -l resume-from-last-read -d 'When resuming, continue from the last-read position instead of replaying the retained scrollback'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from connect" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from connect" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from exec" -l id -d 'Sandbox ID to run in (defaults to the active sandbox)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from exec" -l timeout -d 'Client-side deadline in seconds; on expiry the command is terminated and the CLI exits 124' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from exec" -l session -d 'Reattach to a durable session by name (a command is then optional)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from exec" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from exec" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from exec" -l resume-from-last-read -d 'When reattaching, resume from the last-read position instead of replaying the retained output'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from exec" -l detach -d 'Start the command, print its durable session name to stdout, and exit while it keeps running (reattach with --session)'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from exec" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from exec" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from forward" -l id -d 'Sandbox ID to forward into (defaults to the active sandbox)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from forward" -s i -l identity-file -d 'Path to an identity (private key) file, like `ssh -i`' -r -F
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from forward" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from forward" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from forward" -l strict -d 'Fail if a requested local port is busy instead of picking a nearby free one'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from forward" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from forward" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from port-forward" -l id -d 'Sandbox ID to forward into (defaults to the active sandbox)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from port-forward" -s i -l identity-file -d 'Path to an identity (private key) file, like `ssh -i`' -r -F
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from port-forward" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from port-forward" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from port-forward" -l strict -d 'Fail if a requested local port is busy instead of picking a nearby free one'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from port-forward" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from port-forward" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from fwd" -l id -d 'Sandbox ID to forward into (defaults to the active sandbox)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from fwd" -s i -l identity-file -d 'Path to an identity (private key) file, like `ssh -i`' -r -F
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from fwd" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from fwd" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from fwd" -l strict -d 'Fail if a requested local port is busy instead of picking a nearby free one'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from fwd" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from fwd" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from destroy" -l id -d 'Sandbox ID (alternative to the positional argument)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from destroy" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from destroy" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from destroy" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from destroy" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from rm" -l id -d 'Sandbox ID (alternative to the positional argument)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from rm" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from rm" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from rm" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from rm" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from delete" -l id -d 'Sandbox ID (alternative to the positional argument)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from delete" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from delete" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from delete" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from delete" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from help" -f -a "create" -d 'Create a sandbox and remember it as the active sandbox'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from help" -f -a "fork" -d 'Fork an existing sandbox into a new one and make it active'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from help" -f -a "template" -d 'Manage sandbox templates (pre-built filesystem snapshots)'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from help" -f -a "checkpoint" -d 'Manage sandbox checkpoints (named disk snapshots captured from running sandboxes, bootable with `create --checkpoint`)'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from help" -f -a "list" -d 'List sandboxes in the environment'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from help" -f -a "ssh" -d 'Connect to a sandbox over SSH (defaults to the active sandbox)'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from help" -f -a "exec" -d 'Run a single command inside a sandbox (defaults to the active sandbox)'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from help" -f -a "forward" -d 'Forward local ports into a sandbox (defaults to the active sandbox)'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from help" -f -a "destroy" -d 'Destroy a sandbox (defaults to the active sandbox)'
complete -c railway -n "__fish_railway_using_subcommand sandboxes; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand sbx; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sbx; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sbx; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "create" -d 'Create a sandbox and remember it as the active sandbox'
complete -c railway -n "__fish_railway_using_subcommand sbx; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "new" -d 'Create a sandbox and remember it as the active sandbox'
complete -c railway -n "__fish_railway_using_subcommand sbx; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "fork" -d 'Fork an existing sandbox into a new one and make it active'
complete -c railway -n "__fish_railway_using_subcommand sbx; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "template" -d 'Manage sandbox templates (pre-built filesystem snapshots)'
complete -c railway -n "__fish_railway_using_subcommand sbx; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "checkpoint" -d 'Manage sandbox checkpoints (named disk snapshots captured from running sandboxes, bootable with `create --checkpoint`)'
complete -c railway -n "__fish_railway_using_subcommand sbx; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "list" -d 'List sandboxes in the environment'
complete -c railway -n "__fish_railway_using_subcommand sbx; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "ls" -d 'List sandboxes in the environment'
complete -c railway -n "__fish_railway_using_subcommand sbx; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "ssh" -d 'Connect to a sandbox over SSH (defaults to the active sandbox)'
complete -c railway -n "__fish_railway_using_subcommand sbx; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "connect" -d 'Connect to a sandbox over SSH (defaults to the active sandbox)'
complete -c railway -n "__fish_railway_using_subcommand sbx; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "exec" -d 'Run a single command inside a sandbox (defaults to the active sandbox)'
complete -c railway -n "__fish_railway_using_subcommand sbx; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "forward" -d 'Forward local ports into a sandbox (defaults to the active sandbox)'
complete -c railway -n "__fish_railway_using_subcommand sbx; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "port-forward" -d 'Forward local ports into a sandbox (defaults to the active sandbox)'
complete -c railway -n "__fish_railway_using_subcommand sbx; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "fwd" -d 'Forward local ports into a sandbox (defaults to the active sandbox)'
complete -c railway -n "__fish_railway_using_subcommand sbx; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "destroy" -d 'Destroy a sandbox (defaults to the active sandbox)'
complete -c railway -n "__fish_railway_using_subcommand sbx; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "rm" -d 'Destroy a sandbox (defaults to the active sandbox)'
complete -c railway -n "__fish_railway_using_subcommand sbx; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "delete" -d 'Destroy a sandbox (defaults to the active sandbox)'
complete -c railway -n "__fish_railway_using_subcommand sbx; and not __fish_seen_subcommand_from create new fork template checkpoint list ls ssh connect exec forward port-forward fwd destroy rm delete help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from create" -l idle-timeout-minutes -d 'Minutes the sandbox may sit idle before it is auto-destroyed' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from create" -l variable -d 'Set a variable on the sandbox (repeatable, comma-separable). Values may reference other variables — `DB_URL=postgres.DATABASE_URL` or the full `${{postgres.DATABASE_URL}}` form — resolved server-side at create time' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from create" -l env-file -d 'Load variables from a .env file (repeatable). `--variable` flags override file entries with the same key' -r -F
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from create" -l template -d 'Create from a built template, by local name or template id (see `railway sandbox template build`)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from create" -l checkpoint -d 'Create from a named checkpoint (see `railway sandbox checkpoint create`). Checkpoints are stored server-side, so this works from any machine' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from create" -l domain -d 'Publish an HTTP domain on a port, optionally with a prefix (repeatable). Requires --private-network' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from create" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from create" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from create" -l private-network -d 'Join the environment\'s private network (default: isolated, public egress only). Needed to reach internal hosts like `postgres.railway.internal`'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from create" -l json -d 'Output the created sandbox as JSON'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from create" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from create" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from new" -l idle-timeout-minutes -d 'Minutes the sandbox may sit idle before it is auto-destroyed' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from new" -l variable -d 'Set a variable on the sandbox (repeatable, comma-separable). Values may reference other variables — `DB_URL=postgres.DATABASE_URL` or the full `${{postgres.DATABASE_URL}}` form — resolved server-side at create time' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from new" -l env-file -d 'Load variables from a .env file (repeatable). `--variable` flags override file entries with the same key' -r -F
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from new" -l template -d 'Create from a built template, by local name or template id (see `railway sandbox template build`)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from new" -l checkpoint -d 'Create from a named checkpoint (see `railway sandbox checkpoint create`). Checkpoints are stored server-side, so this works from any machine' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from new" -l domain -d 'Publish an HTTP domain on a port, optionally with a prefix (repeatable). Requires --private-network' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from new" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from new" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from new" -l private-network -d 'Join the environment\'s private network (default: isolated, public egress only). Needed to reach internal hosts like `postgres.railway.internal`'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from new" -l json -d 'Output the created sandbox as JSON'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from new" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from new" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from fork" -l id -d 'Source sandbox ID (alternative to the positional argument)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from fork" -l idle-timeout-minutes -d 'Minutes the new sandbox may sit idle before it is auto-destroyed' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from fork" -l variable -d 'Set a variable on the fork (repeatable, comma-separable). The fork does not inherit the source\'s variables; values may reference other variables — `DB_URL=postgres.DATABASE_URL` or the full `${{postgres.DATABASE_URL}}` form — resolved server-side at fork time' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from fork" -l env-file -d 'Load variables from a .env file (repeatable). `--variable` flags override file entries with the same key' -r -F
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from fork" -l domain -d 'Publish an HTTP domain on a port, optionally with a prefix (repeatable). Requires --private-network; forks do not inherit source domains' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from fork" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from fork" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from fork" -l private-network -d 'Join the environment\'s private network (default: isolated, public egress only). The fork does not inherit the source\'s network mode'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from fork" -l json -d 'Output the created sandbox as JSON'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from fork" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from fork" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from template" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from template" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from template" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from template" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from template" -f -a "build" -d 'Build a template from shell instructions. Templates are content-addressed and cached server-side, so re-running the same build is an instant cache hit'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from template" -f -a "create" -d 'Build a template from shell instructions. Templates are content-addressed and cached server-side, so re-running the same build is an instant cache hit'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from template" -f -a "new" -d 'Build a template from shell instructions. Templates are content-addressed and cached server-side, so re-running the same build is an instant cache hit'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from template" -f -a "status" -d 'Show the build status of a template'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from template" -f -a "list" -d 'List templates this CLI has built'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from template" -f -a "ls" -d 'List templates this CLI has built'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from template" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from checkpoint" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from checkpoint" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from checkpoint" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from checkpoint" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from checkpoint" -f -a "create" -d 'Capture a sandbox\'s current disk into a named checkpoint. Synchronous: the checkpoint is bootable as soon as this returns. Reusing a name replaces the previous checkpoint'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from checkpoint" -f -a "capture" -d 'Capture a sandbox\'s current disk into a named checkpoint. Synchronous: the checkpoint is bootable as soon as this returns. Reusing a name replaces the previous checkpoint'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from checkpoint" -f -a "save" -d 'Capture a sandbox\'s current disk into a named checkpoint. Synchronous: the checkpoint is bootable as soon as this returns. Reusing a name replaces the previous checkpoint'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from checkpoint" -f -a "list" -d 'List named checkpoints in the environment'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from checkpoint" -f -a "ls" -d 'List named checkpoints in the environment'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from checkpoint" -f -a "rename" -d 'Rename a checkpoint'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from checkpoint" -f -a "delete" -d 'Delete a checkpoint and its underlying disk snapshot'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from checkpoint" -f -a "rm" -d 'Delete a checkpoint and its underlying disk snapshot'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from checkpoint" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from list" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from list" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from list" -l json -d 'Output as JSON'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from list" -l all -d 'Include destroyed sandboxes (hidden by default)'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from list" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from list" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from ls" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from ls" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from ls" -l json -d 'Output as JSON'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from ls" -l all -d 'Include destroyed sandboxes (hidden by default)'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from ls" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from ls" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from ssh" -l id -d 'Sandbox ID to connect to (defaults to the active sandbox)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from ssh" -s i -l identity-file -d 'Path to an identity (private key) file, like `ssh -i`' -r -F
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from ssh" -l session -d 'Resume a durable session by name (the relay announces the name on connect: "Railway durable session: <name>")' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from ssh" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from ssh" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from ssh" -l resume-from-last-read -d 'When resuming, continue from the last-read position instead of replaying the retained scrollback'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from ssh" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from ssh" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from connect" -l id -d 'Sandbox ID to connect to (defaults to the active sandbox)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from connect" -s i -l identity-file -d 'Path to an identity (private key) file, like `ssh -i`' -r -F
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from connect" -l session -d 'Resume a durable session by name (the relay announces the name on connect: "Railway durable session: <name>")' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from connect" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from connect" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from connect" -l resume-from-last-read -d 'When resuming, continue from the last-read position instead of replaying the retained scrollback'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from connect" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from connect" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from exec" -l id -d 'Sandbox ID to run in (defaults to the active sandbox)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from exec" -l timeout -d 'Client-side deadline in seconds; on expiry the command is terminated and the CLI exits 124' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from exec" -l session -d 'Reattach to a durable session by name (a command is then optional)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from exec" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from exec" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from exec" -l resume-from-last-read -d 'When reattaching, resume from the last-read position instead of replaying the retained output'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from exec" -l detach -d 'Start the command, print its durable session name to stdout, and exit while it keeps running (reattach with --session)'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from exec" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from exec" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from forward" -l id -d 'Sandbox ID to forward into (defaults to the active sandbox)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from forward" -s i -l identity-file -d 'Path to an identity (private key) file, like `ssh -i`' -r -F
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from forward" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from forward" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from forward" -l strict -d 'Fail if a requested local port is busy instead of picking a nearby free one'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from forward" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from forward" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from port-forward" -l id -d 'Sandbox ID to forward into (defaults to the active sandbox)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from port-forward" -s i -l identity-file -d 'Path to an identity (private key) file, like `ssh -i`' -r -F
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from port-forward" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from port-forward" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from port-forward" -l strict -d 'Fail if a requested local port is busy instead of picking a nearby free one'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from port-forward" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from port-forward" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from fwd" -l id -d 'Sandbox ID to forward into (defaults to the active sandbox)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from fwd" -s i -l identity-file -d 'Path to an identity (private key) file, like `ssh -i`' -r -F
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from fwd" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from fwd" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from fwd" -l strict -d 'Fail if a requested local port is busy instead of picking a nearby free one'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from fwd" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from fwd" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from destroy" -l id -d 'Sandbox ID (alternative to the positional argument)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from destroy" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from destroy" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from destroy" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from destroy" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from rm" -l id -d 'Sandbox ID (alternative to the positional argument)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from rm" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from rm" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from rm" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from rm" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from delete" -l id -d 'Sandbox ID (alternative to the positional argument)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from delete" -s e -l environment -d 'Environment name or ID (defaults to the linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from delete" -s p -l project -d 'Project ID (defaults to the linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from delete" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from delete" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from help" -f -a "create" -d 'Create a sandbox and remember it as the active sandbox'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from help" -f -a "fork" -d 'Fork an existing sandbox into a new one and make it active'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from help" -f -a "template" -d 'Manage sandbox templates (pre-built filesystem snapshots)'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from help" -f -a "checkpoint" -d 'Manage sandbox checkpoints (named disk snapshots captured from running sandboxes, bootable with `create --checkpoint`)'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from help" -f -a "list" -d 'List sandboxes in the environment'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from help" -f -a "ssh" -d 'Connect to a sandbox over SSH (defaults to the active sandbox)'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from help" -f -a "exec" -d 'Run a single command inside a sandbox (defaults to the active sandbox)'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from help" -f -a "forward" -d 'Forward local ports into a sandbox (defaults to the active sandbox)'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from help" -f -a "destroy" -d 'Destroy a sandbox (defaults to the active sandbox)'
complete -c railway -n "__fish_railway_using_subcommand sbx; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand service; and not __fish_seen_subcommand_from list ls delete remove rm link source status logs redeploy restart files file scale help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand service; and not __fish_seen_subcommand_from list ls delete remove rm link source status logs redeploy restart files file scale help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand service; and not __fish_seen_subcommand_from list ls delete remove rm link source status logs redeploy restart files file scale help" -a "list" -d 'List services in the current environment'
complete -c railway -n "__fish_railway_using_subcommand service; and not __fish_seen_subcommand_from list ls delete remove rm link source status logs redeploy restart files file scale help" -a "ls" -d 'List services in the current environment'
complete -c railway -n "__fish_railway_using_subcommand service; and not __fish_seen_subcommand_from list ls delete remove rm link source status logs redeploy restart files file scale help" -a "delete" -d 'Delete a service from an environment'
complete -c railway -n "__fish_railway_using_subcommand service; and not __fish_seen_subcommand_from list ls delete remove rm link source status logs redeploy restart files file scale help" -a "remove" -d 'Delete a service from an environment'
complete -c railway -n "__fish_railway_using_subcommand service; and not __fish_seen_subcommand_from list ls delete remove rm link source status logs redeploy restart files file scale help" -a "rm" -d 'Delete a service from an environment'
complete -c railway -n "__fish_railway_using_subcommand service; and not __fish_seen_subcommand_from list ls delete remove rm link source status logs redeploy restart files file scale help" -a "link" -d 'Link a service to the current project'
complete -c railway -n "__fish_railway_using_subcommand service; and not __fish_seen_subcommand_from list ls delete remove rm link source status logs redeploy restart files file scale help" -a "source" -d 'Connect or disconnect a service source'
complete -c railway -n "__fish_railway_using_subcommand service; and not __fish_seen_subcommand_from list ls delete remove rm link source status logs redeploy restart files file scale help" -a "status" -d 'Show deployment status for services'
complete -c railway -n "__fish_railway_using_subcommand service; and not __fish_seen_subcommand_from list ls delete remove rm link source status logs redeploy restart files file scale help" -a "logs" -d 'View logs from a service'
complete -c railway -n "__fish_railway_using_subcommand service; and not __fish_seen_subcommand_from list ls delete remove rm link source status logs redeploy restart files file scale help" -a "redeploy" -d 'Redeploy the latest deployment of a service'
complete -c railway -n "__fish_railway_using_subcommand service; and not __fish_seen_subcommand_from list ls delete remove rm link source status logs redeploy restart files file scale help" -a "restart" -d 'Restart the latest deployment of a service'
complete -c railway -n "__fish_railway_using_subcommand service; and not __fish_seen_subcommand_from list ls delete remove rm link source status logs redeploy restart files file scale help" -a "files" -d 'Manage files in a service filesystem'
complete -c railway -n "__fish_railway_using_subcommand service; and not __fish_seen_subcommand_from list ls delete remove rm link source status logs redeploy restart files file scale help" -a "file" -d 'Manage files in a service filesystem'
complete -c railway -n "__fish_railway_using_subcommand service; and not __fish_seen_subcommand_from list ls delete remove rm link source status logs redeploy restart files file scale help" -a "scale" -d 'Scale a service across regions'
complete -c railway -n "__fish_railway_using_subcommand service; and not __fish_seen_subcommand_from list ls delete remove rm link source status logs redeploy restart files file scale help" -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from list" -s e -l environment -d 'Environment to list services from (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from list" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from list" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from list" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from list" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from ls" -s e -l environment -d 'Environment to list services from (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from ls" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from ls" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from ls" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from ls" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from delete" -s s -l service -d 'Service name or ID to delete (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from delete" -s e -l environment -d 'Environment to delete the service from (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from delete" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from delete" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from delete" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from delete" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from delete" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from delete" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from remove" -s s -l service -d 'Service name or ID to delete (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from remove" -s e -l environment -d 'Environment to delete the service from (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from remove" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from remove" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from remove" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from remove" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from remove" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from remove" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from rm" -s s -l service -d 'Service name or ID to delete (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from rm" -s e -l environment -d 'Environment to delete the service from (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from rm" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from rm" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from rm" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from rm" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from rm" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from rm" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from link" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from link" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from source" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from source" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from source" -f -a "connect" -d 'Connect a service to a GitHub repo or Docker image'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from source" -f -a "disconnect" -d 'Disconnect the service from its current source'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from source" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from status" -s s -l service -d 'Service name or ID to show status for (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from status" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from status" -s e -l environment -d 'Environment to check status in (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from status" -s a -l all -d 'Deprecated: use `railway service list` instead. Kept for backwards compatibility'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from status" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from status" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from status" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from logs" -s s -l service -d 'Service to view logs from (defaults to linked service). Can be service name or service ID' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from logs" -s e -l environment -d 'Environment to view logs from (defaults to linked environment). Can be environment name or environment ID' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from logs" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from logs" -s n -l lines -l tail -d 'Number of log lines to fetch (disables streaming)' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from logs" -s f -l filter -d 'Filter logs using Railway\'s query syntax' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from logs" -l method -d 'Filter HTTP logs by request method (requires --http)' -r -f -a "{GET\t'',POST\t'',PUT\t'',DELETE\t'',PATCH\t'',HEAD\t'',OPTIONS\t''}"
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from logs" -l status -d 'Filter HTTP logs by status code, network flow logs by status (ok, dropped), or DNS logs by resolution status (ok, failed)' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from logs" -l path -d 'Filter HTTP logs by request path (requires --http)' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from logs" -l request-id -d 'Filter HTTP logs by request ID (requires --http)' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from logs" -l protocol -d 'Filter network flow logs by layer 4 protocol' -r -f -a "{tcp\t'',udp\t'',icmp\t'',icmpv6\t'',unknown\t''}"
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from logs" -l direction -d 'Filter network flow logs by traffic direction' -r -f -a "{ingress\t'',egress\t''}"
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from logs" -l peer -d 'Filter network flow logs by peer service name/ID or a well-known peer (internet, dns, edge-proxy)' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from logs" -l peer-kind -d 'Filter network flow logs by peer kind' -r -f -a "{service\t'',internet\t'',edge_proxy\t'',local_dns\t'',unknown\t''}"
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from logs" -l dropped -d 'Filter network flow logs by whether packets were dropped' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from logs" -l port -d 'Filter network flow logs by source or destination port' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from logs" -l src -d 'Filter network flow logs by source IP' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from logs" -l dst -d 'Filter network flow logs by destination IP' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from logs" -l host -d 'Filter network flow logs by source or destination IP' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from logs" -l drop-cause -d 'Filter network flow logs by drop cause' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from logs" -l domain -d 'Filter DNS logs by domain, including its subdomains' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from logs" -l qname -d 'Filter DNS logs by the exact name looked up' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from logs" -l qtype -d 'Filter DNS logs by record type (e.g. A, AAAA, CNAME, TXT)' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from logs" -l rcode -d 'Filter DNS logs by response code (e.g. NOERROR, NXDOMAIN, SERVFAIL)' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from logs" -l zone -d 'Filter DNS logs by lookup zone' -r -f -a "{internal\t'',external\t''}"
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from logs" -s S -l since -d 'Show logs since a specific time (disables streaming). Accepts relative times (e.g., 30s, 5m, 2h, 1d, 1w) or ISO 8601 timestamps (e.g., 2024-01-15T10:30:00Z)' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from logs" -s U -l until -d 'Show logs until a specific time (disables streaming). Same formats as --since' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from logs" -s d -l deployment -d 'Show deployment logs'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from logs" -s b -l build -d 'Show build logs'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from logs" -l http -d 'Show HTTP request logs'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from logs" -l network -d 'Show network flow logs'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from logs" -l dns -d 'Show DNS query logs'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from logs" -l json -d 'Output logs in JSON format. Each log line becomes a JSON object with timestamp, message, and any other attributes'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from logs" -l latest -d 'Always show logs from the latest deployment, even if it failed or is still building'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from logs" -s h -l help -d 'Print help (see more with \'--help\')'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from logs" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from redeploy" -s s -l service -d 'The service ID/name to redeploy from' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from redeploy" -s e -l environment -d 'Environment to redeploy in (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from redeploy" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from redeploy" -l commit -d 'Deploy a specific commit from the connected repository once, without pinning it' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from redeploy" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from redeploy" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from redeploy" -l from-source -d 'Pull and deploy the latest commit or image from the configured source, instead of redeploying the existing deployment'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from redeploy" -s h -l help -d 'Print help (see more with \'--help\')'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from redeploy" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from restart" -s s -l service -d 'The service ID/name to restart' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from restart" -s e -l environment -d 'Environment to restart in (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from restart" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from restart" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from restart" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from restart" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from restart" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from files" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from files" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from files" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from files" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from files" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from files" -f -a "download" -d 'Download a file or directory'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from files" -f -a "upload" -d 'Upload a file or directory'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from files" -f -a "list" -d 'List files in a directory'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from files" -f -a "ls" -d 'List files in a directory'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from files" -f -a "browse" -d 'Browse files interactively'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from files" -f -a "browser" -d 'Browse files interactively'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from files" -f -a "delete" -d 'Delete a file'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from files" -f -a "rm" -d 'Delete a file'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from files" -f -a "remove" -d 'Delete a file'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from files" -f -a "rename" -d 'Rename a file'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from files" -f -a "mv" -d 'Rename a file'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from files" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from file" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from file" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from file" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from file" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from file" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from file" -f -a "download" -d 'Download a file or directory'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from file" -f -a "upload" -d 'Upload a file or directory'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from file" -f -a "list" -d 'List files in a directory'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from file" -f -a "ls" -d 'List files in a directory'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from file" -f -a "browse" -d 'Browse files interactively'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from file" -f -a "browser" -d 'Browse files interactively'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from file" -f -a "delete" -d 'Delete a file'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from file" -f -a "rm" -d 'Delete a file'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from file" -f -a "remove" -d 'Delete a file'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from file" -f -a "rename" -d 'Rename a file'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from file" -f -a "mv" -d 'Rename a file'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from file" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from scale" -s s -l service -d 'The service to scale (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from scale" -s e -l environment -d 'The environment the service is in (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from scale" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from scale" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from scale" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from scale" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from help" -f -a "list" -d 'List services in the current environment'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from help" -f -a "delete" -d 'Delete a service from an environment'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from help" -f -a "link" -d 'Link a service to the current project'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from help" -f -a "source" -d 'Connect or disconnect a service source'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from help" -f -a "status" -d 'Show deployment status for services'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from help" -f -a "logs" -d 'View logs from a service'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from help" -f -a "redeploy" -d 'Redeploy the latest deployment of a service'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from help" -f -a "restart" -d 'Restart the latest deployment of a service'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from help" -f -a "files" -d 'Manage files in a service filesystem'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from help" -f -a "scale" -d 'Scale a service across regions'
complete -c railway -n "__fish_railway_using_subcommand service; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand setup; and not __fish_seen_subcommand_from agent help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand setup; and not __fish_seen_subcommand_from agent help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand setup; and not __fish_seen_subcommand_from agent help" -f -a "agent" -d 'Install Railway agent skills + MCP server into your editor and log in'
complete -c railway -n "__fish_railway_using_subcommand setup; and not __fish_seen_subcommand_from agent help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand setup; and __fish_seen_subcommand_from agent" -s y -l yes -d 'Skip prompts and accept defaults: auto-detect installed editors, skip the login flow. Also auto-engaged when stdout is not a terminal (e.g. piped or running under CI). Non-interactive MCP default is the remote CLI proxy (`railway mcp proxy`)'
complete -c railway -n "__fish_railway_using_subcommand setup; and __fish_seen_subcommand_from agent" -l remote -d 'Configure the remote MCP server via the CLI proxy (`railway mcp proxy` → mcp.railway.com, auth via `railway login`). Default for `-y` / non-interactive setup; kept as a compatibility alias. Ignored when `--oauth` is set'
complete -c railway -n "__fish_railway_using_subcommand setup; and __fish_seen_subcommand_from agent" -l local -d 'Configure the local GraphQL-backed MCP server (`railway mcp local`) instead of the remote CLI proxy default'
complete -c railway -n "__fish_railway_using_subcommand setup; and __fish_seen_subcommand_from agent" -l oauth -d 'Use editor OAuth against https://mcp.railway.com directly (not the CLI proxy). Takes precedence over `--remote`'
complete -c railway -n "__fish_railway_using_subcommand setup; and __fish_seen_subcommand_from agent" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand setup; and __fish_seen_subcommand_from agent" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand setup; and __fish_seen_subcommand_from help" -f -a "agent" -d 'Install Railway agent skills + MCP server into your editor and log in'
complete -c railway -n "__fish_railway_using_subcommand setup; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand shell" -s s -l service -d 'Service to pull variables from (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand shell" -s e -l environment -d 'Environment to pull variables from (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand shell" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand shell" -l silent -d 'Open shell without banner'
complete -c railway -n "__fish_railway_using_subcommand shell" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand shell" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand skills; and not __fish_seen_subcommand_from install update add remove rm uninstall help" -l agent -d 'Target specific agent(s) instead of all detected (e.g. --agent claude-code)' -r
complete -c railway -n "__fish_railway_using_subcommand skills; and not __fish_seen_subcommand_from install update add remove rm uninstall help" -l force -d 'Overwrite skills you\'ve modified locally instead of skipping them'
complete -c railway -n "__fish_railway_using_subcommand skills; and not __fish_seen_subcommand_from install update add remove rm uninstall help" -s h -l help -d 'Print help (see more with \'--help\')'
complete -c railway -n "__fish_railway_using_subcommand skills; and not __fish_seen_subcommand_from install update add remove rm uninstall help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand skills; and not __fish_seen_subcommand_from install update add remove rm uninstall help" -f -a "install" -d 'Install Railway agent skills for AI coding tools (Claude Code, Cursor, Codex, OpenCode, GitHub Copilot, Factory Droid, Pi, Antigravity, and all tools that support .agents/skills)'
complete -c railway -n "__fish_railway_using_subcommand skills; and not __fish_seen_subcommand_from install update add remove rm uninstall help" -f -a "update" -d 'Install Railway agent skills for AI coding tools (Claude Code, Cursor, Codex, OpenCode, GitHub Copilot, Factory Droid, Pi, Antigravity, and all tools that support .agents/skills)'
complete -c railway -n "__fish_railway_using_subcommand skills; and not __fish_seen_subcommand_from install update add remove rm uninstall help" -f -a "add" -d 'Install Railway agent skills for AI coding tools (Claude Code, Cursor, Codex, OpenCode, GitHub Copilot, Factory Droid, Pi, Antigravity, and all tools that support .agents/skills)'
complete -c railway -n "__fish_railway_using_subcommand skills; and not __fish_seen_subcommand_from install update add remove rm uninstall help" -f -a "remove" -d 'Remove Railway skills from all tools'
complete -c railway -n "__fish_railway_using_subcommand skills; and not __fish_seen_subcommand_from install update add remove rm uninstall help" -f -a "rm" -d 'Remove Railway skills from all tools'
complete -c railway -n "__fish_railway_using_subcommand skills; and not __fish_seen_subcommand_from install update add remove rm uninstall help" -f -a "uninstall" -d 'Remove Railway skills from all tools'
complete -c railway -n "__fish_railway_using_subcommand skills; and not __fish_seen_subcommand_from install update add remove rm uninstall help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand skills; and __fish_seen_subcommand_from install" -l agent -d 'Target specific agent(s) instead of all detected (e.g. --agent claude-code)' -r
complete -c railway -n "__fish_railway_using_subcommand skills; and __fish_seen_subcommand_from install" -l force -d 'Overwrite skills you\'ve modified locally instead of skipping them'
complete -c railway -n "__fish_railway_using_subcommand skills; and __fish_seen_subcommand_from install" -s h -l help -d 'Print help (see more with \'--help\')'
complete -c railway -n "__fish_railway_using_subcommand skills; and __fish_seen_subcommand_from install" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand skills; and __fish_seen_subcommand_from update" -l agent -d 'Target specific agent(s) instead of all detected (e.g. --agent claude-code)' -r
complete -c railway -n "__fish_railway_using_subcommand skills; and __fish_seen_subcommand_from update" -l force -d 'Overwrite skills you\'ve modified locally instead of skipping them'
complete -c railway -n "__fish_railway_using_subcommand skills; and __fish_seen_subcommand_from update" -s h -l help -d 'Print help (see more with \'--help\')'
complete -c railway -n "__fish_railway_using_subcommand skills; and __fish_seen_subcommand_from update" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand skills; and __fish_seen_subcommand_from add" -l agent -d 'Target specific agent(s) instead of all detected (e.g. --agent claude-code)' -r
complete -c railway -n "__fish_railway_using_subcommand skills; and __fish_seen_subcommand_from add" -l force -d 'Overwrite skills you\'ve modified locally instead of skipping them'
complete -c railway -n "__fish_railway_using_subcommand skills; and __fish_seen_subcommand_from add" -s h -l help -d 'Print help (see more with \'--help\')'
complete -c railway -n "__fish_railway_using_subcommand skills; and __fish_seen_subcommand_from add" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand skills; and __fish_seen_subcommand_from remove" -l agent -d 'Target specific agent(s) instead of all detected (e.g. --agent claude-code)' -r
complete -c railway -n "__fish_railway_using_subcommand skills; and __fish_seen_subcommand_from remove" -l force -d 'Overwrite skills you\'ve modified locally instead of skipping them'
complete -c railway -n "__fish_railway_using_subcommand skills; and __fish_seen_subcommand_from remove" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand skills; and __fish_seen_subcommand_from remove" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand skills; and __fish_seen_subcommand_from rm" -l agent -d 'Target specific agent(s) instead of all detected (e.g. --agent claude-code)' -r
complete -c railway -n "__fish_railway_using_subcommand skills; and __fish_seen_subcommand_from rm" -l force -d 'Overwrite skills you\'ve modified locally instead of skipping them'
complete -c railway -n "__fish_railway_using_subcommand skills; and __fish_seen_subcommand_from rm" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand skills; and __fish_seen_subcommand_from rm" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand skills; and __fish_seen_subcommand_from uninstall" -l agent -d 'Target specific agent(s) instead of all detected (e.g. --agent claude-code)' -r
complete -c railway -n "__fish_railway_using_subcommand skills; and __fish_seen_subcommand_from uninstall" -l force -d 'Overwrite skills you\'ve modified locally instead of skipping them'
complete -c railway -n "__fish_railway_using_subcommand skills; and __fish_seen_subcommand_from uninstall" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand skills; and __fish_seen_subcommand_from uninstall" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand skills; and __fish_seen_subcommand_from help" -f -a "install" -d 'Install Railway agent skills for AI coding tools (Claude Code, Cursor, Codex, OpenCode, GitHub Copilot, Factory Droid, Pi, Antigravity, and all tools that support .agents/skills)'
complete -c railway -n "__fish_railway_using_subcommand skills; and __fish_seen_subcommand_from help" -f -a "remove" -d 'Remove Railway skills from all tools'
complete -c railway -n "__fish_railway_using_subcommand skills; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand ssh; and not __fish_seen_subcommand_from config keys help" -s p -l project -d 'Project to connect to (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand ssh; and not __fish_seen_subcommand_from config keys help" -s s -l service -d 'Service to connect to (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand ssh; and not __fish_seen_subcommand_from config keys help" -s e -l environment -d 'Environment to connect to (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand ssh; and not __fish_seen_subcommand_from config keys help" -s d -l deployment-instance -d 'Deployment instance ID to connect to (defaults to first active instance)' -r
complete -c railway -n "__fish_railway_using_subcommand ssh; and not __fish_seen_subcommand_from config keys help" -l session -d 'SSH into the service inside a tmux session. Installs tmux if not present. Optionally provide a session name (--session name)' -r
complete -c railway -n "__fish_railway_using_subcommand ssh; and not __fish_seen_subcommand_from config keys help" -s i -l identity-file -d 'Path to identity (private key) file to use, like `ssh -i`. Skips the local ~/.ssh scan; forwarded directly to ssh' -r -F
complete -c railway -n "__fish_railway_using_subcommand ssh; and not __fish_seen_subcommand_from config keys help" -l native -d 'Deprecated: native SSH is now the default, this flag has no effect'
complete -c railway -n "__fish_railway_using_subcommand ssh; and not __fish_seen_subcommand_from config keys help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand ssh; and not __fish_seen_subcommand_from config keys help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand ssh; and not __fish_seen_subcommand_from config keys help" -a "config" -d 'Add, preview, or remove an OpenSSH config block for a service'
complete -c railway -n "__fish_railway_using_subcommand ssh; and not __fish_seen_subcommand_from config keys help" -a "keys" -d 'Manage SSH keys registered with Railway'
complete -c railway -n "__fish_railway_using_subcommand ssh; and not __fish_seen_subcommand_from config keys help" -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand ssh; and __fish_seen_subcommand_from config" -s p -l project -d 'Project to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand ssh; and __fish_seen_subcommand_from config" -s s -l service -d 'Service to use (defaults to linked service). With remove, this can remove a local marker by service name without resolving Railway' -r
complete -c railway -n "__fish_railway_using_subcommand ssh; and __fish_seen_subcommand_from config" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand ssh; and __fish_seen_subcommand_from config" -l path -d 'SSH config file to update or remove from' -r -F
complete -c railway -n "__fish_railway_using_subcommand ssh; and __fish_seen_subcommand_from config" -l alias -d 'Host alias to use in the SSH config' -r
complete -c railway -n "__fish_railway_using_subcommand ssh; and __fish_seen_subcommand_from config" -s i -l identity-file -d 'Emit an IdentityFile directive for this private key path' -r -F
complete -c railway -n "__fish_railway_using_subcommand ssh; and __fish_seen_subcommand_from config" -l dry-run -d 'Print the generated block without writing the SSH config file'
complete -c railway -n "__fish_railway_using_subcommand ssh; and __fish_seen_subcommand_from config" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand ssh; and __fish_seen_subcommand_from config" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand ssh; and __fish_seen_subcommand_from config" -f -a "remove" -d 'Remove the Railway block from the SSH config file'
complete -c railway -n "__fish_railway_using_subcommand ssh; and __fish_seen_subcommand_from config" -f -a "rm" -d 'Remove the Railway block from the SSH config file'
complete -c railway -n "__fish_railway_using_subcommand ssh; and __fish_seen_subcommand_from config" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand ssh; and __fish_seen_subcommand_from keys" -l workspace -d 'Operate on workspace-owned keys instead of your personal keys. Requires workspace ADMIN access for add/remove. Auto-detected when `RAILWAY_API_TOKEN` is a workspace-scoped token. Also accepted as a subcommand-level flag (e.g. `railway ssh keys add --workspace W`)' -r
complete -c railway -n "__fish_railway_using_subcommand ssh; and __fish_seen_subcommand_from keys" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand ssh; and __fish_seen_subcommand_from keys" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand ssh; and __fish_seen_subcommand_from keys" -f -a "list" -d 'List all registered SSH keys'
complete -c railway -n "__fish_railway_using_subcommand ssh; and __fish_seen_subcommand_from keys" -f -a "ls" -d 'List all registered SSH keys'
complete -c railway -n "__fish_railway_using_subcommand ssh; and __fish_seen_subcommand_from keys" -f -a "add" -d 'Add/register a local SSH key with Railway'
complete -c railway -n "__fish_railway_using_subcommand ssh; and __fish_seen_subcommand_from keys" -f -a "create" -d 'Add/register a local SSH key with Railway'
complete -c railway -n "__fish_railway_using_subcommand ssh; and __fish_seen_subcommand_from keys" -f -a "register" -d 'Add/register a local SSH key with Railway'
complete -c railway -n "__fish_railway_using_subcommand ssh; and __fish_seen_subcommand_from keys" -f -a "remove" -d 'Remove a registered SSH key'
complete -c railway -n "__fish_railway_using_subcommand ssh; and __fish_seen_subcommand_from keys" -f -a "rm" -d 'Remove a registered SSH key'
complete -c railway -n "__fish_railway_using_subcommand ssh; and __fish_seen_subcommand_from keys" -f -a "delete" -d 'Remove a registered SSH key'
complete -c railway -n "__fish_railway_using_subcommand ssh; and __fish_seen_subcommand_from keys" -f -a "github" -d 'Import SSH keys from your GitHub account'
complete -c railway -n "__fish_railway_using_subcommand ssh; and __fish_seen_subcommand_from keys" -f -a "import" -d 'Import SSH keys from your GitHub account'
complete -c railway -n "__fish_railway_using_subcommand ssh; and __fish_seen_subcommand_from keys" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand ssh; and __fish_seen_subcommand_from help" -f -a "config" -d 'Add, preview, or remove an OpenSSH config block for a service'
complete -c railway -n "__fish_railway_using_subcommand ssh; and __fish_seen_subcommand_from help" -f -a "keys" -d 'Manage SSH keys registered with Railway'
complete -c railway -n "__fish_railway_using_subcommand ssh; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand starship" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand starship" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand status" -s p -l project -d 'Project ID/name to inspect (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand status" -s e -l environment -d 'Environment to inspect for human-readable resource details' -r
complete -c railway -n "__fish_railway_using_subcommand status" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand status" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand status" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand telemetry_cmd; and not __fish_seen_subcommand_from enable on disable off status help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand telemetry_cmd; and not __fish_seen_subcommand_from enable on disable off status help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand telemetry_cmd; and not __fish_seen_subcommand_from enable on disable off status help" -f -a "enable" -d 'Enable telemetry data collection'
complete -c railway -n "__fish_railway_using_subcommand telemetry_cmd; and not __fish_seen_subcommand_from enable on disable off status help" -f -a "on" -d 'Enable telemetry data collection'
complete -c railway -n "__fish_railway_using_subcommand telemetry_cmd; and not __fish_seen_subcommand_from enable on disable off status help" -f -a "disable" -d 'Disable telemetry data collection'
complete -c railway -n "__fish_railway_using_subcommand telemetry_cmd; and not __fish_seen_subcommand_from enable on disable off status help" -f -a "off" -d 'Disable telemetry data collection'
complete -c railway -n "__fish_railway_using_subcommand telemetry_cmd; and not __fish_seen_subcommand_from enable on disable off status help" -f -a "status" -d 'Show current telemetry status'
complete -c railway -n "__fish_railway_using_subcommand telemetry_cmd; and not __fish_seen_subcommand_from enable on disable off status help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand telemetry_cmd; and __fish_seen_subcommand_from enable" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand telemetry_cmd; and __fish_seen_subcommand_from enable" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand telemetry_cmd; and __fish_seen_subcommand_from on" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand telemetry_cmd; and __fish_seen_subcommand_from on" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand telemetry_cmd; and __fish_seen_subcommand_from disable" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand telemetry_cmd; and __fish_seen_subcommand_from disable" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand telemetry_cmd; and __fish_seen_subcommand_from off" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand telemetry_cmd; and __fish_seen_subcommand_from off" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand telemetry_cmd; and __fish_seen_subcommand_from status" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand telemetry_cmd; and __fish_seen_subcommand_from status" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand telemetry_cmd; and __fish_seen_subcommand_from help" -f -a "enable" -d 'Enable telemetry data collection'
complete -c railway -n "__fish_railway_using_subcommand telemetry_cmd; and __fish_seen_subcommand_from help" -f -a "disable" -d 'Disable telemetry data collection'
complete -c railway -n "__fish_railway_using_subcommand telemetry_cmd; and __fish_seen_subcommand_from help" -f -a "status" -d 'Show current telemetry status'
complete -c railway -n "__fish_railway_using_subcommand telemetry_cmd; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand telemetry; and not __fish_seen_subcommand_from enable on disable off status help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand telemetry; and not __fish_seen_subcommand_from enable on disable off status help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand telemetry; and not __fish_seen_subcommand_from enable on disable off status help" -f -a "enable" -d 'Enable telemetry data collection'
complete -c railway -n "__fish_railway_using_subcommand telemetry; and not __fish_seen_subcommand_from enable on disable off status help" -f -a "on" -d 'Enable telemetry data collection'
complete -c railway -n "__fish_railway_using_subcommand telemetry; and not __fish_seen_subcommand_from enable on disable off status help" -f -a "disable" -d 'Disable telemetry data collection'
complete -c railway -n "__fish_railway_using_subcommand telemetry; and not __fish_seen_subcommand_from enable on disable off status help" -f -a "off" -d 'Disable telemetry data collection'
complete -c railway -n "__fish_railway_using_subcommand telemetry; and not __fish_seen_subcommand_from enable on disable off status help" -f -a "status" -d 'Show current telemetry status'
complete -c railway -n "__fish_railway_using_subcommand telemetry; and not __fish_seen_subcommand_from enable on disable off status help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand telemetry; and __fish_seen_subcommand_from enable" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand telemetry; and __fish_seen_subcommand_from enable" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand telemetry; and __fish_seen_subcommand_from on" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand telemetry; and __fish_seen_subcommand_from on" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand telemetry; and __fish_seen_subcommand_from disable" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand telemetry; and __fish_seen_subcommand_from disable" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand telemetry; and __fish_seen_subcommand_from off" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand telemetry; and __fish_seen_subcommand_from off" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand telemetry; and __fish_seen_subcommand_from status" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand telemetry; and __fish_seen_subcommand_from status" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand telemetry; and __fish_seen_subcommand_from help" -f -a "enable" -d 'Enable telemetry data collection'
complete -c railway -n "__fish_railway_using_subcommand telemetry; and __fish_seen_subcommand_from help" -f -a "disable" -d 'Disable telemetry data collection'
complete -c railway -n "__fish_railway_using_subcommand telemetry; and __fish_seen_subcommand_from help" -f -a "status" -d 'Show current telemetry status'
complete -c railway -n "__fish_railway_using_subcommand telemetry; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and not __fish_seen_subcommand_from list ls create add new status delete remove rm help" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and not __fish_seen_subcommand_from list ls create add new status delete remove rm help" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and not __fish_seen_subcommand_from list ls create add new status delete remove rm help" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and not __fish_seen_subcommand_from list ls create add new status delete remove rm help" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and not __fish_seen_subcommand_from list ls create add new status delete remove rm help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and not __fish_seen_subcommand_from list ls create add new status delete remove rm help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and not __fish_seen_subcommand_from list ls create add new status delete remove rm help" -f -a "list" -d 'List TCP proxies for a service'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and not __fish_seen_subcommand_from list ls create add new status delete remove rm help" -f -a "ls" -d 'List TCP proxies for a service'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and not __fish_seen_subcommand_from list ls create add new status delete remove rm help" -f -a "create" -d 'Create a TCP proxy for an application port'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and not __fish_seen_subcommand_from list ls create add new status delete remove rm help" -f -a "add" -d 'Create a TCP proxy for an application port'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and not __fish_seen_subcommand_from list ls create add new status delete remove rm help" -f -a "new" -d 'Create a TCP proxy for an application port'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and not __fish_seen_subcommand_from list ls create add new status delete remove rm help" -f -a "status" -d 'Show status for a TCP proxy'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and not __fish_seen_subcommand_from list ls create add new status delete remove rm help" -f -a "delete" -d 'Delete a TCP proxy'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and not __fish_seen_subcommand_from list ls create add new status delete remove rm help" -f -a "remove" -d 'Delete a TCP proxy'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and not __fish_seen_subcommand_from list ls create add new status delete remove rm help" -f -a "rm" -d 'Delete a TCP proxy'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and not __fish_seen_subcommand_from list ls create add new status delete remove rm help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from list" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from list" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from list" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from list" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from list" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from list" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from ls" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from ls" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from ls" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from ls" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from ls" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from ls" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from create" -l port -d 'Application port to expose through the TCP proxy' -r
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from create" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from create" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from create" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from create" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from create" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from create" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from add" -l port -d 'Application port to expose through the TCP proxy' -r
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from add" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from add" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from add" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from add" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from add" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from add" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from new" -l port -d 'Application port to expose through the TCP proxy' -r
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from new" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from new" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from new" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from new" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from new" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from new" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from status" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from status" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from status" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from status" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from status" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from status" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from delete" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from delete" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from delete" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from delete" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from delete" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from delete" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from delete" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from remove" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from remove" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from remove" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from remove" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from remove" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from remove" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from remove" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from rm" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from rm" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from rm" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from rm" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from rm" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from rm" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from rm" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from help" -f -a "list" -d 'List TCP proxies for a service'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from help" -f -a "create" -d 'Create a TCP proxy for an application port'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from help" -f -a "status" -d 'Show status for a TCP proxy'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from help" -f -a "delete" -d 'Delete a TCP proxy'
complete -c railway -n "__fish_railway_using_subcommand tcp-proxy; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand trace; and not __fish_seen_subcommand_from enable disable status list ls get show help" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand trace; and not __fish_seen_subcommand_from enable disable status list ls get show help" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand trace; and not __fish_seen_subcommand_from enable disable status list ls get show help" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand trace; and not __fish_seen_subcommand_from enable disable status list ls get show help" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand trace; and not __fish_seen_subcommand_from enable disable status list ls get show help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand trace; and not __fish_seen_subcommand_from enable disable status list ls get show help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand trace; and not __fish_seen_subcommand_from enable disable status list ls get show help" -f -a "enable" -d 'Turn tracing on for a service in the environment, or for every service with --all'
complete -c railway -n "__fish_railway_using_subcommand trace; and not __fish_seen_subcommand_from enable disable status list ls get show help" -f -a "disable" -d 'Turn tracing off for a service in the environment, or for every service with --all'
complete -c railway -n "__fish_railway_using_subcommand trace; and not __fish_seen_subcommand_from enable disable status list ls get show help" -f -a "status" -d 'Show tracing settings and when spans were last exported'
complete -c railway -n "__fish_railway_using_subcommand trace; and not __fish_seen_subcommand_from enable disable status list ls get show help" -f -a "list" -d 'List traces, newest first'
complete -c railway -n "__fish_railway_using_subcommand trace; and not __fish_seen_subcommand_from enable disable status list ls get show help" -f -a "ls" -d 'List traces, newest first'
complete -c railway -n "__fish_railway_using_subcommand trace; and not __fish_seen_subcommand_from enable disable status list ls get show help" -f -a "get" -d 'Show the spans of one trace as a tree'
complete -c railway -n "__fish_railway_using_subcommand trace; and not __fish_seen_subcommand_from enable disable status list ls get show help" -f -a "show" -d 'Show the spans of one trace as a tree'
complete -c railway -n "__fish_railway_using_subcommand trace; and not __fish_seen_subcommand_from enable disable status list ls get show help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from enable" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from enable" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from enable" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from enable" -l auto-instrument -d 'Also switch auto-instrumentation (eBPF/OBI) the same way'
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from enable" -s a -l all -d 'Change every service in the environment instead of one'
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from enable" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from enable" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from enable" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from disable" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from disable" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from disable" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from disable" -l auto-instrument -d 'Also switch auto-instrumentation (eBPF/OBI) the same way'
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from disable" -s a -l all -d 'Change every service in the environment instead of one'
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from disable" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from disable" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from disable" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from status" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from status" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from status" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from status" -s a -l all -d 'Show every service in the environment'
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from status" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from status" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from status" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from list" -s f -l filter -d 'Filter expression over spans, e.g. \'@status:error @http.route:/api/users @duration:>500\'' -r
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from list" -s S -l since -d 'Start of the time window: relative (30m, 2h, 1d) or ISO 8601' -r
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from list" -s U -l until -d 'End of the time window, same formats as --since (default: now)' -r
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from list" -s n -l limit -d 'Max traces to return (1 to 500)' -r
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from list" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from list" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from list" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from list" -s a -l all -d 'List traces of every service in the environment'
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from list" -l errors -d 'Only traces with an error span (adds @status:error to the filter)'
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from list" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from list" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from list" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from ls" -s f -l filter -d 'Filter expression over spans, e.g. \'@status:error @http.route:/api/users @duration:>500\'' -r
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from ls" -s S -l since -d 'Start of the time window: relative (30m, 2h, 1d) or ISO 8601' -r
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from ls" -s U -l until -d 'End of the time window, same formats as --since (default: now)' -r
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from ls" -s n -l limit -d 'Max traces to return (1 to 500)' -r
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from ls" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from ls" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from ls" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from ls" -s a -l all -d 'List traces of every service in the environment'
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from ls" -l errors -d 'Only traces with an error span (adds @status:error to the filter)'
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from ls" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from ls" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from ls" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from get" -l max-spans -d 'Max spans to return, oldest first (default 1000, max 2000)' -r
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from get" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from get" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from get" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from get" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from get" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from get" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from show" -l max-spans -d 'Max spans to return, oldest first (default 1000, max 2000)' -r
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from show" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from show" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from show" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from show" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from show" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from show" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from help" -f -a "enable" -d 'Turn tracing on for a service in the environment, or for every service with --all'
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from help" -f -a "disable" -d 'Turn tracing off for a service in the environment, or for every service with --all'
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from help" -f -a "status" -d 'Show tracing settings and when spans were last exported'
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from help" -f -a "list" -d 'List traces, newest first'
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from help" -f -a "get" -d 'Show the spans of one trace as a tree'
complete -c railway -n "__fish_railway_using_subcommand trace; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand traces; and not __fish_seen_subcommand_from enable disable status list ls get show help" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand traces; and not __fish_seen_subcommand_from enable disable status list ls get show help" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand traces; and not __fish_seen_subcommand_from enable disable status list ls get show help" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand traces; and not __fish_seen_subcommand_from enable disable status list ls get show help" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand traces; and not __fish_seen_subcommand_from enable disable status list ls get show help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand traces; and not __fish_seen_subcommand_from enable disable status list ls get show help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand traces; and not __fish_seen_subcommand_from enable disable status list ls get show help" -f -a "enable" -d 'Turn tracing on for a service in the environment, or for every service with --all'
complete -c railway -n "__fish_railway_using_subcommand traces; and not __fish_seen_subcommand_from enable disable status list ls get show help" -f -a "disable" -d 'Turn tracing off for a service in the environment, or for every service with --all'
complete -c railway -n "__fish_railway_using_subcommand traces; and not __fish_seen_subcommand_from enable disable status list ls get show help" -f -a "status" -d 'Show tracing settings and when spans were last exported'
complete -c railway -n "__fish_railway_using_subcommand traces; and not __fish_seen_subcommand_from enable disable status list ls get show help" -f -a "list" -d 'List traces, newest first'
complete -c railway -n "__fish_railway_using_subcommand traces; and not __fish_seen_subcommand_from enable disable status list ls get show help" -f -a "ls" -d 'List traces, newest first'
complete -c railway -n "__fish_railway_using_subcommand traces; and not __fish_seen_subcommand_from enable disable status list ls get show help" -f -a "get" -d 'Show the spans of one trace as a tree'
complete -c railway -n "__fish_railway_using_subcommand traces; and not __fish_seen_subcommand_from enable disable status list ls get show help" -f -a "show" -d 'Show the spans of one trace as a tree'
complete -c railway -n "__fish_railway_using_subcommand traces; and not __fish_seen_subcommand_from enable disable status list ls get show help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from enable" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from enable" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from enable" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from enable" -l auto-instrument -d 'Also switch auto-instrumentation (eBPF/OBI) the same way'
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from enable" -s a -l all -d 'Change every service in the environment instead of one'
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from enable" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from enable" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from enable" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from disable" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from disable" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from disable" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from disable" -l auto-instrument -d 'Also switch auto-instrumentation (eBPF/OBI) the same way'
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from disable" -s a -l all -d 'Change every service in the environment instead of one'
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from disable" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from disable" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from disable" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from status" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from status" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from status" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from status" -s a -l all -d 'Show every service in the environment'
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from status" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from status" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from status" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from list" -s f -l filter -d 'Filter expression over spans, e.g. \'@status:error @http.route:/api/users @duration:>500\'' -r
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from list" -s S -l since -d 'Start of the time window: relative (30m, 2h, 1d) or ISO 8601' -r
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from list" -s U -l until -d 'End of the time window, same formats as --since (default: now)' -r
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from list" -s n -l limit -d 'Max traces to return (1 to 500)' -r
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from list" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from list" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from list" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from list" -s a -l all -d 'List traces of every service in the environment'
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from list" -l errors -d 'Only traces with an error span (adds @status:error to the filter)'
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from list" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from list" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from list" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from ls" -s f -l filter -d 'Filter expression over spans, e.g. \'@status:error @http.route:/api/users @duration:>500\'' -r
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from ls" -s S -l since -d 'Start of the time window: relative (30m, 2h, 1d) or ISO 8601' -r
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from ls" -s U -l until -d 'End of the time window, same formats as --since (default: now)' -r
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from ls" -s n -l limit -d 'Max traces to return (1 to 500)' -r
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from ls" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from ls" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from ls" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from ls" -s a -l all -d 'List traces of every service in the environment'
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from ls" -l errors -d 'Only traces with an error span (adds @status:error to the filter)'
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from ls" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from ls" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from ls" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from get" -l max-spans -d 'Max spans to return, oldest first (default 1000, max 2000)' -r
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from get" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from get" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from get" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from get" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from get" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from get" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from show" -l max-spans -d 'Max spans to return, oldest first (default 1000, max 2000)' -r
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from show" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from show" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from show" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from show" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from show" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from show" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from help" -f -a "enable" -d 'Turn tracing on for a service in the environment, or for every service with --all'
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from help" -f -a "disable" -d 'Turn tracing off for a service in the environment, or for every service with --all'
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from help" -f -a "status" -d 'Show tracing settings and when spans were last exported'
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from help" -f -a "list" -d 'List traces, newest first'
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from help" -f -a "get" -d 'Show the spans of one trace as a tree'
complete -c railway -n "__fish_railway_using_subcommand traces; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand tracing; and not __fish_seen_subcommand_from enable disable status list ls get show help" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand tracing; and not __fish_seen_subcommand_from enable disable status list ls get show help" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand tracing; and not __fish_seen_subcommand_from enable disable status list ls get show help" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand tracing; and not __fish_seen_subcommand_from enable disable status list ls get show help" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand tracing; and not __fish_seen_subcommand_from enable disable status list ls get show help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand tracing; and not __fish_seen_subcommand_from enable disable status list ls get show help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand tracing; and not __fish_seen_subcommand_from enable disable status list ls get show help" -f -a "enable" -d 'Turn tracing on for a service in the environment, or for every service with --all'
complete -c railway -n "__fish_railway_using_subcommand tracing; and not __fish_seen_subcommand_from enable disable status list ls get show help" -f -a "disable" -d 'Turn tracing off for a service in the environment, or for every service with --all'
complete -c railway -n "__fish_railway_using_subcommand tracing; and not __fish_seen_subcommand_from enable disable status list ls get show help" -f -a "status" -d 'Show tracing settings and when spans were last exported'
complete -c railway -n "__fish_railway_using_subcommand tracing; and not __fish_seen_subcommand_from enable disable status list ls get show help" -f -a "list" -d 'List traces, newest first'
complete -c railway -n "__fish_railway_using_subcommand tracing; and not __fish_seen_subcommand_from enable disable status list ls get show help" -f -a "ls" -d 'List traces, newest first'
complete -c railway -n "__fish_railway_using_subcommand tracing; and not __fish_seen_subcommand_from enable disable status list ls get show help" -f -a "get" -d 'Show the spans of one trace as a tree'
complete -c railway -n "__fish_railway_using_subcommand tracing; and not __fish_seen_subcommand_from enable disable status list ls get show help" -f -a "show" -d 'Show the spans of one trace as a tree'
complete -c railway -n "__fish_railway_using_subcommand tracing; and not __fish_seen_subcommand_from enable disable status list ls get show help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from enable" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from enable" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from enable" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from enable" -l auto-instrument -d 'Also switch auto-instrumentation (eBPF/OBI) the same way'
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from enable" -s a -l all -d 'Change every service in the environment instead of one'
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from enable" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from enable" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from enable" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from disable" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from disable" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from disable" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from disable" -l auto-instrument -d 'Also switch auto-instrumentation (eBPF/OBI) the same way'
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from disable" -s a -l all -d 'Change every service in the environment instead of one'
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from disable" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from disable" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from disable" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from status" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from status" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from status" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from status" -s a -l all -d 'Show every service in the environment'
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from status" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from status" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from status" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from list" -s f -l filter -d 'Filter expression over spans, e.g. \'@status:error @http.route:/api/users @duration:>500\'' -r
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from list" -s S -l since -d 'Start of the time window: relative (30m, 2h, 1d) or ISO 8601' -r
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from list" -s U -l until -d 'End of the time window, same formats as --since (default: now)' -r
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from list" -s n -l limit -d 'Max traces to return (1 to 500)' -r
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from list" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from list" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from list" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from list" -s a -l all -d 'List traces of every service in the environment'
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from list" -l errors -d 'Only traces with an error span (adds @status:error to the filter)'
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from list" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from list" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from list" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from ls" -s f -l filter -d 'Filter expression over spans, e.g. \'@status:error @http.route:/api/users @duration:>500\'' -r
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from ls" -s S -l since -d 'Start of the time window: relative (30m, 2h, 1d) or ISO 8601' -r
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from ls" -s U -l until -d 'End of the time window, same formats as --since (default: now)' -r
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from ls" -s n -l limit -d 'Max traces to return (1 to 500)' -r
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from ls" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from ls" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from ls" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from ls" -s a -l all -d 'List traces of every service in the environment'
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from ls" -l errors -d 'Only traces with an error span (adds @status:error to the filter)'
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from ls" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from ls" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from ls" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from get" -l max-spans -d 'Max spans to return, oldest first (default 1000, max 2000)' -r
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from get" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from get" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from get" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from get" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from get" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from get" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from show" -l max-spans -d 'Max spans to return, oldest first (default 1000, max 2000)' -r
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from show" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from show" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from show" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from show" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from show" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from show" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from help" -f -a "enable" -d 'Turn tracing on for a service in the environment, or for every service with --all'
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from help" -f -a "disable" -d 'Turn tracing off for a service in the environment, or for every service with --all'
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from help" -f -a "status" -d 'Show tracing settings and when spans were last exported'
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from help" -f -a "list" -d 'List traces, newest first'
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from help" -f -a "get" -d 'Show the spans of one trace as a tree'
complete -c railway -n "__fish_railway_using_subcommand tracing; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand unlink" -s s -l service -d 'Unlink a service'
complete -c railway -n "__fish_railway_using_subcommand unlink" -s y -l yes -d 'Skip confirmation prompt'
complete -c railway -n "__fish_railway_using_subcommand unlink" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand unlink" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand unlink" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand up" -s s -l service -d 'Service to deploy to (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand up" -s e -l environment -d 'Environment to deploy to (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand up" -s p -l project -d 'Project ID to deploy to (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand up" -s w -l workspace -d 'Workspace to create a new project in (first-run / --new). Auto-selects if you only have one; otherwise prompts' -r
complete -c railway -n "__fish_railway_using_subcommand up" -l name -d 'Name for a newly created project (defaults to the current directory\'s name). Only used when creating a new project' -r
complete -c railway -n "__fish_railway_using_subcommand up" -s m -l message -d 'Message to attach to the deployment' -r
complete -c railway -n "__fish_railway_using_subcommand up" -s d -l detach -d 'Don\'t attach to the log stream — start the deploy and return immediately. Use --no-wait as the alternate name in scripted flows. Combine with -y for fully unattended runs'
complete -c railway -n "__fish_railway_using_subcommand up" -s y -l yes -d 'Accept all defaults — skip the auth confirm prompt for unauthed users and skip the project-name prompt when creating a new project from this directory. OAuth itself still needs a human (browser, or device code on SSH/headless); -y just removes the surrounding prompts'
complete -c railway -n "__fish_railway_using_subcommand up" -s c -l ci -d 'Stream build logs only, then exit (equivalent to setting $CI=true)'
complete -c railway -n "__fish_railway_using_subcommand up" -l new -d 'Create a NEW project + service from this directory and deploy it, even if one is already linked. Implied on a cold/unauthenticated first run, and for `-y` when nothing is linked'
complete -c railway -n "__fish_railway_using_subcommand up" -l no-gitignore -d 'Don\'t ignore paths from .gitignore'
complete -c railway -n "__fish_railway_using_subcommand up" -l path-as-root -d 'Use the path argument as the prefix for the archive instead of the project directory'
complete -c railway -n "__fish_railway_using_subcommand up" -l verbose -d 'Verbose output'
complete -c railway -n "__fish_railway_using_subcommand up" -l json -d 'Output logs in JSON format (implies CI mode behavior)'
complete -c railway -n "__fish_railway_using_subcommand up" -s h -l help -d 'Print help (see more with \'--help\')'
complete -c railway -n "__fish_railway_using_subcommand up" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand upgrade" -l check -d 'Check install method without upgrading'
complete -c railway -n "__fish_railway_using_subcommand upgrade" -l rollback -d 'Rollback to the previous version'
complete -c railway -n "__fish_railway_using_subcommand upgrade" -s y -l yes -d 'Run without interactive prompts (useful for agents/scripts)'
complete -c railway -n "__fish_railway_using_subcommand upgrade" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand upgrade" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand usage; and not __fish_seen_subcommand_from projects limit help" -l workspace -d 'Workspace name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand usage; and not __fish_seen_subcommand_from projects limit help" -l period -d 'Billing period: current, previous, or YYYY-MM' -r
complete -c railway -n "__fish_railway_using_subcommand usage; and not __fish_seen_subcommand_from projects limit help" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand usage; and not __fish_seen_subcommand_from projects limit help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand usage; and not __fish_seen_subcommand_from projects limit help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand usage; and not __fish_seen_subcommand_from projects limit help" -f -a "projects" -d 'Show usage by project'
complete -c railway -n "__fish_railway_using_subcommand usage; and not __fish_seen_subcommand_from projects limit help" -f -a "limit" -d 'Show or update usage limits'
complete -c railway -n "__fish_railway_using_subcommand usage; and not __fish_seen_subcommand_from projects limit help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand usage; and __fish_seen_subcommand_from projects" -l project -d 'Project name or ID for service-level usage' -r
complete -c railway -n "__fish_railway_using_subcommand usage; and __fish_seen_subcommand_from projects" -l period -d 'Billing period: current, previous, or YYYY-MM' -r
complete -c railway -n "__fish_railway_using_subcommand usage; and __fish_seen_subcommand_from projects" -l limit -d 'Maximum number of projects to return' -r
complete -c railway -n "__fish_railway_using_subcommand usage; and __fish_seen_subcommand_from projects" -l workspace -d 'Workspace name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand usage; and __fish_seen_subcommand_from projects" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand usage; and __fish_seen_subcommand_from projects" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand usage; and __fish_seen_subcommand_from projects" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand usage; and __fish_seen_subcommand_from limit" -l workspace -d 'Workspace name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand usage; and __fish_seen_subcommand_from limit" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand usage; and __fish_seen_subcommand_from limit" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand usage; and __fish_seen_subcommand_from limit" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand usage; and __fish_seen_subcommand_from limit" -f -a "status" -d 'Show usage limit status'
complete -c railway -n "__fish_railway_using_subcommand usage; and __fish_seen_subcommand_from limit" -f -a "set" -d 'Set usage limits'
complete -c railway -n "__fish_railway_using_subcommand usage; and __fish_seen_subcommand_from limit" -f -a "update" -d 'Update compute usage limits'
complete -c railway -n "__fish_railway_using_subcommand usage; and __fish_seen_subcommand_from limit" -f -a "remove" -d 'Remove compute usage limits'
complete -c railway -n "__fish_railway_using_subcommand usage; and __fish_seen_subcommand_from limit" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand usage; and __fish_seen_subcommand_from help" -f -a "projects" -d 'Show usage by project'
complete -c railway -n "__fish_railway_using_subcommand usage; and __fish_seen_subcommand_from help" -f -a "limit" -d 'Show or update usage limits'
complete -c railway -n "__fish_railway_using_subcommand usage; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand variable; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -s s -l service -d 'The service to show/set variables for' -r
complete -c railway -n "__fish_railway_using_subcommand variable; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -s e -l environment -d 'The environment to show/set variables for' -r
complete -c railway -n "__fish_railway_using_subcommand variable; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand variable; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -l set -d 'The "{key}={value}" environment variable pair to set the service variables (legacy, use \'variable set\' instead)' -r
complete -c railway -n "__fish_railway_using_subcommand variable; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -l set-from-stdin -d 'Set a variable with the value read from stdin (legacy, use \'variable set --stdin\' instead)' -r
complete -c railway -n "__fish_railway_using_subcommand variable; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -s k -l kv -d 'Show variables in KV format. This prints raw values'
complete -c railway -n "__fish_railway_using_subcommand variable; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -l json -d 'Output in JSON format. Variable list JSON includes raw values'
complete -c railway -n "__fish_railway_using_subcommand variable; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -l skip-deploys -d 'Skip triggering deploys when setting variables'
complete -c railway -n "__fish_railway_using_subcommand variable; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand variable; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand variable; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -f -a "list" -d 'List variables for a service'
complete -c railway -n "__fish_railway_using_subcommand variable; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -f -a "ls" -d 'List variables for a service'
complete -c railway -n "__fish_railway_using_subcommand variable; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -f -a "set" -d 'Set a variable'
complete -c railway -n "__fish_railway_using_subcommand variable; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -f -a "delete" -d 'Delete a variable'
complete -c railway -n "__fish_railway_using_subcommand variable; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -f -a "rm" -d 'Delete a variable'
complete -c railway -n "__fish_railway_using_subcommand variable; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -f -a "remove" -d 'Delete a variable'
complete -c railway -n "__fish_railway_using_subcommand variable; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -f -a "edit" -d 'Bulk-edit variables in $EDITOR, then confirm an IaC-style diff'
complete -c railway -n "__fish_railway_using_subcommand variable; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from list" -s s -l service -d 'The service to list variables for' -r
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from list" -s e -l environment -d 'The environment to list variables from' -r
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from list" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from list" -s k -l kv -d 'Show variables in KV format. This prints raw values'
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from list" -l json -d 'Output in JSON format. This includes raw values'
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from list" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from list" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from ls" -s s -l service -d 'The service to list variables for' -r
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from ls" -s e -l environment -d 'The environment to list variables from' -r
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from ls" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from ls" -s k -l kv -d 'Show variables in KV format. This prints raw values'
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from ls" -l json -d 'Output in JSON format. This includes raw values'
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from ls" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from ls" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from set" -s s -l service -d 'The service to set the variable for' -r
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from set" -s e -l environment -d 'The environment to set the variable in' -r
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from set" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from set" -l stdin -d 'Read the value from stdin instead of the command line (only with single KEY)'
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from set" -l skip-deploys -d 'Skip triggering deploys when setting the variable'
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from set" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from set" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from set" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from delete" -s s -l service -d 'The service to delete the variable from' -r
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from delete" -s e -l environment -d 'The environment to delete the variable from' -r
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from delete" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from delete" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from delete" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from delete" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from rm" -s s -l service -d 'The service to delete the variable from' -r
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from rm" -s e -l environment -d 'The environment to delete the variable from' -r
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from rm" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from rm" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from rm" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from rm" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from remove" -s s -l service -d 'The service to delete the variable from' -r
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from remove" -s e -l environment -d 'The environment to delete the variable from' -r
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from remove" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from remove" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from remove" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from remove" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from edit" -s s -l service -d 'The service to edit variables for' -r
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from edit" -s e -l environment -d 'The environment to edit variables in' -r
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from edit" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from edit" -s y -l yes -d 'Skip the confirmation prompt and apply the diff'
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from edit" -l skip-deploys -d 'Skip triggering deploys when applying variable changes'
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from edit" -l reveal -d 'Show plaintext values in the diff instead of redacting them'
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from edit" -l demo -d 'Offline prototype: edit fixture variables and print the would-be apply (no API)'
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from edit" -l confirm-destructive -d 'Allow destructive deletes in non-interactive or agent sessions'
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from edit" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from edit" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from help" -f -a "list" -d 'List variables for a service'
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from help" -f -a "set" -d 'Set a variable'
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from help" -f -a "delete" -d 'Delete a variable'
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from help" -f -a "edit" -d 'Bulk-edit variables in $EDITOR, then confirm an IaC-style diff'
complete -c railway -n "__fish_railway_using_subcommand variable; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand variables; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -s s -l service -d 'The service to show/set variables for' -r
complete -c railway -n "__fish_railway_using_subcommand variables; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -s e -l environment -d 'The environment to show/set variables for' -r
complete -c railway -n "__fish_railway_using_subcommand variables; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand variables; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -l set -d 'The "{key}={value}" environment variable pair to set the service variables (legacy, use \'variable set\' instead)' -r
complete -c railway -n "__fish_railway_using_subcommand variables; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -l set-from-stdin -d 'Set a variable with the value read from stdin (legacy, use \'variable set --stdin\' instead)' -r
complete -c railway -n "__fish_railway_using_subcommand variables; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -s k -l kv -d 'Show variables in KV format. This prints raw values'
complete -c railway -n "__fish_railway_using_subcommand variables; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -l json -d 'Output in JSON format. Variable list JSON includes raw values'
complete -c railway -n "__fish_railway_using_subcommand variables; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -l skip-deploys -d 'Skip triggering deploys when setting variables'
complete -c railway -n "__fish_railway_using_subcommand variables; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand variables; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand variables; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -f -a "list" -d 'List variables for a service'
complete -c railway -n "__fish_railway_using_subcommand variables; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -f -a "ls" -d 'List variables for a service'
complete -c railway -n "__fish_railway_using_subcommand variables; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -f -a "set" -d 'Set a variable'
complete -c railway -n "__fish_railway_using_subcommand variables; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -f -a "delete" -d 'Delete a variable'
complete -c railway -n "__fish_railway_using_subcommand variables; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -f -a "rm" -d 'Delete a variable'
complete -c railway -n "__fish_railway_using_subcommand variables; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -f -a "remove" -d 'Delete a variable'
complete -c railway -n "__fish_railway_using_subcommand variables; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -f -a "edit" -d 'Bulk-edit variables in $EDITOR, then confirm an IaC-style diff'
complete -c railway -n "__fish_railway_using_subcommand variables; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from list" -s s -l service -d 'The service to list variables for' -r
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from list" -s e -l environment -d 'The environment to list variables from' -r
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from list" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from list" -s k -l kv -d 'Show variables in KV format. This prints raw values'
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from list" -l json -d 'Output in JSON format. This includes raw values'
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from list" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from list" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from ls" -s s -l service -d 'The service to list variables for' -r
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from ls" -s e -l environment -d 'The environment to list variables from' -r
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from ls" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from ls" -s k -l kv -d 'Show variables in KV format. This prints raw values'
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from ls" -l json -d 'Output in JSON format. This includes raw values'
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from ls" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from ls" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from set" -s s -l service -d 'The service to set the variable for' -r
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from set" -s e -l environment -d 'The environment to set the variable in' -r
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from set" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from set" -l stdin -d 'Read the value from stdin instead of the command line (only with single KEY)'
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from set" -l skip-deploys -d 'Skip triggering deploys when setting the variable'
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from set" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from set" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from set" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from delete" -s s -l service -d 'The service to delete the variable from' -r
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from delete" -s e -l environment -d 'The environment to delete the variable from' -r
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from delete" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from delete" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from delete" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from delete" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from rm" -s s -l service -d 'The service to delete the variable from' -r
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from rm" -s e -l environment -d 'The environment to delete the variable from' -r
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from rm" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from rm" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from rm" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from rm" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from remove" -s s -l service -d 'The service to delete the variable from' -r
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from remove" -s e -l environment -d 'The environment to delete the variable from' -r
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from remove" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from remove" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from remove" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from remove" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from edit" -s s -l service -d 'The service to edit variables for' -r
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from edit" -s e -l environment -d 'The environment to edit variables in' -r
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from edit" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from edit" -s y -l yes -d 'Skip the confirmation prompt and apply the diff'
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from edit" -l skip-deploys -d 'Skip triggering deploys when applying variable changes'
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from edit" -l reveal -d 'Show plaintext values in the diff instead of redacting them'
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from edit" -l demo -d 'Offline prototype: edit fixture variables and print the would-be apply (no API)'
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from edit" -l confirm-destructive -d 'Allow destructive deletes in non-interactive or agent sessions'
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from edit" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from edit" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from help" -f -a "list" -d 'List variables for a service'
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from help" -f -a "set" -d 'Set a variable'
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from help" -f -a "delete" -d 'Delete a variable'
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from help" -f -a "edit" -d 'Bulk-edit variables in $EDITOR, then confirm an IaC-style diff'
complete -c railway -n "__fish_railway_using_subcommand variables; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand vars; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -s s -l service -d 'The service to show/set variables for' -r
complete -c railway -n "__fish_railway_using_subcommand vars; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -s e -l environment -d 'The environment to show/set variables for' -r
complete -c railway -n "__fish_railway_using_subcommand vars; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand vars; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -l set -d 'The "{key}={value}" environment variable pair to set the service variables (legacy, use \'variable set\' instead)' -r
complete -c railway -n "__fish_railway_using_subcommand vars; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -l set-from-stdin -d 'Set a variable with the value read from stdin (legacy, use \'variable set --stdin\' instead)' -r
complete -c railway -n "__fish_railway_using_subcommand vars; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -s k -l kv -d 'Show variables in KV format. This prints raw values'
complete -c railway -n "__fish_railway_using_subcommand vars; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -l json -d 'Output in JSON format. Variable list JSON includes raw values'
complete -c railway -n "__fish_railway_using_subcommand vars; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -l skip-deploys -d 'Skip triggering deploys when setting variables'
complete -c railway -n "__fish_railway_using_subcommand vars; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand vars; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand vars; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -f -a "list" -d 'List variables for a service'
complete -c railway -n "__fish_railway_using_subcommand vars; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -f -a "ls" -d 'List variables for a service'
complete -c railway -n "__fish_railway_using_subcommand vars; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -f -a "set" -d 'Set a variable'
complete -c railway -n "__fish_railway_using_subcommand vars; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -f -a "delete" -d 'Delete a variable'
complete -c railway -n "__fish_railway_using_subcommand vars; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -f -a "rm" -d 'Delete a variable'
complete -c railway -n "__fish_railway_using_subcommand vars; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -f -a "remove" -d 'Delete a variable'
complete -c railway -n "__fish_railway_using_subcommand vars; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -f -a "edit" -d 'Bulk-edit variables in $EDITOR, then confirm an IaC-style diff'
complete -c railway -n "__fish_railway_using_subcommand vars; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from list" -s s -l service -d 'The service to list variables for' -r
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from list" -s e -l environment -d 'The environment to list variables from' -r
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from list" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from list" -s k -l kv -d 'Show variables in KV format. This prints raw values'
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from list" -l json -d 'Output in JSON format. This includes raw values'
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from list" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from list" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from ls" -s s -l service -d 'The service to list variables for' -r
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from ls" -s e -l environment -d 'The environment to list variables from' -r
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from ls" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from ls" -s k -l kv -d 'Show variables in KV format. This prints raw values'
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from ls" -l json -d 'Output in JSON format. This includes raw values'
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from ls" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from ls" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from set" -s s -l service -d 'The service to set the variable for' -r
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from set" -s e -l environment -d 'The environment to set the variable in' -r
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from set" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from set" -l stdin -d 'Read the value from stdin instead of the command line (only with single KEY)'
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from set" -l skip-deploys -d 'Skip triggering deploys when setting the variable'
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from set" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from set" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from set" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from delete" -s s -l service -d 'The service to delete the variable from' -r
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from delete" -s e -l environment -d 'The environment to delete the variable from' -r
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from delete" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from delete" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from delete" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from delete" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from rm" -s s -l service -d 'The service to delete the variable from' -r
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from rm" -s e -l environment -d 'The environment to delete the variable from' -r
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from rm" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from rm" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from rm" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from rm" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from remove" -s s -l service -d 'The service to delete the variable from' -r
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from remove" -s e -l environment -d 'The environment to delete the variable from' -r
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from remove" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from remove" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from remove" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from remove" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from edit" -s s -l service -d 'The service to edit variables for' -r
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from edit" -s e -l environment -d 'The environment to edit variables in' -r
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from edit" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from edit" -s y -l yes -d 'Skip the confirmation prompt and apply the diff'
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from edit" -l skip-deploys -d 'Skip triggering deploys when applying variable changes'
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from edit" -l reveal -d 'Show plaintext values in the diff instead of redacting them'
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from edit" -l demo -d 'Offline prototype: edit fixture variables and print the would-be apply (no API)'
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from edit" -l confirm-destructive -d 'Allow destructive deletes in non-interactive or agent sessions'
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from edit" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from edit" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from help" -f -a "list" -d 'List variables for a service'
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from help" -f -a "set" -d 'Set a variable'
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from help" -f -a "delete" -d 'Delete a variable'
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from help" -f -a "edit" -d 'Bulk-edit variables in $EDITOR, then confirm an IaC-style diff'
complete -c railway -n "__fish_railway_using_subcommand vars; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand var; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -s s -l service -d 'The service to show/set variables for' -r
complete -c railway -n "__fish_railway_using_subcommand var; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -s e -l environment -d 'The environment to show/set variables for' -r
complete -c railway -n "__fish_railway_using_subcommand var; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand var; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -l set -d 'The "{key}={value}" environment variable pair to set the service variables (legacy, use \'variable set\' instead)' -r
complete -c railway -n "__fish_railway_using_subcommand var; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -l set-from-stdin -d 'Set a variable with the value read from stdin (legacy, use \'variable set --stdin\' instead)' -r
complete -c railway -n "__fish_railway_using_subcommand var; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -s k -l kv -d 'Show variables in KV format. This prints raw values'
complete -c railway -n "__fish_railway_using_subcommand var; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -l json -d 'Output in JSON format. Variable list JSON includes raw values'
complete -c railway -n "__fish_railway_using_subcommand var; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -l skip-deploys -d 'Skip triggering deploys when setting variables'
complete -c railway -n "__fish_railway_using_subcommand var; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand var; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand var; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -f -a "list" -d 'List variables for a service'
complete -c railway -n "__fish_railway_using_subcommand var; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -f -a "ls" -d 'List variables for a service'
complete -c railway -n "__fish_railway_using_subcommand var; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -f -a "set" -d 'Set a variable'
complete -c railway -n "__fish_railway_using_subcommand var; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -f -a "delete" -d 'Delete a variable'
complete -c railway -n "__fish_railway_using_subcommand var; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -f -a "rm" -d 'Delete a variable'
complete -c railway -n "__fish_railway_using_subcommand var; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -f -a "remove" -d 'Delete a variable'
complete -c railway -n "__fish_railway_using_subcommand var; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -f -a "edit" -d 'Bulk-edit variables in $EDITOR, then confirm an IaC-style diff'
complete -c railway -n "__fish_railway_using_subcommand var; and not __fish_seen_subcommand_from list ls set delete rm remove edit help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from list" -s s -l service -d 'The service to list variables for' -r
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from list" -s e -l environment -d 'The environment to list variables from' -r
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from list" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from list" -s k -l kv -d 'Show variables in KV format. This prints raw values'
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from list" -l json -d 'Output in JSON format. This includes raw values'
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from list" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from list" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from ls" -s s -l service -d 'The service to list variables for' -r
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from ls" -s e -l environment -d 'The environment to list variables from' -r
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from ls" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from ls" -s k -l kv -d 'Show variables in KV format. This prints raw values'
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from ls" -l json -d 'Output in JSON format. This includes raw values'
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from ls" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from ls" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from set" -s s -l service -d 'The service to set the variable for' -r
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from set" -s e -l environment -d 'The environment to set the variable in' -r
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from set" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from set" -l stdin -d 'Read the value from stdin instead of the command line (only with single KEY)'
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from set" -l skip-deploys -d 'Skip triggering deploys when setting the variable'
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from set" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from set" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from set" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from delete" -s s -l service -d 'The service to delete the variable from' -r
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from delete" -s e -l environment -d 'The environment to delete the variable from' -r
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from delete" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from delete" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from delete" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from delete" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from rm" -s s -l service -d 'The service to delete the variable from' -r
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from rm" -s e -l environment -d 'The environment to delete the variable from' -r
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from rm" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from rm" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from rm" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from rm" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from remove" -s s -l service -d 'The service to delete the variable from' -r
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from remove" -s e -l environment -d 'The environment to delete the variable from' -r
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from remove" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from remove" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from remove" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from remove" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from edit" -s s -l service -d 'The service to edit variables for' -r
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from edit" -s e -l environment -d 'The environment to edit variables in' -r
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from edit" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from edit" -s y -l yes -d 'Skip the confirmation prompt and apply the diff'
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from edit" -l skip-deploys -d 'Skip triggering deploys when applying variable changes'
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from edit" -l reveal -d 'Show plaintext values in the diff instead of redacting them'
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from edit" -l demo -d 'Offline prototype: edit fixture variables and print the would-be apply (no API)'
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from edit" -l confirm-destructive -d 'Allow destructive deletes in non-interactive or agent sessions'
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from edit" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from edit" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from help" -f -a "list" -d 'List variables for a service'
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from help" -f -a "set" -d 'Set a variable'
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from help" -f -a "delete" -d 'Delete a variable'
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from help" -f -a "edit" -d 'Bulk-edit variables in $EDITOR, then confirm an IaC-style diff'
complete -c railway -n "__fish_railway_using_subcommand var; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand waf; and not __fish_seen_subcommand_from under-attack help" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand waf; and not __fish_seen_subcommand_from under-attack help" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand waf; and not __fish_seen_subcommand_from under-attack help" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand waf; and not __fish_seen_subcommand_from under-attack help" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand waf; and not __fish_seen_subcommand_from under-attack help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand waf; and not __fish_seen_subcommand_from under-attack help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand waf; and not __fish_seen_subcommand_from under-attack help" -f -a "under-attack" -d 'Manage Under Attack Mode'
complete -c railway -n "__fish_railway_using_subcommand waf; and not __fish_seen_subcommand_from under-attack help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand waf; and __fish_seen_subcommand_from under-attack" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand waf; and __fish_seen_subcommand_from under-attack" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand waf; and __fish_seen_subcommand_from under-attack" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand waf; and __fish_seen_subcommand_from under-attack" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand waf; and __fish_seen_subcommand_from under-attack" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand waf; and __fish_seen_subcommand_from under-attack" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand waf; and __fish_seen_subcommand_from under-attack" -f -a "status" -d 'Show Under Attack Mode status'
complete -c railway -n "__fish_railway_using_subcommand waf; and __fish_seen_subcommand_from under-attack" -f -a "enable" -d 'Enable Under Attack Mode'
complete -c railway -n "__fish_railway_using_subcommand waf; and __fish_seen_subcommand_from under-attack" -f -a "disable" -d 'Disable Under Attack Mode'
complete -c railway -n "__fish_railway_using_subcommand waf; and __fish_seen_subcommand_from under-attack" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand waf; and __fish_seen_subcommand_from help" -f -a "under-attack" -d 'Manage Under Attack Mode'
complete -c railway -n "__fish_railway_using_subcommand waf; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand whoami" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand whoami" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand whoami" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand redeploy" -s s -l service -d 'The service ID/name to redeploy from' -r
complete -c railway -n "__fish_railway_using_subcommand redeploy" -s e -l environment -d 'Environment to redeploy in (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand redeploy" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand redeploy" -l commit -d 'Deploy a specific commit from the connected repository once, without pinning it' -r
complete -c railway -n "__fish_railway_using_subcommand redeploy" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand redeploy" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand redeploy" -l from-source -d 'Pull and deploy the latest commit or image from the configured source, instead of redeploying the existing deployment'
complete -c railway -n "__fish_railway_using_subcommand redeploy" -s h -l help -d 'Print help (see more with \'--help\')'
complete -c railway -n "__fish_railway_using_subcommand redeploy" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand redis; and not __fish_seen_subcommand_from ha history help" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand redis; and not __fish_seen_subcommand_from ha history help" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand redis; and not __fish_seen_subcommand_from ha history help" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand redis; and not __fish_seen_subcommand_from ha history help" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand redis; and not __fish_seen_subcommand_from ha history help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand redis; and not __fish_seen_subcommand_from ha history help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand redis; and not __fish_seen_subcommand_from ha history help" -f -a "ha" -d 'Manage high-availability clustering'
complete -c railway -n "__fish_railway_using_subcommand redis; and not __fish_seen_subcommand_from ha history help" -f -a "history" -d 'Show the local audit trail of Redis operations'
complete -c railway -n "__fish_railway_using_subcommand redis; and not __fish_seen_subcommand_from ha history help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand redis; and __fish_seen_subcommand_from ha" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand redis; and __fish_seen_subcommand_from ha" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand redis; and __fish_seen_subcommand_from ha" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand redis; and __fish_seen_subcommand_from ha" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand redis; and __fish_seen_subcommand_from ha" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand redis; and __fish_seen_subcommand_from ha" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand redis; and __fish_seen_subcommand_from ha" -f -a "status" -d 'Show HA cluster status'
complete -c railway -n "__fish_railway_using_subcommand redis; and __fish_seen_subcommand_from ha" -f -a "convert" -d 'Convert a standalone service into an HA cluster'
complete -c railway -n "__fish_railway_using_subcommand redis; and __fish_seen_subcommand_from ha" -f -a "revert" -d 'Revert an HA cluster back to a standalone service'
complete -c railway -n "__fish_railway_using_subcommand redis; and __fish_seen_subcommand_from ha" -f -a "scale" -d 'Scale cluster replicas, coordinators, or edge nodes'
complete -c railway -n "__fish_railway_using_subcommand redis; and __fish_seen_subcommand_from ha" -f -a "switchover" -d 'Promote a replica to primary (brief downtime)'
complete -c railway -n "__fish_railway_using_subcommand redis; and __fish_seen_subcommand_from ha" -f -a "promote" -d 'Promote a replica to primary (brief downtime)'
complete -c railway -n "__fish_railway_using_subcommand redis; and __fish_seen_subcommand_from ha" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand redis; and __fish_seen_subcommand_from history" -l limit -d 'Maximum entries to show (newest last)' -r
complete -c railway -n "__fish_railway_using_subcommand redis; and __fish_seen_subcommand_from history" -s s -l service -d 'Service name or ID (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand redis; and __fish_seen_subcommand_from history" -s e -l environment -d 'Environment to use (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand redis; and __fish_seen_subcommand_from history" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand redis; and __fish_seen_subcommand_from history" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand redis; and __fish_seen_subcommand_from history" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand redis; and __fish_seen_subcommand_from history" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand redis; and __fish_seen_subcommand_from help" -f -a "ha" -d 'Manage high-availability clustering'
complete -c railway -n "__fish_railway_using_subcommand redis; and __fish_seen_subcommand_from help" -f -a "history" -d 'Show the local audit trail of Redis operations'
complete -c railway -n "__fish_railway_using_subcommand redis; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand restart" -s s -l service -d 'The service ID/name to restart' -r
complete -c railway -n "__fish_railway_using_subcommand restart" -s e -l environment -d 'Environment to restart in (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand restart" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand restart" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand restart" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand restart" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand restart" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand scale" -s s -l service -d 'The service to scale (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand scale" -s e -l environment -d 'The environment the service is in (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand scale" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand scale" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand scale" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand scale" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand functions; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -s e -l environment -d 'Environment ID/name' -r
complete -c railway -n "__fish_railway_using_subcommand functions; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand functions; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand functions; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "list" -d 'List functions'
complete -c railway -n "__fish_railway_using_subcommand functions; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "ls" -d 'List functions'
complete -c railway -n "__fish_railway_using_subcommand functions; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "new" -d 'Add a new function'
complete -c railway -n "__fish_railway_using_subcommand functions; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "create" -d 'Add a new function'
complete -c railway -n "__fish_railway_using_subcommand functions; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "add" -d 'Add a new function'
complete -c railway -n "__fish_railway_using_subcommand functions; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "delete" -d 'Delete a function'
complete -c railway -n "__fish_railway_using_subcommand functions; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "remove" -d 'Delete a function'
complete -c railway -n "__fish_railway_using_subcommand functions; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "rm" -d 'Delete a function'
complete -c railway -n "__fish_railway_using_subcommand functions; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "push" -d 'Push a new change to the function'
complete -c railway -n "__fish_railway_using_subcommand functions; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "up" -d 'Push a new change to the function'
complete -c railway -n "__fish_railway_using_subcommand functions; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "deploy" -d 'Push a new change to the function'
complete -c railway -n "__fish_railway_using_subcommand functions; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "pull" -d 'Pull changes from the linked function remotely'
complete -c railway -n "__fish_railway_using_subcommand functions; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "link" -d 'Link a function manually'
complete -c railway -n "__fish_railway_using_subcommand functions; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from list" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from list" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from ls" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from ls" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from new" -s p -l path -d 'The path to the function locally' -r -F
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from new" -s n -l name -d 'The name of the function' -r
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from new" -s c -l cron -d 'Cron schedule to run the function' -r
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from new" -l http -d 'Generate a domain' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from new" -s s -l serverless -d 'Serverless (a.k.a sleeping)' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from new" -s w -l watch -d 'Watch for changes of the file and deploy upon save' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from new" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from new" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from create" -s p -l path -d 'The path to the function locally' -r -F
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from create" -s n -l name -d 'The name of the function' -r
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from create" -s c -l cron -d 'Cron schedule to run the function' -r
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from create" -l http -d 'Generate a domain' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from create" -s s -l serverless -d 'Serverless (a.k.a sleeping)' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from create" -s w -l watch -d 'Watch for changes of the file and deploy upon save' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from create" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from create" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from add" -s p -l path -d 'The path to the function locally' -r -F
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from add" -s n -l name -d 'The name of the function' -r
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from add" -s c -l cron -d 'Cron schedule to run the function' -r
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from add" -l http -d 'Generate a domain' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from add" -s s -l serverless -d 'Serverless (a.k.a sleeping)' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from add" -s w -l watch -d 'Watch for changes of the file and deploy upon save' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from add" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from add" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from delete" -s f -l function -d 'The ID/name of the function you wish to delete' -r
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from delete" -s y -l yes -d 'Skip confirmation for deleting' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from delete" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from delete" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from delete" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from remove" -s f -l function -d 'The ID/name of the function you wish to delete' -r
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from remove" -s y -l yes -d 'Skip confirmation for deleting' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from remove" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from remove" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from remove" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from rm" -s f -l function -d 'The ID/name of the function you wish to delete' -r
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from rm" -s y -l yes -d 'Skip confirmation for deleting' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from rm" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from rm" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from rm" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from push" -s p -l path -d 'The path to the function' -r -F
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from push" -s w -l watch -d 'Watch for changes of the file and deploy upon save' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from push" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from push" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from up" -s p -l path -d 'The path to the function' -r -F
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from up" -s w -l watch -d 'Watch for changes of the file and deploy upon save' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from up" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from up" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from deploy" -s p -l path -d 'The path to the function' -r -F
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from deploy" -s w -l watch -d 'Watch for changes of the file and deploy upon save' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from deploy" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from deploy" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from pull" -s p -l path -d 'The path to the function' -r -F
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from pull" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from pull" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from link" -s p -l path -d 'The path to the file' -r -F
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from link" -s f -l function -d 'The ID/name of the function you wish to link to' -r
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from link" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from link" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from help" -f -a "list" -d 'List functions'
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from help" -f -a "new" -d 'Add a new function'
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from help" -f -a "delete" -d 'Delete a function'
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from help" -f -a "push" -d 'Push a new change to the function'
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from help" -f -a "pull" -d 'Pull changes from the linked function remotely'
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from help" -f -a "link" -d 'Link a function manually'
complete -c railway -n "__fish_railway_using_subcommand functions; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand function; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -s e -l environment -d 'Environment ID/name' -r
complete -c railway -n "__fish_railway_using_subcommand function; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand function; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand function; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "list" -d 'List functions'
complete -c railway -n "__fish_railway_using_subcommand function; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "ls" -d 'List functions'
complete -c railway -n "__fish_railway_using_subcommand function; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "new" -d 'Add a new function'
complete -c railway -n "__fish_railway_using_subcommand function; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "create" -d 'Add a new function'
complete -c railway -n "__fish_railway_using_subcommand function; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "add" -d 'Add a new function'
complete -c railway -n "__fish_railway_using_subcommand function; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "delete" -d 'Delete a function'
complete -c railway -n "__fish_railway_using_subcommand function; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "remove" -d 'Delete a function'
complete -c railway -n "__fish_railway_using_subcommand function; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "rm" -d 'Delete a function'
complete -c railway -n "__fish_railway_using_subcommand function; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "push" -d 'Push a new change to the function'
complete -c railway -n "__fish_railway_using_subcommand function; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "up" -d 'Push a new change to the function'
complete -c railway -n "__fish_railway_using_subcommand function; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "deploy" -d 'Push a new change to the function'
complete -c railway -n "__fish_railway_using_subcommand function; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "pull" -d 'Pull changes from the linked function remotely'
complete -c railway -n "__fish_railway_using_subcommand function; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "link" -d 'Link a function manually'
complete -c railway -n "__fish_railway_using_subcommand function; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from list" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from list" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from ls" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from ls" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from new" -s p -l path -d 'The path to the function locally' -r -F
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from new" -s n -l name -d 'The name of the function' -r
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from new" -s c -l cron -d 'Cron schedule to run the function' -r
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from new" -l http -d 'Generate a domain' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from new" -s s -l serverless -d 'Serverless (a.k.a sleeping)' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from new" -s w -l watch -d 'Watch for changes of the file and deploy upon save' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from new" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from new" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from create" -s p -l path -d 'The path to the function locally' -r -F
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from create" -s n -l name -d 'The name of the function' -r
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from create" -s c -l cron -d 'Cron schedule to run the function' -r
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from create" -l http -d 'Generate a domain' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from create" -s s -l serverless -d 'Serverless (a.k.a sleeping)' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from create" -s w -l watch -d 'Watch for changes of the file and deploy upon save' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from create" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from create" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from add" -s p -l path -d 'The path to the function locally' -r -F
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from add" -s n -l name -d 'The name of the function' -r
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from add" -s c -l cron -d 'Cron schedule to run the function' -r
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from add" -l http -d 'Generate a domain' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from add" -s s -l serverless -d 'Serverless (a.k.a sleeping)' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from add" -s w -l watch -d 'Watch for changes of the file and deploy upon save' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from add" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from add" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from delete" -s f -l function -d 'The ID/name of the function you wish to delete' -r
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from delete" -s y -l yes -d 'Skip confirmation for deleting' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from delete" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from delete" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from delete" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from remove" -s f -l function -d 'The ID/name of the function you wish to delete' -r
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from remove" -s y -l yes -d 'Skip confirmation for deleting' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from remove" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from remove" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from remove" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from rm" -s f -l function -d 'The ID/name of the function you wish to delete' -r
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from rm" -s y -l yes -d 'Skip confirmation for deleting' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from rm" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from rm" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from rm" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from push" -s p -l path -d 'The path to the function' -r -F
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from push" -s w -l watch -d 'Watch for changes of the file and deploy upon save' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from push" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from push" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from up" -s p -l path -d 'The path to the function' -r -F
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from up" -s w -l watch -d 'Watch for changes of the file and deploy upon save' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from up" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from up" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from deploy" -s p -l path -d 'The path to the function' -r -F
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from deploy" -s w -l watch -d 'Watch for changes of the file and deploy upon save' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from deploy" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from deploy" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from pull" -s p -l path -d 'The path to the function' -r -F
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from pull" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from pull" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from link" -s p -l path -d 'The path to the file' -r -F
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from link" -s f -l function -d 'The ID/name of the function you wish to link to' -r
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from link" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from link" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from help" -f -a "list" -d 'List functions'
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from help" -f -a "new" -d 'Add a new function'
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from help" -f -a "delete" -d 'Delete a function'
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from help" -f -a "push" -d 'Push a new change to the function'
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from help" -f -a "pull" -d 'Pull changes from the linked function remotely'
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from help" -f -a "link" -d 'Link a function manually'
complete -c railway -n "__fish_railway_using_subcommand function; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand func; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -s e -l environment -d 'Environment ID/name' -r
complete -c railway -n "__fish_railway_using_subcommand func; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand func; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand func; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "list" -d 'List functions'
complete -c railway -n "__fish_railway_using_subcommand func; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "ls" -d 'List functions'
complete -c railway -n "__fish_railway_using_subcommand func; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "new" -d 'Add a new function'
complete -c railway -n "__fish_railway_using_subcommand func; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "create" -d 'Add a new function'
complete -c railway -n "__fish_railway_using_subcommand func; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "add" -d 'Add a new function'
complete -c railway -n "__fish_railway_using_subcommand func; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "delete" -d 'Delete a function'
complete -c railway -n "__fish_railway_using_subcommand func; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "remove" -d 'Delete a function'
complete -c railway -n "__fish_railway_using_subcommand func; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "rm" -d 'Delete a function'
complete -c railway -n "__fish_railway_using_subcommand func; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "push" -d 'Push a new change to the function'
complete -c railway -n "__fish_railway_using_subcommand func; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "up" -d 'Push a new change to the function'
complete -c railway -n "__fish_railway_using_subcommand func; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "deploy" -d 'Push a new change to the function'
complete -c railway -n "__fish_railway_using_subcommand func; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "pull" -d 'Pull changes from the linked function remotely'
complete -c railway -n "__fish_railway_using_subcommand func; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "link" -d 'Link a function manually'
complete -c railway -n "__fish_railway_using_subcommand func; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from list" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from list" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from ls" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from ls" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from new" -s p -l path -d 'The path to the function locally' -r -F
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from new" -s n -l name -d 'The name of the function' -r
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from new" -s c -l cron -d 'Cron schedule to run the function' -r
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from new" -l http -d 'Generate a domain' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from new" -s s -l serverless -d 'Serverless (a.k.a sleeping)' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from new" -s w -l watch -d 'Watch for changes of the file and deploy upon save' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from new" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from new" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from create" -s p -l path -d 'The path to the function locally' -r -F
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from create" -s n -l name -d 'The name of the function' -r
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from create" -s c -l cron -d 'Cron schedule to run the function' -r
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from create" -l http -d 'Generate a domain' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from create" -s s -l serverless -d 'Serverless (a.k.a sleeping)' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from create" -s w -l watch -d 'Watch for changes of the file and deploy upon save' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from create" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from create" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from add" -s p -l path -d 'The path to the function locally' -r -F
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from add" -s n -l name -d 'The name of the function' -r
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from add" -s c -l cron -d 'Cron schedule to run the function' -r
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from add" -l http -d 'Generate a domain' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from add" -s s -l serverless -d 'Serverless (a.k.a sleeping)' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from add" -s w -l watch -d 'Watch for changes of the file and deploy upon save' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from add" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from add" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from delete" -s f -l function -d 'The ID/name of the function you wish to delete' -r
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from delete" -s y -l yes -d 'Skip confirmation for deleting' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from delete" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from delete" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from delete" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from remove" -s f -l function -d 'The ID/name of the function you wish to delete' -r
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from remove" -s y -l yes -d 'Skip confirmation for deleting' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from remove" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from remove" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from remove" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from rm" -s f -l function -d 'The ID/name of the function you wish to delete' -r
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from rm" -s y -l yes -d 'Skip confirmation for deleting' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from rm" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from rm" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from rm" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from push" -s p -l path -d 'The path to the function' -r -F
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from push" -s w -l watch -d 'Watch for changes of the file and deploy upon save' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from push" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from push" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from up" -s p -l path -d 'The path to the function' -r -F
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from up" -s w -l watch -d 'Watch for changes of the file and deploy upon save' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from up" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from up" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from deploy" -s p -l path -d 'The path to the function' -r -F
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from deploy" -s w -l watch -d 'Watch for changes of the file and deploy upon save' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from deploy" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from deploy" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from pull" -s p -l path -d 'The path to the function' -r -F
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from pull" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from pull" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from link" -s p -l path -d 'The path to the file' -r -F
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from link" -s f -l function -d 'The ID/name of the function you wish to link to' -r
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from link" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from link" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from help" -f -a "list" -d 'List functions'
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from help" -f -a "new" -d 'Add a new function'
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from help" -f -a "delete" -d 'Delete a function'
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from help" -f -a "push" -d 'Push a new change to the function'
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from help" -f -a "pull" -d 'Pull changes from the linked function remotely'
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from help" -f -a "link" -d 'Link a function manually'
complete -c railway -n "__fish_railway_using_subcommand func; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand fn; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -s e -l environment -d 'Environment ID/name' -r
complete -c railway -n "__fish_railway_using_subcommand fn; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand fn; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand fn; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "list" -d 'List functions'
complete -c railway -n "__fish_railway_using_subcommand fn; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "ls" -d 'List functions'
complete -c railway -n "__fish_railway_using_subcommand fn; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "new" -d 'Add a new function'
complete -c railway -n "__fish_railway_using_subcommand fn; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "create" -d 'Add a new function'
complete -c railway -n "__fish_railway_using_subcommand fn; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "add" -d 'Add a new function'
complete -c railway -n "__fish_railway_using_subcommand fn; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "delete" -d 'Delete a function'
complete -c railway -n "__fish_railway_using_subcommand fn; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "remove" -d 'Delete a function'
complete -c railway -n "__fish_railway_using_subcommand fn; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "rm" -d 'Delete a function'
complete -c railway -n "__fish_railway_using_subcommand fn; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "push" -d 'Push a new change to the function'
complete -c railway -n "__fish_railway_using_subcommand fn; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "up" -d 'Push a new change to the function'
complete -c railway -n "__fish_railway_using_subcommand fn; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "deploy" -d 'Push a new change to the function'
complete -c railway -n "__fish_railway_using_subcommand fn; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "pull" -d 'Pull changes from the linked function remotely'
complete -c railway -n "__fish_railway_using_subcommand fn; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "link" -d 'Link a function manually'
complete -c railway -n "__fish_railway_using_subcommand fn; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from list" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from list" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from ls" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from ls" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from new" -s p -l path -d 'The path to the function locally' -r -F
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from new" -s n -l name -d 'The name of the function' -r
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from new" -s c -l cron -d 'Cron schedule to run the function' -r
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from new" -l http -d 'Generate a domain' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from new" -s s -l serverless -d 'Serverless (a.k.a sleeping)' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from new" -s w -l watch -d 'Watch for changes of the file and deploy upon save' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from new" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from new" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from create" -s p -l path -d 'The path to the function locally' -r -F
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from create" -s n -l name -d 'The name of the function' -r
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from create" -s c -l cron -d 'Cron schedule to run the function' -r
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from create" -l http -d 'Generate a domain' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from create" -s s -l serverless -d 'Serverless (a.k.a sleeping)' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from create" -s w -l watch -d 'Watch for changes of the file and deploy upon save' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from create" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from create" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from add" -s p -l path -d 'The path to the function locally' -r -F
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from add" -s n -l name -d 'The name of the function' -r
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from add" -s c -l cron -d 'Cron schedule to run the function' -r
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from add" -l http -d 'Generate a domain' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from add" -s s -l serverless -d 'Serverless (a.k.a sleeping)' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from add" -s w -l watch -d 'Watch for changes of the file and deploy upon save' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from add" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from add" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from delete" -s f -l function -d 'The ID/name of the function you wish to delete' -r
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from delete" -s y -l yes -d 'Skip confirmation for deleting' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from delete" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from delete" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from delete" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from remove" -s f -l function -d 'The ID/name of the function you wish to delete' -r
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from remove" -s y -l yes -d 'Skip confirmation for deleting' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from remove" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from remove" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from remove" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from rm" -s f -l function -d 'The ID/name of the function you wish to delete' -r
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from rm" -s y -l yes -d 'Skip confirmation for deleting' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from rm" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from rm" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from rm" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from push" -s p -l path -d 'The path to the function' -r -F
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from push" -s w -l watch -d 'Watch for changes of the file and deploy upon save' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from push" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from push" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from up" -s p -l path -d 'The path to the function' -r -F
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from up" -s w -l watch -d 'Watch for changes of the file and deploy upon save' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from up" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from up" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from deploy" -s p -l path -d 'The path to the function' -r -F
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from deploy" -s w -l watch -d 'Watch for changes of the file and deploy upon save' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from deploy" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from deploy" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from pull" -s p -l path -d 'The path to the function' -r -F
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from pull" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from pull" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from link" -s p -l path -d 'The path to the file' -r -F
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from link" -s f -l function -d 'The ID/name of the function you wish to link to' -r
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from link" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from link" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from help" -f -a "list" -d 'List functions'
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from help" -f -a "new" -d 'Add a new function'
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from help" -f -a "delete" -d 'Delete a function'
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from help" -f -a "push" -d 'Push a new change to the function'
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from help" -f -a "pull" -d 'Pull changes from the linked function remotely'
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from help" -f -a "link" -d 'Link a function manually'
complete -c railway -n "__fish_railway_using_subcommand fn; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand funcs; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -s e -l environment -d 'Environment ID/name' -r
complete -c railway -n "__fish_railway_using_subcommand funcs; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand funcs; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand funcs; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "list" -d 'List functions'
complete -c railway -n "__fish_railway_using_subcommand funcs; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "ls" -d 'List functions'
complete -c railway -n "__fish_railway_using_subcommand funcs; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "new" -d 'Add a new function'
complete -c railway -n "__fish_railway_using_subcommand funcs; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "create" -d 'Add a new function'
complete -c railway -n "__fish_railway_using_subcommand funcs; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "add" -d 'Add a new function'
complete -c railway -n "__fish_railway_using_subcommand funcs; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "delete" -d 'Delete a function'
complete -c railway -n "__fish_railway_using_subcommand funcs; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "remove" -d 'Delete a function'
complete -c railway -n "__fish_railway_using_subcommand funcs; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "rm" -d 'Delete a function'
complete -c railway -n "__fish_railway_using_subcommand funcs; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "push" -d 'Push a new change to the function'
complete -c railway -n "__fish_railway_using_subcommand funcs; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "up" -d 'Push a new change to the function'
complete -c railway -n "__fish_railway_using_subcommand funcs; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "deploy" -d 'Push a new change to the function'
complete -c railway -n "__fish_railway_using_subcommand funcs; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "pull" -d 'Pull changes from the linked function remotely'
complete -c railway -n "__fish_railway_using_subcommand funcs; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "link" -d 'Link a function manually'
complete -c railway -n "__fish_railway_using_subcommand funcs; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from list" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from list" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from ls" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from ls" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from new" -s p -l path -d 'The path to the function locally' -r -F
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from new" -s n -l name -d 'The name of the function' -r
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from new" -s c -l cron -d 'Cron schedule to run the function' -r
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from new" -l http -d 'Generate a domain' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from new" -s s -l serverless -d 'Serverless (a.k.a sleeping)' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from new" -s w -l watch -d 'Watch for changes of the file and deploy upon save' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from new" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from new" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from create" -s p -l path -d 'The path to the function locally' -r -F
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from create" -s n -l name -d 'The name of the function' -r
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from create" -s c -l cron -d 'Cron schedule to run the function' -r
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from create" -l http -d 'Generate a domain' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from create" -s s -l serverless -d 'Serverless (a.k.a sleeping)' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from create" -s w -l watch -d 'Watch for changes of the file and deploy upon save' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from create" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from create" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from add" -s p -l path -d 'The path to the function locally' -r -F
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from add" -s n -l name -d 'The name of the function' -r
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from add" -s c -l cron -d 'Cron schedule to run the function' -r
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from add" -l http -d 'Generate a domain' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from add" -s s -l serverless -d 'Serverless (a.k.a sleeping)' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from add" -s w -l watch -d 'Watch for changes of the file and deploy upon save' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from add" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from add" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from delete" -s f -l function -d 'The ID/name of the function you wish to delete' -r
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from delete" -s y -l yes -d 'Skip confirmation for deleting' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from delete" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from delete" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from delete" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from remove" -s f -l function -d 'The ID/name of the function you wish to delete' -r
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from remove" -s y -l yes -d 'Skip confirmation for deleting' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from remove" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from remove" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from remove" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from rm" -s f -l function -d 'The ID/name of the function you wish to delete' -r
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from rm" -s y -l yes -d 'Skip confirmation for deleting' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from rm" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from rm" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from rm" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from push" -s p -l path -d 'The path to the function' -r -F
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from push" -s w -l watch -d 'Watch for changes of the file and deploy upon save' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from push" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from push" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from up" -s p -l path -d 'The path to the function' -r -F
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from up" -s w -l watch -d 'Watch for changes of the file and deploy upon save' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from up" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from up" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from deploy" -s p -l path -d 'The path to the function' -r -F
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from deploy" -s w -l watch -d 'Watch for changes of the file and deploy upon save' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from deploy" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from deploy" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from pull" -s p -l path -d 'The path to the function' -r -F
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from pull" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from pull" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from link" -s p -l path -d 'The path to the file' -r -F
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from link" -s f -l function -d 'The ID/name of the function you wish to link to' -r
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from link" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from link" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from help" -f -a "list" -d 'List functions'
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from help" -f -a "new" -d 'Add a new function'
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from help" -f -a "delete" -d 'Delete a function'
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from help" -f -a "push" -d 'Push a new change to the function'
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from help" -f -a "pull" -d 'Pull changes from the linked function remotely'
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from help" -f -a "link" -d 'Link a function manually'
complete -c railway -n "__fish_railway_using_subcommand funcs; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand fns; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -s e -l environment -d 'Environment ID/name' -r
complete -c railway -n "__fish_railway_using_subcommand fns; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand fns; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand fns; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "list" -d 'List functions'
complete -c railway -n "__fish_railway_using_subcommand fns; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "ls" -d 'List functions'
complete -c railway -n "__fish_railway_using_subcommand fns; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "new" -d 'Add a new function'
complete -c railway -n "__fish_railway_using_subcommand fns; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "create" -d 'Add a new function'
complete -c railway -n "__fish_railway_using_subcommand fns; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "add" -d 'Add a new function'
complete -c railway -n "__fish_railway_using_subcommand fns; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "delete" -d 'Delete a function'
complete -c railway -n "__fish_railway_using_subcommand fns; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "remove" -d 'Delete a function'
complete -c railway -n "__fish_railway_using_subcommand fns; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "rm" -d 'Delete a function'
complete -c railway -n "__fish_railway_using_subcommand fns; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "push" -d 'Push a new change to the function'
complete -c railway -n "__fish_railway_using_subcommand fns; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "up" -d 'Push a new change to the function'
complete -c railway -n "__fish_railway_using_subcommand fns; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "deploy" -d 'Push a new change to the function'
complete -c railway -n "__fish_railway_using_subcommand fns; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "pull" -d 'Pull changes from the linked function remotely'
complete -c railway -n "__fish_railway_using_subcommand fns; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "link" -d 'Link a function manually'
complete -c railway -n "__fish_railway_using_subcommand fns; and not __fish_seen_subcommand_from list ls new create add delete remove rm push up deploy pull link help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from list" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from list" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from ls" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from ls" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from new" -s p -l path -d 'The path to the function locally' -r -F
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from new" -s n -l name -d 'The name of the function' -r
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from new" -s c -l cron -d 'Cron schedule to run the function' -r
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from new" -l http -d 'Generate a domain' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from new" -s s -l serverless -d 'Serverless (a.k.a sleeping)' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from new" -s w -l watch -d 'Watch for changes of the file and deploy upon save' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from new" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from new" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from create" -s p -l path -d 'The path to the function locally' -r -F
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from create" -s n -l name -d 'The name of the function' -r
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from create" -s c -l cron -d 'Cron schedule to run the function' -r
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from create" -l http -d 'Generate a domain' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from create" -s s -l serverless -d 'Serverless (a.k.a sleeping)' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from create" -s w -l watch -d 'Watch for changes of the file and deploy upon save' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from create" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from create" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from add" -s p -l path -d 'The path to the function locally' -r -F
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from add" -s n -l name -d 'The name of the function' -r
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from add" -s c -l cron -d 'Cron schedule to run the function' -r
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from add" -l http -d 'Generate a domain' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from add" -s s -l serverless -d 'Serverless (a.k.a sleeping)' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from add" -s w -l watch -d 'Watch for changes of the file and deploy upon save' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from add" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from add" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from delete" -s f -l function -d 'The ID/name of the function you wish to delete' -r
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from delete" -s y -l yes -d 'Skip confirmation for deleting' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from delete" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from delete" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from delete" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from remove" -s f -l function -d 'The ID/name of the function you wish to delete' -r
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from remove" -s y -l yes -d 'Skip confirmation for deleting' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from remove" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from remove" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from remove" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from rm" -s f -l function -d 'The ID/name of the function you wish to delete' -r
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from rm" -s y -l yes -d 'Skip confirmation for deleting' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from rm" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from rm" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from rm" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from push" -s p -l path -d 'The path to the function' -r -F
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from push" -s w -l watch -d 'Watch for changes of the file and deploy upon save' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from push" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from push" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from up" -s p -l path -d 'The path to the function' -r -F
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from up" -s w -l watch -d 'Watch for changes of the file and deploy upon save' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from up" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from up" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from deploy" -s p -l path -d 'The path to the function' -r -F
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from deploy" -s w -l watch -d 'Watch for changes of the file and deploy upon save' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from deploy" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from deploy" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from pull" -s p -l path -d 'The path to the function' -r -F
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from pull" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from pull" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from link" -s p -l path -d 'The path to the file' -r -F
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from link" -s f -l function -d 'The ID/name of the function you wish to link to' -r
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from link" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from link" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from help" -f -a "list" -d 'List functions'
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from help" -f -a "new" -d 'Add a new function'
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from help" -f -a "delete" -d 'Delete a function'
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from help" -f -a "push" -d 'Push a new change to the function'
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from help" -f -a "pull" -d 'Pull changes from the linked function remotely'
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from help" -f -a "link" -d 'Link a function manually'
complete -c railway -n "__fish_railway_using_subcommand fns; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand list" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand list" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand list" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand ls" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand ls" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand ls" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand delete" -s p -l project -d 'The project ID or name to delete' -r
complete -c railway -n "__fish_railway_using_subcommand delete" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand delete" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand delete" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand delete" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand delete" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand rm" -s p -l project -d 'The project ID or name to delete' -r
complete -c railway -n "__fish_railway_using_subcommand rm" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand rm" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand rm" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand rm" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand rm" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand remove" -s p -l project -d 'The project ID or name to delete' -r
complete -c railway -n "__fish_railway_using_subcommand remove" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand remove" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand remove" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand remove" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand remove" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand project; and not __fish_seen_subcommand_from list ls link delete rm remove help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand project; and not __fish_seen_subcommand_from list ls link delete rm remove help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand project; and not __fish_seen_subcommand_from list ls link delete rm remove help" -f -a "list" -d 'List all projects in your Railway account'
complete -c railway -n "__fish_railway_using_subcommand project; and not __fish_seen_subcommand_from list ls link delete rm remove help" -f -a "ls" -d 'List all projects in your Railway account'
complete -c railway -n "__fish_railway_using_subcommand project; and not __fish_seen_subcommand_from list ls link delete rm remove help" -f -a "link" -d 'Link a project to the current directory'
complete -c railway -n "__fish_railway_using_subcommand project; and not __fish_seen_subcommand_from list ls link delete rm remove help" -f -a "delete" -d 'Delete a project'
complete -c railway -n "__fish_railway_using_subcommand project; and not __fish_seen_subcommand_from list ls link delete rm remove help" -f -a "rm" -d 'Delete a project'
complete -c railway -n "__fish_railway_using_subcommand project; and not __fish_seen_subcommand_from list ls link delete rm remove help" -f -a "remove" -d 'Delete a project'
complete -c railway -n "__fish_railway_using_subcommand project; and not __fish_seen_subcommand_from list ls link delete rm remove help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand project; and __fish_seen_subcommand_from list" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand project; and __fish_seen_subcommand_from list" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand project; and __fish_seen_subcommand_from list" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand project; and __fish_seen_subcommand_from ls" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand project; and __fish_seen_subcommand_from ls" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand project; and __fish_seen_subcommand_from ls" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand project; and __fish_seen_subcommand_from link" -s e -l environment -d 'Environment to link to' -r
complete -c railway -n "__fish_railway_using_subcommand project; and __fish_seen_subcommand_from link" -s p -l project -d 'Project to link to' -r
complete -c railway -n "__fish_railway_using_subcommand project; and __fish_seen_subcommand_from link" -s s -l service -d 'The service to link to' -r
complete -c railway -n "__fish_railway_using_subcommand project; and __fish_seen_subcommand_from link" -s t -l team -d 'The team to link to (deprecated: use --workspace instead)' -r
complete -c railway -n "__fish_railway_using_subcommand project; and __fish_seen_subcommand_from link" -s w -l workspace -d 'The workspace to link to' -r
complete -c railway -n "__fish_railway_using_subcommand project; and __fish_seen_subcommand_from link" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand project; and __fish_seen_subcommand_from link" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand project; and __fish_seen_subcommand_from link" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand project; and __fish_seen_subcommand_from delete" -s p -l project -d 'The project ID or name to delete' -r
complete -c railway -n "__fish_railway_using_subcommand project; and __fish_seen_subcommand_from delete" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand project; and __fish_seen_subcommand_from delete" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand project; and __fish_seen_subcommand_from delete" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand project; and __fish_seen_subcommand_from delete" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand project; and __fish_seen_subcommand_from delete" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand project; and __fish_seen_subcommand_from rm" -s p -l project -d 'The project ID or name to delete' -r
complete -c railway -n "__fish_railway_using_subcommand project; and __fish_seen_subcommand_from rm" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand project; and __fish_seen_subcommand_from rm" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand project; and __fish_seen_subcommand_from rm" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand project; and __fish_seen_subcommand_from rm" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand project; and __fish_seen_subcommand_from rm" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand project; and __fish_seen_subcommand_from remove" -s p -l project -d 'The project ID or name to delete' -r
complete -c railway -n "__fish_railway_using_subcommand project; and __fish_seen_subcommand_from remove" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand project; and __fish_seen_subcommand_from remove" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand project; and __fish_seen_subcommand_from remove" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand project; and __fish_seen_subcommand_from remove" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand project; and __fish_seen_subcommand_from remove" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand project; and __fish_seen_subcommand_from help" -f -a "list" -d 'List all projects in your Railway account'
complete -c railway -n "__fish_railway_using_subcommand project; and __fish_seen_subcommand_from help" -f -a "link" -d 'Link a project to the current directory'
complete -c railway -n "__fish_railway_using_subcommand project; and __fish_seen_subcommand_from help" -f -a "delete" -d 'Delete a project'
complete -c railway -n "__fish_railway_using_subcommand project; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand projects; and not __fish_seen_subcommand_from list ls link delete rm remove help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand projects; and not __fish_seen_subcommand_from list ls link delete rm remove help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand projects; and not __fish_seen_subcommand_from list ls link delete rm remove help" -f -a "list" -d 'List all projects in your Railway account'
complete -c railway -n "__fish_railway_using_subcommand projects; and not __fish_seen_subcommand_from list ls link delete rm remove help" -f -a "ls" -d 'List all projects in your Railway account'
complete -c railway -n "__fish_railway_using_subcommand projects; and not __fish_seen_subcommand_from list ls link delete rm remove help" -f -a "link" -d 'Link a project to the current directory'
complete -c railway -n "__fish_railway_using_subcommand projects; and not __fish_seen_subcommand_from list ls link delete rm remove help" -f -a "delete" -d 'Delete a project'
complete -c railway -n "__fish_railway_using_subcommand projects; and not __fish_seen_subcommand_from list ls link delete rm remove help" -f -a "rm" -d 'Delete a project'
complete -c railway -n "__fish_railway_using_subcommand projects; and not __fish_seen_subcommand_from list ls link delete rm remove help" -f -a "remove" -d 'Delete a project'
complete -c railway -n "__fish_railway_using_subcommand projects; and not __fish_seen_subcommand_from list ls link delete rm remove help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand projects; and __fish_seen_subcommand_from list" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand projects; and __fish_seen_subcommand_from list" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand projects; and __fish_seen_subcommand_from list" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand projects; and __fish_seen_subcommand_from ls" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand projects; and __fish_seen_subcommand_from ls" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand projects; and __fish_seen_subcommand_from ls" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand projects; and __fish_seen_subcommand_from link" -s e -l environment -d 'Environment to link to' -r
complete -c railway -n "__fish_railway_using_subcommand projects; and __fish_seen_subcommand_from link" -s p -l project -d 'Project to link to' -r
complete -c railway -n "__fish_railway_using_subcommand projects; and __fish_seen_subcommand_from link" -s s -l service -d 'The service to link to' -r
complete -c railway -n "__fish_railway_using_subcommand projects; and __fish_seen_subcommand_from link" -s t -l team -d 'The team to link to (deprecated: use --workspace instead)' -r
complete -c railway -n "__fish_railway_using_subcommand projects; and __fish_seen_subcommand_from link" -s w -l workspace -d 'The workspace to link to' -r
complete -c railway -n "__fish_railway_using_subcommand projects; and __fish_seen_subcommand_from link" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand projects; and __fish_seen_subcommand_from link" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand projects; and __fish_seen_subcommand_from link" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand projects; and __fish_seen_subcommand_from delete" -s p -l project -d 'The project ID or name to delete' -r
complete -c railway -n "__fish_railway_using_subcommand projects; and __fish_seen_subcommand_from delete" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand projects; and __fish_seen_subcommand_from delete" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand projects; and __fish_seen_subcommand_from delete" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand projects; and __fish_seen_subcommand_from delete" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand projects; and __fish_seen_subcommand_from delete" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand projects; and __fish_seen_subcommand_from rm" -s p -l project -d 'The project ID or name to delete' -r
complete -c railway -n "__fish_railway_using_subcommand projects; and __fish_seen_subcommand_from rm" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand projects; and __fish_seen_subcommand_from rm" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand projects; and __fish_seen_subcommand_from rm" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand projects; and __fish_seen_subcommand_from rm" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand projects; and __fish_seen_subcommand_from rm" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand projects; and __fish_seen_subcommand_from remove" -s p -l project -d 'The project ID or name to delete' -r
complete -c railway -n "__fish_railway_using_subcommand projects; and __fish_seen_subcommand_from remove" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand projects; and __fish_seen_subcommand_from remove" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand projects; and __fish_seen_subcommand_from remove" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand projects; and __fish_seen_subcommand_from remove" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand projects; and __fish_seen_subcommand_from remove" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand projects; and __fish_seen_subcommand_from help" -f -a "list" -d 'List all projects in your Railway account'
complete -c railway -n "__fish_railway_using_subcommand projects; and __fish_seen_subcommand_from help" -f -a "link" -d 'Link a project to the current directory'
complete -c railway -n "__fish_railway_using_subcommand projects; and __fish_seen_subcommand_from help" -f -a "delete" -d 'Delete a project'
complete -c railway -n "__fish_railway_using_subcommand projects; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand bucket; and not __fish_seen_subcommand_from list ls create add new delete remove rm info show get credentials creds rename mv help" -s b -l bucket -d 'Bucket name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand bucket; and not __fish_seen_subcommand_from list ls create add new delete remove rm info show get credentials creds rename mv help" -s e -l environment -d 'Environment name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand bucket; and not __fish_seen_subcommand_from list ls create add new delete remove rm info show get credentials creds rename mv help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand bucket; and not __fish_seen_subcommand_from list ls create add new delete remove rm info show get credentials creds rename mv help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand bucket; and not __fish_seen_subcommand_from list ls create add new delete remove rm info show get credentials creds rename mv help" -f -a "list" -d 'List buckets'
complete -c railway -n "__fish_railway_using_subcommand bucket; and not __fish_seen_subcommand_from list ls create add new delete remove rm info show get credentials creds rename mv help" -f -a "ls" -d 'List buckets'
complete -c railway -n "__fish_railway_using_subcommand bucket; and not __fish_seen_subcommand_from list ls create add new delete remove rm info show get credentials creds rename mv help" -f -a "create" -d 'Create a new bucket'
complete -c railway -n "__fish_railway_using_subcommand bucket; and not __fish_seen_subcommand_from list ls create add new delete remove rm info show get credentials creds rename mv help" -f -a "add" -d 'Create a new bucket'
complete -c railway -n "__fish_railway_using_subcommand bucket; and not __fish_seen_subcommand_from list ls create add new delete remove rm info show get credentials creds rename mv help" -f -a "new" -d 'Create a new bucket'
complete -c railway -n "__fish_railway_using_subcommand bucket; and not __fish_seen_subcommand_from list ls create add new delete remove rm info show get credentials creds rename mv help" -f -a "delete" -d 'Delete a bucket'
complete -c railway -n "__fish_railway_using_subcommand bucket; and not __fish_seen_subcommand_from list ls create add new delete remove rm info show get credentials creds rename mv help" -f -a "remove" -d 'Delete a bucket'
complete -c railway -n "__fish_railway_using_subcommand bucket; and not __fish_seen_subcommand_from list ls create add new delete remove rm info show get credentials creds rename mv help" -f -a "rm" -d 'Delete a bucket'
complete -c railway -n "__fish_railway_using_subcommand bucket; and not __fish_seen_subcommand_from list ls create add new delete remove rm info show get credentials creds rename mv help" -f -a "info" -d 'Show bucket details'
complete -c railway -n "__fish_railway_using_subcommand bucket; and not __fish_seen_subcommand_from list ls create add new delete remove rm info show get credentials creds rename mv help" -f -a "show" -d 'Show bucket details'
complete -c railway -n "__fish_railway_using_subcommand bucket; and not __fish_seen_subcommand_from list ls create add new delete remove rm info show get credentials creds rename mv help" -f -a "get" -d 'Show bucket details'
complete -c railway -n "__fish_railway_using_subcommand bucket; and not __fish_seen_subcommand_from list ls create add new delete remove rm info show get credentials creds rename mv help" -f -a "credentials" -d 'Show or reset S3-compatible credentials'
complete -c railway -n "__fish_railway_using_subcommand bucket; and not __fish_seen_subcommand_from list ls create add new delete remove rm info show get credentials creds rename mv help" -f -a "creds" -d 'Show or reset S3-compatible credentials'
complete -c railway -n "__fish_railway_using_subcommand bucket; and not __fish_seen_subcommand_from list ls create add new delete remove rm info show get credentials creds rename mv help" -f -a "rename" -d 'Rename a bucket'
complete -c railway -n "__fish_railway_using_subcommand bucket; and not __fish_seen_subcommand_from list ls create add new delete remove rm info show get credentials creds rename mv help" -f -a "mv" -d 'Rename a bucket'
complete -c railway -n "__fish_railway_using_subcommand bucket; and not __fish_seen_subcommand_from list ls create add new delete remove rm info show get credentials creds rename mv help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from list" -s b -l bucket -d 'Bucket name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from list" -s e -l environment -d 'Environment name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from list" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from list" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from list" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from ls" -s b -l bucket -d 'Bucket name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from ls" -s e -l environment -d 'Environment name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from ls" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from ls" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from ls" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from create" -s r -l region -d 'Bucket region: sjc (US West), iad (US East), ams (EU West), sin (Asia Pacific)' -r
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from create" -s b -l bucket -d 'Bucket name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from create" -s e -l environment -d 'Environment name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from create" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from create" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from create" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from add" -s r -l region -d 'Bucket region: sjc (US West), iad (US East), ams (EU West), sin (Asia Pacific)' -r
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from add" -s b -l bucket -d 'Bucket name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from add" -s e -l environment -d 'Environment name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from add" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from add" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from add" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from new" -s r -l region -d 'Bucket region: sjc (US West), iad (US East), ams (EU West), sin (Asia Pacific)' -r
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from new" -s b -l bucket -d 'Bucket name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from new" -s e -l environment -d 'Environment name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from new" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from new" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from new" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from delete" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from delete" -s b -l bucket -d 'Bucket name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from delete" -s e -l environment -d 'Environment name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from delete" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from delete" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from delete" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from delete" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from remove" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from remove" -s b -l bucket -d 'Bucket name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from remove" -s e -l environment -d 'Environment name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from remove" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from remove" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from remove" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from remove" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from rm" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from rm" -s b -l bucket -d 'Bucket name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from rm" -s e -l environment -d 'Environment name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from rm" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from rm" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from rm" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from rm" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from info" -s b -l bucket -d 'Bucket name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from info" -s e -l environment -d 'Environment name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from info" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from info" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from info" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from show" -s b -l bucket -d 'Bucket name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from show" -s e -l environment -d 'Environment name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from show" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from show" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from show" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from get" -s b -l bucket -d 'Bucket name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from get" -s e -l environment -d 'Environment name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from get" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from get" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from get" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from credentials" -l 2fa-code -d '2FA code for verification when resetting credentials' -r
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from credentials" -s b -l bucket -d 'Bucket name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from credentials" -s e -l environment -d 'Environment name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from credentials" -l reset -d 'Reset S3 credentials'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from credentials" -s y -l yes -d 'Skip confirmation dialog when resetting credentials'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from credentials" -l json -d 'Output in JSON format. This includes access keys and secret keys'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from credentials" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from credentials" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from creds" -l 2fa-code -d '2FA code for verification when resetting credentials' -r
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from creds" -s b -l bucket -d 'Bucket name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from creds" -s e -l environment -d 'Environment name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from creds" -l reset -d 'Reset S3 credentials'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from creds" -s y -l yes -d 'Skip confirmation dialog when resetting credentials'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from creds" -l json -d 'Output in JSON format. This includes access keys and secret keys'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from creds" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from creds" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from rename" -s n -l name -d 'New bucket name' -r
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from rename" -s b -l bucket -d 'Bucket name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from rename" -s e -l environment -d 'Environment name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from rename" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from rename" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from rename" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from mv" -s n -l name -d 'New bucket name' -r
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from mv" -s b -l bucket -d 'Bucket name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from mv" -s e -l environment -d 'Environment name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from mv" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from mv" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from mv" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from help" -f -a "list" -d 'List buckets'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from help" -f -a "create" -d 'Create a new bucket'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from help" -f -a "delete" -d 'Delete a bucket'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from help" -f -a "info" -d 'Show bucket details'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from help" -f -a "credentials" -d 'Show or reset S3-compatible credentials'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from help" -f -a "rename" -d 'Rename a bucket'
complete -c railway -n "__fish_railway_using_subcommand bucket; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand buckets; and not __fish_seen_subcommand_from list ls create add new delete remove rm info show get credentials creds rename mv help" -s b -l bucket -d 'Bucket name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand buckets; and not __fish_seen_subcommand_from list ls create add new delete remove rm info show get credentials creds rename mv help" -s e -l environment -d 'Environment name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand buckets; and not __fish_seen_subcommand_from list ls create add new delete remove rm info show get credentials creds rename mv help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand buckets; and not __fish_seen_subcommand_from list ls create add new delete remove rm info show get credentials creds rename mv help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand buckets; and not __fish_seen_subcommand_from list ls create add new delete remove rm info show get credentials creds rename mv help" -f -a "list" -d 'List buckets'
complete -c railway -n "__fish_railway_using_subcommand buckets; and not __fish_seen_subcommand_from list ls create add new delete remove rm info show get credentials creds rename mv help" -f -a "ls" -d 'List buckets'
complete -c railway -n "__fish_railway_using_subcommand buckets; and not __fish_seen_subcommand_from list ls create add new delete remove rm info show get credentials creds rename mv help" -f -a "create" -d 'Create a new bucket'
complete -c railway -n "__fish_railway_using_subcommand buckets; and not __fish_seen_subcommand_from list ls create add new delete remove rm info show get credentials creds rename mv help" -f -a "add" -d 'Create a new bucket'
complete -c railway -n "__fish_railway_using_subcommand buckets; and not __fish_seen_subcommand_from list ls create add new delete remove rm info show get credentials creds rename mv help" -f -a "new" -d 'Create a new bucket'
complete -c railway -n "__fish_railway_using_subcommand buckets; and not __fish_seen_subcommand_from list ls create add new delete remove rm info show get credentials creds rename mv help" -f -a "delete" -d 'Delete a bucket'
complete -c railway -n "__fish_railway_using_subcommand buckets; and not __fish_seen_subcommand_from list ls create add new delete remove rm info show get credentials creds rename mv help" -f -a "remove" -d 'Delete a bucket'
complete -c railway -n "__fish_railway_using_subcommand buckets; and not __fish_seen_subcommand_from list ls create add new delete remove rm info show get credentials creds rename mv help" -f -a "rm" -d 'Delete a bucket'
complete -c railway -n "__fish_railway_using_subcommand buckets; and not __fish_seen_subcommand_from list ls create add new delete remove rm info show get credentials creds rename mv help" -f -a "info" -d 'Show bucket details'
complete -c railway -n "__fish_railway_using_subcommand buckets; and not __fish_seen_subcommand_from list ls create add new delete remove rm info show get credentials creds rename mv help" -f -a "show" -d 'Show bucket details'
complete -c railway -n "__fish_railway_using_subcommand buckets; and not __fish_seen_subcommand_from list ls create add new delete remove rm info show get credentials creds rename mv help" -f -a "get" -d 'Show bucket details'
complete -c railway -n "__fish_railway_using_subcommand buckets; and not __fish_seen_subcommand_from list ls create add new delete remove rm info show get credentials creds rename mv help" -f -a "credentials" -d 'Show or reset S3-compatible credentials'
complete -c railway -n "__fish_railway_using_subcommand buckets; and not __fish_seen_subcommand_from list ls create add new delete remove rm info show get credentials creds rename mv help" -f -a "creds" -d 'Show or reset S3-compatible credentials'
complete -c railway -n "__fish_railway_using_subcommand buckets; and not __fish_seen_subcommand_from list ls create add new delete remove rm info show get credentials creds rename mv help" -f -a "rename" -d 'Rename a bucket'
complete -c railway -n "__fish_railway_using_subcommand buckets; and not __fish_seen_subcommand_from list ls create add new delete remove rm info show get credentials creds rename mv help" -f -a "mv" -d 'Rename a bucket'
complete -c railway -n "__fish_railway_using_subcommand buckets; and not __fish_seen_subcommand_from list ls create add new delete remove rm info show get credentials creds rename mv help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from list" -s b -l bucket -d 'Bucket name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from list" -s e -l environment -d 'Environment name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from list" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from list" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from list" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from ls" -s b -l bucket -d 'Bucket name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from ls" -s e -l environment -d 'Environment name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from ls" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from ls" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from ls" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from create" -s r -l region -d 'Bucket region: sjc (US West), iad (US East), ams (EU West), sin (Asia Pacific)' -r
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from create" -s b -l bucket -d 'Bucket name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from create" -s e -l environment -d 'Environment name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from create" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from create" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from create" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from add" -s r -l region -d 'Bucket region: sjc (US West), iad (US East), ams (EU West), sin (Asia Pacific)' -r
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from add" -s b -l bucket -d 'Bucket name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from add" -s e -l environment -d 'Environment name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from add" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from add" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from add" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from new" -s r -l region -d 'Bucket region: sjc (US West), iad (US East), ams (EU West), sin (Asia Pacific)' -r
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from new" -s b -l bucket -d 'Bucket name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from new" -s e -l environment -d 'Environment name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from new" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from new" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from new" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from delete" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from delete" -s b -l bucket -d 'Bucket name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from delete" -s e -l environment -d 'Environment name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from delete" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from delete" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from delete" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from delete" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from remove" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from remove" -s b -l bucket -d 'Bucket name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from remove" -s e -l environment -d 'Environment name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from remove" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from remove" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from remove" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from remove" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from rm" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from rm" -s b -l bucket -d 'Bucket name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from rm" -s e -l environment -d 'Environment name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from rm" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from rm" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from rm" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from rm" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from info" -s b -l bucket -d 'Bucket name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from info" -s e -l environment -d 'Environment name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from info" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from info" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from info" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from show" -s b -l bucket -d 'Bucket name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from show" -s e -l environment -d 'Environment name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from show" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from show" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from show" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from get" -s b -l bucket -d 'Bucket name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from get" -s e -l environment -d 'Environment name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from get" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from get" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from get" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from credentials" -l 2fa-code -d '2FA code for verification when resetting credentials' -r
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from credentials" -s b -l bucket -d 'Bucket name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from credentials" -s e -l environment -d 'Environment name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from credentials" -l reset -d 'Reset S3 credentials'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from credentials" -s y -l yes -d 'Skip confirmation dialog when resetting credentials'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from credentials" -l json -d 'Output in JSON format. This includes access keys and secret keys'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from credentials" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from credentials" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from creds" -l 2fa-code -d '2FA code for verification when resetting credentials' -r
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from creds" -s b -l bucket -d 'Bucket name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from creds" -s e -l environment -d 'Environment name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from creds" -l reset -d 'Reset S3 credentials'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from creds" -s y -l yes -d 'Skip confirmation dialog when resetting credentials'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from creds" -l json -d 'Output in JSON format. This includes access keys and secret keys'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from creds" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from creds" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from rename" -s n -l name -d 'New bucket name' -r
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from rename" -s b -l bucket -d 'Bucket name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from rename" -s e -l environment -d 'Environment name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from rename" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from rename" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from rename" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from mv" -s n -l name -d 'New bucket name' -r
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from mv" -s b -l bucket -d 'Bucket name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from mv" -s e -l environment -d 'Environment name or ID' -r
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from mv" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from mv" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from mv" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from help" -f -a "list" -d 'List buckets'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from help" -f -a "create" -d 'Create a new bucket'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from help" -f -a "delete" -d 'Delete a bucket'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from help" -f -a "info" -d 'Show bucket details'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from help" -f -a "credentials" -d 'Show or reset S3-compatible credentials'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from help" -f -a "rename" -d 'Rename a bucket'
complete -c railway -n "__fish_railway_using_subcommand buckets; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand volume; and not __fish_seen_subcommand_from list ls add create new delete remove rm update edit rename detach files file browse browser attach help" -s s -l service -d 'Service ID' -r
complete -c railway -n "__fish_railway_using_subcommand volume; and not __fish_seen_subcommand_from list ls add create new delete remove rm update edit rename detach files file browse browser attach help" -s e -l environment -d 'Environment ID' -r
complete -c railway -n "__fish_railway_using_subcommand volume; and not __fish_seen_subcommand_from list ls add create new delete remove rm update edit rename detach files file browse browser attach help" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand volume; and not __fish_seen_subcommand_from list ls add create new delete remove rm update edit rename detach files file browse browser attach help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand volume; and not __fish_seen_subcommand_from list ls add create new delete remove rm update edit rename detach files file browse browser attach help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand volume; and not __fish_seen_subcommand_from list ls add create new delete remove rm update edit rename detach files file browse browser attach help" -f -a "list" -d 'List volumes'
complete -c railway -n "__fish_railway_using_subcommand volume; and not __fish_seen_subcommand_from list ls add create new delete remove rm update edit rename detach files file browse browser attach help" -f -a "ls" -d 'List volumes'
complete -c railway -n "__fish_railway_using_subcommand volume; and not __fish_seen_subcommand_from list ls add create new delete remove rm update edit rename detach files file browse browser attach help" -f -a "add" -d 'Add a new volume'
complete -c railway -n "__fish_railway_using_subcommand volume; and not __fish_seen_subcommand_from list ls add create new delete remove rm update edit rename detach files file browse browser attach help" -f -a "create" -d 'Add a new volume'
complete -c railway -n "__fish_railway_using_subcommand volume; and not __fish_seen_subcommand_from list ls add create new delete remove rm update edit rename detach files file browse browser attach help" -f -a "new" -d 'Add a new volume'
complete -c railway -n "__fish_railway_using_subcommand volume; and not __fish_seen_subcommand_from list ls add create new delete remove rm update edit rename detach files file browse browser attach help" -f -a "delete" -d 'Delete a volume'
complete -c railway -n "__fish_railway_using_subcommand volume; and not __fish_seen_subcommand_from list ls add create new delete remove rm update edit rename detach files file browse browser attach help" -f -a "remove" -d 'Delete a volume'
complete -c railway -n "__fish_railway_using_subcommand volume; and not __fish_seen_subcommand_from list ls add create new delete remove rm update edit rename detach files file browse browser attach help" -f -a "rm" -d 'Delete a volume'
complete -c railway -n "__fish_railway_using_subcommand volume; and not __fish_seen_subcommand_from list ls add create new delete remove rm update edit rename detach files file browse browser attach help" -f -a "update" -d 'Update a volume'
complete -c railway -n "__fish_railway_using_subcommand volume; and not __fish_seen_subcommand_from list ls add create new delete remove rm update edit rename detach files file browse browser attach help" -f -a "edit" -d 'Update a volume'
complete -c railway -n "__fish_railway_using_subcommand volume; and not __fish_seen_subcommand_from list ls add create new delete remove rm update edit rename detach files file browse browser attach help" -f -a "rename" -d 'Update a volume'
complete -c railway -n "__fish_railway_using_subcommand volume; and not __fish_seen_subcommand_from list ls add create new delete remove rm update edit rename detach files file browse browser attach help" -f -a "detach" -d 'Detach a volume from a service'
complete -c railway -n "__fish_railway_using_subcommand volume; and not __fish_seen_subcommand_from list ls add create new delete remove rm update edit rename detach files file browse browser attach help" -f -a "files" -d 'Manage files in a volume'
complete -c railway -n "__fish_railway_using_subcommand volume; and not __fish_seen_subcommand_from list ls add create new delete remove rm update edit rename detach files file browse browser attach help" -f -a "file" -d 'Manage files in a volume'
complete -c railway -n "__fish_railway_using_subcommand volume; and not __fish_seen_subcommand_from list ls add create new delete remove rm update edit rename detach files file browse browser attach help" -f -a "browse" -d 'Browse files in a volume interactively'
complete -c railway -n "__fish_railway_using_subcommand volume; and not __fish_seen_subcommand_from list ls add create new delete remove rm update edit rename detach files file browse browser attach help" -f -a "browser" -d 'Browse files in a volume interactively'
complete -c railway -n "__fish_railway_using_subcommand volume; and not __fish_seen_subcommand_from list ls add create new delete remove rm update edit rename detach files file browse browser attach help" -f -a "attach" -d 'Attach a volume to a service'
complete -c railway -n "__fish_railway_using_subcommand volume; and not __fish_seen_subcommand_from list ls add create new delete remove rm update edit rename detach files file browse browser attach help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from list" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from list" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from list" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from ls" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from ls" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from ls" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from add" -s m -l mount-path -d 'The mount path of the volume' -r
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from add" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from add" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from add" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from create" -s m -l mount-path -d 'The mount path of the volume' -r
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from create" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from create" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from create" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from new" -s m -l mount-path -d 'The mount path of the volume' -r
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from new" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from new" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from new" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from delete" -s v -l volume -d 'The ID/name of the volume you wish to delete' -r
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from delete" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from delete" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from delete" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from delete" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from delete" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from remove" -s v -l volume -d 'The ID/name of the volume you wish to delete' -r
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from remove" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from remove" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from remove" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from remove" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from remove" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from rm" -s v -l volume -d 'The ID/name of the volume you wish to delete' -r
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from rm" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from rm" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from rm" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from rm" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from rm" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from update" -s v -l volume -d 'The ID/name of the volume you wish to update' -r
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from update" -s m -l mount-path -d 'The new mount path of the volume (optional)' -r
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from update" -s n -l name -d 'The new name of the volume (optional)' -r
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from update" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from update" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from update" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from edit" -s v -l volume -d 'The ID/name of the volume you wish to update' -r
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from edit" -s m -l mount-path -d 'The new mount path of the volume (optional)' -r
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from edit" -s n -l name -d 'The new name of the volume (optional)' -r
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from edit" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from edit" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from edit" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from rename" -s v -l volume -d 'The ID/name of the volume you wish to update' -r
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from rename" -s m -l mount-path -d 'The new mount path of the volume (optional)' -r
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from rename" -s n -l name -d 'The new name of the volume (optional)' -r
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from rename" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from rename" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from rename" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from detach" -s v -l volume -d 'The ID/name of the volume you wish to detach' -r
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from detach" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from detach" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from detach" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from detach" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from files" -s v -l volume -d 'The ID/name of the volume whose files you wish to manage' -r
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from files" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from files" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from files" -f -a "download" -d 'Download a file or directory'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from files" -f -a "upload" -d 'Upload a file or directory'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from files" -f -a "list" -d 'List files in a directory'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from files" -f -a "ls" -d 'List files in a directory'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from files" -f -a "browse" -d 'Browse files interactively'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from files" -f -a "browser" -d 'Browse files interactively'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from files" -f -a "delete" -d 'Delete a file'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from files" -f -a "rm" -d 'Delete a file'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from files" -f -a "remove" -d 'Delete a file'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from files" -f -a "rename" -d 'Rename a file'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from files" -f -a "mv" -d 'Rename a file'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from files" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from file" -s v -l volume -d 'The ID/name of the volume whose files you wish to manage' -r
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from file" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from file" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from file" -f -a "download" -d 'Download a file or directory'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from file" -f -a "upload" -d 'Upload a file or directory'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from file" -f -a "list" -d 'List files in a directory'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from file" -f -a "ls" -d 'List files in a directory'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from file" -f -a "browse" -d 'Browse files interactively'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from file" -f -a "browser" -d 'Browse files interactively'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from file" -f -a "delete" -d 'Delete a file'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from file" -f -a "rm" -d 'Delete a file'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from file" -f -a "remove" -d 'Delete a file'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from file" -f -a "rename" -d 'Rename a file'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from file" -f -a "mv" -d 'Rename a file'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from file" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from browse" -s v -l volume -d 'The ID/name of the volume you wish to browse' -r
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from browse" -l editor -d 'Editor command to use when editing files' -r
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from browse" -l concurrency -d 'Concurrent file downloads' -r
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from browse" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from browse" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from browser" -s v -l volume -d 'The ID/name of the volume you wish to browse' -r
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from browser" -l editor -d 'Editor command to use when editing files' -r
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from browser" -l concurrency -d 'Concurrent file downloads' -r
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from browser" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from browser" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from attach" -s v -l volume -d 'The ID/name of the volume you wish to attach' -r
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from attach" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from attach" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from attach" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from attach" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from help" -f -a "list" -d 'List volumes'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from help" -f -a "add" -d 'Add a new volume'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from help" -f -a "delete" -d 'Delete a volume'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from help" -f -a "update" -d 'Update a volume'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from help" -f -a "detach" -d 'Detach a volume from a service'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from help" -f -a "files" -d 'Manage files in a volume'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from help" -f -a "browse" -d 'Browse files in a volume interactively'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from help" -f -a "attach" -d 'Attach a volume to a service'
complete -c railway -n "__fish_railway_using_subcommand volume; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand volumes; and not __fish_seen_subcommand_from list ls add create new delete remove rm update edit rename detach files file browse browser attach help" -s s -l service -d 'Service ID' -r
complete -c railway -n "__fish_railway_using_subcommand volumes; and not __fish_seen_subcommand_from list ls add create new delete remove rm update edit rename detach files file browse browser attach help" -s e -l environment -d 'Environment ID' -r
complete -c railway -n "__fish_railway_using_subcommand volumes; and not __fish_seen_subcommand_from list ls add create new delete remove rm update edit rename detach files file browse browser attach help" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand volumes; and not __fish_seen_subcommand_from list ls add create new delete remove rm update edit rename detach files file browse browser attach help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand volumes; and not __fish_seen_subcommand_from list ls add create new delete remove rm update edit rename detach files file browse browser attach help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand volumes; and not __fish_seen_subcommand_from list ls add create new delete remove rm update edit rename detach files file browse browser attach help" -f -a "list" -d 'List volumes'
complete -c railway -n "__fish_railway_using_subcommand volumes; and not __fish_seen_subcommand_from list ls add create new delete remove rm update edit rename detach files file browse browser attach help" -f -a "ls" -d 'List volumes'
complete -c railway -n "__fish_railway_using_subcommand volumes; and not __fish_seen_subcommand_from list ls add create new delete remove rm update edit rename detach files file browse browser attach help" -f -a "add" -d 'Add a new volume'
complete -c railway -n "__fish_railway_using_subcommand volumes; and not __fish_seen_subcommand_from list ls add create new delete remove rm update edit rename detach files file browse browser attach help" -f -a "create" -d 'Add a new volume'
complete -c railway -n "__fish_railway_using_subcommand volumes; and not __fish_seen_subcommand_from list ls add create new delete remove rm update edit rename detach files file browse browser attach help" -f -a "new" -d 'Add a new volume'
complete -c railway -n "__fish_railway_using_subcommand volumes; and not __fish_seen_subcommand_from list ls add create new delete remove rm update edit rename detach files file browse browser attach help" -f -a "delete" -d 'Delete a volume'
complete -c railway -n "__fish_railway_using_subcommand volumes; and not __fish_seen_subcommand_from list ls add create new delete remove rm update edit rename detach files file browse browser attach help" -f -a "remove" -d 'Delete a volume'
complete -c railway -n "__fish_railway_using_subcommand volumes; and not __fish_seen_subcommand_from list ls add create new delete remove rm update edit rename detach files file browse browser attach help" -f -a "rm" -d 'Delete a volume'
complete -c railway -n "__fish_railway_using_subcommand volumes; and not __fish_seen_subcommand_from list ls add create new delete remove rm update edit rename detach files file browse browser attach help" -f -a "update" -d 'Update a volume'
complete -c railway -n "__fish_railway_using_subcommand volumes; and not __fish_seen_subcommand_from list ls add create new delete remove rm update edit rename detach files file browse browser attach help" -f -a "edit" -d 'Update a volume'
complete -c railway -n "__fish_railway_using_subcommand volumes; and not __fish_seen_subcommand_from list ls add create new delete remove rm update edit rename detach files file browse browser attach help" -f -a "rename" -d 'Update a volume'
complete -c railway -n "__fish_railway_using_subcommand volumes; and not __fish_seen_subcommand_from list ls add create new delete remove rm update edit rename detach files file browse browser attach help" -f -a "detach" -d 'Detach a volume from a service'
complete -c railway -n "__fish_railway_using_subcommand volumes; and not __fish_seen_subcommand_from list ls add create new delete remove rm update edit rename detach files file browse browser attach help" -f -a "files" -d 'Manage files in a volume'
complete -c railway -n "__fish_railway_using_subcommand volumes; and not __fish_seen_subcommand_from list ls add create new delete remove rm update edit rename detach files file browse browser attach help" -f -a "file" -d 'Manage files in a volume'
complete -c railway -n "__fish_railway_using_subcommand volumes; and not __fish_seen_subcommand_from list ls add create new delete remove rm update edit rename detach files file browse browser attach help" -f -a "browse" -d 'Browse files in a volume interactively'
complete -c railway -n "__fish_railway_using_subcommand volumes; and not __fish_seen_subcommand_from list ls add create new delete remove rm update edit rename detach files file browse browser attach help" -f -a "browser" -d 'Browse files in a volume interactively'
complete -c railway -n "__fish_railway_using_subcommand volumes; and not __fish_seen_subcommand_from list ls add create new delete remove rm update edit rename detach files file browse browser attach help" -f -a "attach" -d 'Attach a volume to a service'
complete -c railway -n "__fish_railway_using_subcommand volumes; and not __fish_seen_subcommand_from list ls add create new delete remove rm update edit rename detach files file browse browser attach help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from list" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from list" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from list" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from ls" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from ls" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from ls" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from add" -s m -l mount-path -d 'The mount path of the volume' -r
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from add" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from add" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from add" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from create" -s m -l mount-path -d 'The mount path of the volume' -r
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from create" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from create" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from create" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from new" -s m -l mount-path -d 'The mount path of the volume' -r
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from new" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from new" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from new" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from delete" -s v -l volume -d 'The ID/name of the volume you wish to delete' -r
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from delete" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from delete" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from delete" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from delete" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from delete" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from remove" -s v -l volume -d 'The ID/name of the volume you wish to delete' -r
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from remove" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from remove" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from remove" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from remove" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from remove" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from rm" -s v -l volume -d 'The ID/name of the volume you wish to delete' -r
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from rm" -l 2fa-code -d '2FA code for verification (required if 2FA is enabled in non-interactive mode)' -r
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from rm" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from rm" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from rm" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from rm" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from update" -s v -l volume -d 'The ID/name of the volume you wish to update' -r
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from update" -s m -l mount-path -d 'The new mount path of the volume (optional)' -r
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from update" -s n -l name -d 'The new name of the volume (optional)' -r
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from update" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from update" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from update" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from edit" -s v -l volume -d 'The ID/name of the volume you wish to update' -r
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from edit" -s m -l mount-path -d 'The new mount path of the volume (optional)' -r
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from edit" -s n -l name -d 'The new name of the volume (optional)' -r
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from edit" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from edit" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from edit" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from rename" -s v -l volume -d 'The ID/name of the volume you wish to update' -r
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from rename" -s m -l mount-path -d 'The new mount path of the volume (optional)' -r
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from rename" -s n -l name -d 'The new name of the volume (optional)' -r
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from rename" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from rename" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from rename" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from detach" -s v -l volume -d 'The ID/name of the volume you wish to detach' -r
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from detach" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from detach" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from detach" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from detach" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from files" -s v -l volume -d 'The ID/name of the volume whose files you wish to manage' -r
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from files" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from files" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from files" -f -a "download" -d 'Download a file or directory'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from files" -f -a "upload" -d 'Upload a file or directory'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from files" -f -a "list" -d 'List files in a directory'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from files" -f -a "ls" -d 'List files in a directory'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from files" -f -a "browse" -d 'Browse files interactively'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from files" -f -a "browser" -d 'Browse files interactively'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from files" -f -a "delete" -d 'Delete a file'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from files" -f -a "rm" -d 'Delete a file'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from files" -f -a "remove" -d 'Delete a file'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from files" -f -a "rename" -d 'Rename a file'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from files" -f -a "mv" -d 'Rename a file'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from files" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from file" -s v -l volume -d 'The ID/name of the volume whose files you wish to manage' -r
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from file" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from file" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from file" -f -a "download" -d 'Download a file or directory'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from file" -f -a "upload" -d 'Upload a file or directory'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from file" -f -a "list" -d 'List files in a directory'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from file" -f -a "ls" -d 'List files in a directory'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from file" -f -a "browse" -d 'Browse files interactively'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from file" -f -a "browser" -d 'Browse files interactively'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from file" -f -a "delete" -d 'Delete a file'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from file" -f -a "rm" -d 'Delete a file'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from file" -f -a "remove" -d 'Delete a file'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from file" -f -a "rename" -d 'Rename a file'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from file" -f -a "mv" -d 'Rename a file'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from file" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from browse" -s v -l volume -d 'The ID/name of the volume you wish to browse' -r
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from browse" -l editor -d 'Editor command to use when editing files' -r
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from browse" -l concurrency -d 'Concurrent file downloads' -r
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from browse" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from browse" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from browser" -s v -l volume -d 'The ID/name of the volume you wish to browse' -r
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from browser" -l editor -d 'Editor command to use when editing files' -r
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from browser" -l concurrency -d 'Concurrent file downloads' -r
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from browser" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from browser" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from attach" -s v -l volume -d 'The ID/name of the volume you wish to attach' -r
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from attach" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from attach" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from attach" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from attach" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from help" -f -a "list" -d 'List volumes'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from help" -f -a "add" -d 'Add a new volume'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from help" -f -a "delete" -d 'Delete a volume'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from help" -f -a "update" -d 'Update a volume'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from help" -f -a "detach" -d 'Detach a volume from a service'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from help" -f -a "files" -d 'Manage files in a volume'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from help" -f -a "browse" -d 'Browse files in a volume interactively'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from help" -f -a "attach" -d 'Attach a volume to a service'
complete -c railway -n "__fish_railway_using_subcommand volumes; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand deployment; and not __fish_seen_subcommand_from list ls up deploy redeploy help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand deployment; and not __fish_seen_subcommand_from list ls up deploy redeploy help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand deployment; and not __fish_seen_subcommand_from list ls up deploy redeploy help" -f -a "list" -d 'List deployments for a service with IDs, statuses and other metadata'
complete -c railway -n "__fish_railway_using_subcommand deployment; and not __fish_seen_subcommand_from list ls up deploy redeploy help" -f -a "ls" -d 'List deployments for a service with IDs, statuses and other metadata'
complete -c railway -n "__fish_railway_using_subcommand deployment; and not __fish_seen_subcommand_from list ls up deploy redeploy help" -f -a "up" -d 'Upload and deploy project from the current directory'
complete -c railway -n "__fish_railway_using_subcommand deployment; and not __fish_seen_subcommand_from list ls up deploy redeploy help" -f -a "deploy" -d 'Upload and deploy project from the current directory'
complete -c railway -n "__fish_railway_using_subcommand deployment; and not __fish_seen_subcommand_from list ls up deploy redeploy help" -f -a "redeploy" -d 'Redeploy the latest deployment of a service'
complete -c railway -n "__fish_railway_using_subcommand deployment; and not __fish_seen_subcommand_from list ls up deploy redeploy help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from list" -s s -l service -d 'Service name or ID to list deployments for (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from list" -s e -l environment -d 'Environment to list deployments from (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from list" -s p -l project -d 'Project ID or name to list deployments from (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from list" -l limit -d 'Maximum number of deployments to show (default: 20, max: 1000)' -r
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from list" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from list" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from list" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from ls" -s s -l service -d 'Service name or ID to list deployments for (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from ls" -s e -l environment -d 'Environment to list deployments from (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from ls" -s p -l project -d 'Project ID or name to list deployments from (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from ls" -l limit -d 'Maximum number of deployments to show (default: 20, max: 1000)' -r
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from ls" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from ls" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from ls" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from up" -s s -l service -d 'Service to deploy to (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from up" -s e -l environment -d 'Environment to deploy to (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from up" -s p -l project -d 'Project ID to deploy to (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from up" -s w -l workspace -d 'Workspace to create a new project in (first-run / --new). Auto-selects if you only have one; otherwise prompts' -r
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from up" -l name -d 'Name for a newly created project (defaults to the current directory\'s name). Only used when creating a new project' -r
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from up" -s m -l message -d 'Message to attach to the deployment' -r
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from up" -s d -l detach -d 'Don\'t attach to the log stream — start the deploy and return immediately. Use --no-wait as the alternate name in scripted flows. Combine with -y for fully unattended runs'
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from up" -s y -l yes -d 'Accept all defaults — skip the auth confirm prompt for unauthed users and skip the project-name prompt when creating a new project from this directory. OAuth itself still needs a human (browser, or device code on SSH/headless); -y just removes the surrounding prompts'
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from up" -s c -l ci -d 'Stream build logs only, then exit (equivalent to setting $CI=true)'
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from up" -l new -d 'Create a NEW project + service from this directory and deploy it, even if one is already linked. Implied on a cold/unauthenticated first run, and for `-y` when nothing is linked'
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from up" -l no-gitignore -d 'Don\'t ignore paths from .gitignore'
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from up" -l path-as-root -d 'Use the path argument as the prefix for the archive instead of the project directory'
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from up" -l verbose -d 'Verbose output'
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from up" -l json -d 'Output logs in JSON format (implies CI mode behavior)'
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from up" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from up" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from deploy" -s s -l service -d 'Service to deploy to (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from deploy" -s e -l environment -d 'Environment to deploy to (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from deploy" -s p -l project -d 'Project ID to deploy to (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from deploy" -s w -l workspace -d 'Workspace to create a new project in (first-run / --new). Auto-selects if you only have one; otherwise prompts' -r
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from deploy" -l name -d 'Name for a newly created project (defaults to the current directory\'s name). Only used when creating a new project' -r
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from deploy" -s m -l message -d 'Message to attach to the deployment' -r
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from deploy" -s d -l detach -d 'Don\'t attach to the log stream — start the deploy and return immediately. Use --no-wait as the alternate name in scripted flows. Combine with -y for fully unattended runs'
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from deploy" -s y -l yes -d 'Accept all defaults — skip the auth confirm prompt for unauthed users and skip the project-name prompt when creating a new project from this directory. OAuth itself still needs a human (browser, or device code on SSH/headless); -y just removes the surrounding prompts'
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from deploy" -s c -l ci -d 'Stream build logs only, then exit (equivalent to setting $CI=true)'
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from deploy" -l new -d 'Create a NEW project + service from this directory and deploy it, even if one is already linked. Implied on a cold/unauthenticated first run, and for `-y` when nothing is linked'
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from deploy" -l no-gitignore -d 'Don\'t ignore paths from .gitignore'
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from deploy" -l path-as-root -d 'Use the path argument as the prefix for the archive instead of the project directory'
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from deploy" -l verbose -d 'Verbose output'
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from deploy" -l json -d 'Output logs in JSON format (implies CI mode behavior)'
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from deploy" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from deploy" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from redeploy" -s s -l service -d 'The service ID/name to redeploy from' -r
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from redeploy" -s e -l environment -d 'Environment to redeploy in (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from redeploy" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from redeploy" -l commit -d 'Deploy a specific commit from the connected repository once, without pinning it' -r
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from redeploy" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from redeploy" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from redeploy" -l from-source -d 'Pull and deploy the latest commit or image from the configured source, instead of redeploying the existing deployment'
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from redeploy" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from redeploy" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from help" -f -a "list" -d 'List deployments for a service with IDs, statuses and other metadata'
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from help" -f -a "up" -d 'Upload and deploy project from the current directory'
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from help" -f -a "redeploy" -d 'Redeploy the latest deployment of a service'
complete -c railway -n "__fish_railway_using_subcommand deployment; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand deployments; and not __fish_seen_subcommand_from list ls up deploy redeploy help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand deployments; and not __fish_seen_subcommand_from list ls up deploy redeploy help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand deployments; and not __fish_seen_subcommand_from list ls up deploy redeploy help" -f -a "list" -d 'List deployments for a service with IDs, statuses and other metadata'
complete -c railway -n "__fish_railway_using_subcommand deployments; and not __fish_seen_subcommand_from list ls up deploy redeploy help" -f -a "ls" -d 'List deployments for a service with IDs, statuses and other metadata'
complete -c railway -n "__fish_railway_using_subcommand deployments; and not __fish_seen_subcommand_from list ls up deploy redeploy help" -f -a "up" -d 'Upload and deploy project from the current directory'
complete -c railway -n "__fish_railway_using_subcommand deployments; and not __fish_seen_subcommand_from list ls up deploy redeploy help" -f -a "deploy" -d 'Upload and deploy project from the current directory'
complete -c railway -n "__fish_railway_using_subcommand deployments; and not __fish_seen_subcommand_from list ls up deploy redeploy help" -f -a "redeploy" -d 'Redeploy the latest deployment of a service'
complete -c railway -n "__fish_railway_using_subcommand deployments; and not __fish_seen_subcommand_from list ls up deploy redeploy help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from list" -s s -l service -d 'Service name or ID to list deployments for (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from list" -s e -l environment -d 'Environment to list deployments from (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from list" -s p -l project -d 'Project ID or name to list deployments from (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from list" -l limit -d 'Maximum number of deployments to show (default: 20, max: 1000)' -r
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from list" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from list" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from list" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from ls" -s s -l service -d 'Service name or ID to list deployments for (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from ls" -s e -l environment -d 'Environment to list deployments from (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from ls" -s p -l project -d 'Project ID or name to list deployments from (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from ls" -l limit -d 'Maximum number of deployments to show (default: 20, max: 1000)' -r
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from ls" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from ls" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from ls" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from up" -s s -l service -d 'Service to deploy to (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from up" -s e -l environment -d 'Environment to deploy to (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from up" -s p -l project -d 'Project ID to deploy to (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from up" -s w -l workspace -d 'Workspace to create a new project in (first-run / --new). Auto-selects if you only have one; otherwise prompts' -r
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from up" -l name -d 'Name for a newly created project (defaults to the current directory\'s name). Only used when creating a new project' -r
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from up" -s m -l message -d 'Message to attach to the deployment' -r
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from up" -s d -l detach -d 'Don\'t attach to the log stream — start the deploy and return immediately. Use --no-wait as the alternate name in scripted flows. Combine with -y for fully unattended runs'
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from up" -s y -l yes -d 'Accept all defaults — skip the auth confirm prompt for unauthed users and skip the project-name prompt when creating a new project from this directory. OAuth itself still needs a human (browser, or device code on SSH/headless); -y just removes the surrounding prompts'
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from up" -s c -l ci -d 'Stream build logs only, then exit (equivalent to setting $CI=true)'
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from up" -l new -d 'Create a NEW project + service from this directory and deploy it, even if one is already linked. Implied on a cold/unauthenticated first run, and for `-y` when nothing is linked'
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from up" -l no-gitignore -d 'Don\'t ignore paths from .gitignore'
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from up" -l path-as-root -d 'Use the path argument as the prefix for the archive instead of the project directory'
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from up" -l verbose -d 'Verbose output'
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from up" -l json -d 'Output logs in JSON format (implies CI mode behavior)'
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from up" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from up" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from deploy" -s s -l service -d 'Service to deploy to (defaults to linked service)' -r
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from deploy" -s e -l environment -d 'Environment to deploy to (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from deploy" -s p -l project -d 'Project ID to deploy to (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from deploy" -s w -l workspace -d 'Workspace to create a new project in (first-run / --new). Auto-selects if you only have one; otherwise prompts' -r
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from deploy" -l name -d 'Name for a newly created project (defaults to the current directory\'s name). Only used when creating a new project' -r
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from deploy" -s m -l message -d 'Message to attach to the deployment' -r
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from deploy" -s d -l detach -d 'Don\'t attach to the log stream — start the deploy and return immediately. Use --no-wait as the alternate name in scripted flows. Combine with -y for fully unattended runs'
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from deploy" -s y -l yes -d 'Accept all defaults — skip the auth confirm prompt for unauthed users and skip the project-name prompt when creating a new project from this directory. OAuth itself still needs a human (browser, or device code on SSH/headless); -y just removes the surrounding prompts'
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from deploy" -s c -l ci -d 'Stream build logs only, then exit (equivalent to setting $CI=true)'
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from deploy" -l new -d 'Create a NEW project + service from this directory and deploy it, even if one is already linked. Implied on a cold/unauthenticated first run, and for `-y` when nothing is linked'
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from deploy" -l no-gitignore -d 'Don\'t ignore paths from .gitignore'
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from deploy" -l path-as-root -d 'Use the path argument as the prefix for the archive instead of the project directory'
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from deploy" -l verbose -d 'Verbose output'
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from deploy" -l json -d 'Output logs in JSON format (implies CI mode behavior)'
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from deploy" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from deploy" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from redeploy" -s s -l service -d 'The service ID/name to redeploy from' -r
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from redeploy" -s e -l environment -d 'Environment to redeploy in (defaults to linked environment)' -r
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from redeploy" -s p -l project -d 'Project ID to use (defaults to linked project)' -r
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from redeploy" -l commit -d 'Deploy a specific commit from the connected repository once, without pinning it' -r
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from redeploy" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from redeploy" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from redeploy" -l from-source -d 'Pull and deploy the latest commit or image from the configured source, instead of redeploying the existing deployment'
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from redeploy" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from redeploy" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from help" -f -a "list" -d 'List deployments for a service with IDs, statuses and other metadata'
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from help" -f -a "up" -d 'Upload and deploy project from the current directory'
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from help" -f -a "redeploy" -d 'Redeploy the latest deployment of a service'
complete -c railway -n "__fish_railway_using_subcommand deployments; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand templates; and not __fish_seen_subcommand_from search find list ls create generate publish update unpublish delete remove rm help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand templates; and not __fish_seen_subcommand_from search find list ls create generate publish update unpublish delete remove rm help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand templates; and not __fish_seen_subcommand_from search find list ls create generate publish update unpublish delete remove rm help" -f -a "search" -d 'Search published templates in the marketplace'
complete -c railway -n "__fish_railway_using_subcommand templates; and not __fish_seen_subcommand_from search find list ls create generate publish update unpublish delete remove rm help" -f -a "find" -d 'Search published templates in the marketplace'
complete -c railway -n "__fish_railway_using_subcommand templates; and not __fish_seen_subcommand_from search find list ls create generate publish update unpublish delete remove rm help" -f -a "list" -d 'List templates owned by a workspace'
complete -c railway -n "__fish_railway_using_subcommand templates; and not __fish_seen_subcommand_from search find list ls create generate publish update unpublish delete remove rm help" -f -a "ls" -d 'List templates owned by a workspace'
complete -c railway -n "__fish_railway_using_subcommand templates; and not __fish_seen_subcommand_from search find list ls create generate publish update unpublish delete remove rm help" -f -a "create" -d 'Create an unpublished template from a project'
complete -c railway -n "__fish_railway_using_subcommand templates; and not __fish_seen_subcommand_from search find list ls create generate publish update unpublish delete remove rm help" -f -a "generate" -d 'Create an unpublished template from a project'
complete -c railway -n "__fish_railway_using_subcommand templates; and not __fish_seen_subcommand_from search find list ls create generate publish update unpublish delete remove rm help" -f -a "publish" -d 'Publish or update a template in the marketplace'
complete -c railway -n "__fish_railway_using_subcommand templates; and not __fish_seen_subcommand_from search find list ls create generate publish update unpublish delete remove rm help" -f -a "update" -d 'Publish or update a template in the marketplace'
complete -c railway -n "__fish_railway_using_subcommand templates; and not __fish_seen_subcommand_from search find list ls create generate publish update unpublish delete remove rm help" -f -a "unpublish" -d 'Unpublish a published template from the marketplace'
complete -c railway -n "__fish_railway_using_subcommand templates; and not __fish_seen_subcommand_from search find list ls create generate publish update unpublish delete remove rm help" -f -a "delete" -d 'Delete a template'
complete -c railway -n "__fish_railway_using_subcommand templates; and not __fish_seen_subcommand_from search find list ls create generate publish update unpublish delete remove rm help" -f -a "remove" -d 'Delete a template'
complete -c railway -n "__fish_railway_using_subcommand templates; and not __fish_seen_subcommand_from search find list ls create generate publish update unpublish delete remove rm help" -f -a "rm" -d 'Delete a template'
complete -c railway -n "__fish_railway_using_subcommand templates; and not __fish_seen_subcommand_from search find list ls create generate publish update unpublish delete remove rm help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from search" -l limit -d 'Number of results to request' -r
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from search" -l after -d 'Fetch the next page using pageInfo.endCursor' -r
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from search" -l category -d 'Filter by template category' -r
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from search" -l verified -d 'Filter by verification state' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from search" -l json -d 'Print the GraphQL response shape as JSON'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from search" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from search" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from find" -l limit -d 'Number of results to request' -r
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from find" -l after -d 'Fetch the next page using pageInfo.endCursor' -r
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from find" -l category -d 'Filter by template category' -r
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from find" -l verified -d 'Filter by verification state' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from find" -l json -d 'Print the GraphQL response shape as JSON'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from find" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from find" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from list" -s w -l workspace -d 'Workspace ID or name. Defaults to listing across every workspace you belong to' -r
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from list" -l json -d 'Print results as JSON'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from list" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from list" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from ls" -s w -l workspace -d 'Workspace ID or name. Defaults to listing across every workspace you belong to' -r
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from ls" -l json -d 'Print results as JSON'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from ls" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from ls" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from create" -s p -l project -d 'Project ID or name. Defaults to the linked project' -r
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from create" -s e -l environment -d 'Environment ID or name. Defaults to the linked environment when available' -r
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from create" -l json -d 'Print the created template as JSON'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from create" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from create" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from generate" -s p -l project -d 'Project ID or name. Defaults to the linked project' -r
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from generate" -s e -l environment -d 'Environment ID or name. Defaults to the linked environment when available' -r
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from generate" -l json -d 'Print the created template as JSON'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from generate" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from generate" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from publish" -l category -d 'Marketplace category' -r
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from publish" -l description -d 'Short marketplace description' -r
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from publish" -l readme -d 'Template overview markdown. Prefer --readme-file for multi-line content' -r
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from publish" -l readme-file -d 'File containing the template overview markdown. Use "-" to read from stdin' -r -F
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from publish" -l image -d 'Image URL for the marketplace card. Use "none" or "clear" to clear it' -r
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from publish" -l demo-project -d 'Public demo project ID. Use "none" or "clear" to clear it' -r
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from publish" -s w -l workspace -d 'Workspace ID or name. Defaults to the template workspace' -r
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from publish" -l json -d 'Print the published template as JSON'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from publish" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from publish" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from update" -l category -d 'Marketplace category' -r
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from update" -l description -d 'Short marketplace description' -r
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from update" -l readme -d 'Template overview markdown. Prefer --readme-file for multi-line content' -r
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from update" -l readme-file -d 'File containing the template overview markdown. Use "-" to read from stdin' -r -F
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from update" -l image -d 'Image URL for the marketplace card. Use "none" or "clear" to clear it' -r
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from update" -l demo-project -d 'Public demo project ID. Use "none" or "clear" to clear it' -r
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from update" -s w -l workspace -d 'Workspace ID or name. Defaults to the template workspace' -r
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from update" -l json -d 'Print the published template as JSON'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from update" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from update" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from unpublish" -l 2fa-code -d '2FA code for verification when required by the current auth session' -r
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from unpublish" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from unpublish" -l json -d 'Print the unpublished template result as JSON'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from unpublish" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from unpublish" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from delete" -l 2fa-code -d '2FA code for verification when required by the current auth session' -r
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from delete" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from delete" -l json -d 'Print the deleted template result as JSON'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from delete" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from delete" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from remove" -l 2fa-code -d '2FA code for verification when required by the current auth session' -r
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from remove" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from remove" -l json -d 'Print the deleted template result as JSON'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from remove" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from remove" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from rm" -l 2fa-code -d '2FA code for verification when required by the current auth session' -r
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from rm" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from rm" -l json -d 'Print the deleted template result as JSON'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from rm" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from rm" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from help" -f -a "search" -d 'Search published templates in the marketplace'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from help" -f -a "list" -d 'List templates owned by a workspace'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from help" -f -a "create" -d 'Create an unpublished template from a project'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from help" -f -a "publish" -d 'Publish or update a template in the marketplace'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from help" -f -a "unpublish" -d 'Unpublish a published template from the marketplace'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from help" -f -a "delete" -d 'Delete a template'
complete -c railway -n "__fish_railway_using_subcommand templates; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand template; and not __fish_seen_subcommand_from search find list ls create generate publish update unpublish delete remove rm help" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand template; and not __fish_seen_subcommand_from search find list ls create generate publish update unpublish delete remove rm help" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand template; and not __fish_seen_subcommand_from search find list ls create generate publish update unpublish delete remove rm help" -f -a "search" -d 'Search published templates in the marketplace'
complete -c railway -n "__fish_railway_using_subcommand template; and not __fish_seen_subcommand_from search find list ls create generate publish update unpublish delete remove rm help" -f -a "find" -d 'Search published templates in the marketplace'
complete -c railway -n "__fish_railway_using_subcommand template; and not __fish_seen_subcommand_from search find list ls create generate publish update unpublish delete remove rm help" -f -a "list" -d 'List templates owned by a workspace'
complete -c railway -n "__fish_railway_using_subcommand template; and not __fish_seen_subcommand_from search find list ls create generate publish update unpublish delete remove rm help" -f -a "ls" -d 'List templates owned by a workspace'
complete -c railway -n "__fish_railway_using_subcommand template; and not __fish_seen_subcommand_from search find list ls create generate publish update unpublish delete remove rm help" -f -a "create" -d 'Create an unpublished template from a project'
complete -c railway -n "__fish_railway_using_subcommand template; and not __fish_seen_subcommand_from search find list ls create generate publish update unpublish delete remove rm help" -f -a "generate" -d 'Create an unpublished template from a project'
complete -c railway -n "__fish_railway_using_subcommand template; and not __fish_seen_subcommand_from search find list ls create generate publish update unpublish delete remove rm help" -f -a "publish" -d 'Publish or update a template in the marketplace'
complete -c railway -n "__fish_railway_using_subcommand template; and not __fish_seen_subcommand_from search find list ls create generate publish update unpublish delete remove rm help" -f -a "update" -d 'Publish or update a template in the marketplace'
complete -c railway -n "__fish_railway_using_subcommand template; and not __fish_seen_subcommand_from search find list ls create generate publish update unpublish delete remove rm help" -f -a "unpublish" -d 'Unpublish a published template from the marketplace'
complete -c railway -n "__fish_railway_using_subcommand template; and not __fish_seen_subcommand_from search find list ls create generate publish update unpublish delete remove rm help" -f -a "delete" -d 'Delete a template'
complete -c railway -n "__fish_railway_using_subcommand template; and not __fish_seen_subcommand_from search find list ls create generate publish update unpublish delete remove rm help" -f -a "remove" -d 'Delete a template'
complete -c railway -n "__fish_railway_using_subcommand template; and not __fish_seen_subcommand_from search find list ls create generate publish update unpublish delete remove rm help" -f -a "rm" -d 'Delete a template'
complete -c railway -n "__fish_railway_using_subcommand template; and not __fish_seen_subcommand_from search find list ls create generate publish update unpublish delete remove rm help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from search" -l limit -d 'Number of results to request' -r
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from search" -l after -d 'Fetch the next page using pageInfo.endCursor' -r
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from search" -l category -d 'Filter by template category' -r
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from search" -l verified -d 'Filter by verification state' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from search" -l json -d 'Print the GraphQL response shape as JSON'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from search" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from search" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from find" -l limit -d 'Number of results to request' -r
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from find" -l after -d 'Fetch the next page using pageInfo.endCursor' -r
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from find" -l category -d 'Filter by template category' -r
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from find" -l verified -d 'Filter by verification state' -r -f -a "{true\t'',false\t''}"
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from find" -l json -d 'Print the GraphQL response shape as JSON'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from find" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from find" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from list" -s w -l workspace -d 'Workspace ID or name. Defaults to listing across every workspace you belong to' -r
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from list" -l json -d 'Print results as JSON'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from list" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from list" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from ls" -s w -l workspace -d 'Workspace ID or name. Defaults to listing across every workspace you belong to' -r
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from ls" -l json -d 'Print results as JSON'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from ls" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from ls" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from create" -s p -l project -d 'Project ID or name. Defaults to the linked project' -r
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from create" -s e -l environment -d 'Environment ID or name. Defaults to the linked environment when available' -r
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from create" -l json -d 'Print the created template as JSON'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from create" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from create" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from generate" -s p -l project -d 'Project ID or name. Defaults to the linked project' -r
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from generate" -s e -l environment -d 'Environment ID or name. Defaults to the linked environment when available' -r
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from generate" -l json -d 'Print the created template as JSON'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from generate" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from generate" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from publish" -l category -d 'Marketplace category' -r
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from publish" -l description -d 'Short marketplace description' -r
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from publish" -l readme -d 'Template overview markdown. Prefer --readme-file for multi-line content' -r
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from publish" -l readme-file -d 'File containing the template overview markdown. Use "-" to read from stdin' -r -F
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from publish" -l image -d 'Image URL for the marketplace card. Use "none" or "clear" to clear it' -r
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from publish" -l demo-project -d 'Public demo project ID. Use "none" or "clear" to clear it' -r
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from publish" -s w -l workspace -d 'Workspace ID or name. Defaults to the template workspace' -r
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from publish" -l json -d 'Print the published template as JSON'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from publish" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from publish" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from update" -l category -d 'Marketplace category' -r
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from update" -l description -d 'Short marketplace description' -r
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from update" -l readme -d 'Template overview markdown. Prefer --readme-file for multi-line content' -r
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from update" -l readme-file -d 'File containing the template overview markdown. Use "-" to read from stdin' -r -F
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from update" -l image -d 'Image URL for the marketplace card. Use "none" or "clear" to clear it' -r
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from update" -l demo-project -d 'Public demo project ID. Use "none" or "clear" to clear it' -r
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from update" -s w -l workspace -d 'Workspace ID or name. Defaults to the template workspace' -r
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from update" -l json -d 'Print the published template as JSON'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from update" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from update" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from unpublish" -l 2fa-code -d '2FA code for verification when required by the current auth session' -r
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from unpublish" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from unpublish" -l json -d 'Print the unpublished template result as JSON'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from unpublish" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from unpublish" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from delete" -l 2fa-code -d '2FA code for verification when required by the current auth session' -r
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from delete" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from delete" -l json -d 'Print the deleted template result as JSON'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from delete" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from delete" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from remove" -l 2fa-code -d '2FA code for verification when required by the current auth session' -r
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from remove" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from remove" -l json -d 'Print the deleted template result as JSON'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from remove" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from remove" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from rm" -l 2fa-code -d '2FA code for verification when required by the current auth session' -r
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from rm" -s y -l yes -d 'Skip confirmation dialog'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from rm" -l json -d 'Print the deleted template result as JSON'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from rm" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from rm" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from help" -f -a "search" -d 'Search published templates in the marketplace'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from help" -f -a "list" -d 'List templates owned by a workspace'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from help" -f -a "create" -d 'Create an unpublished template from a project'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from help" -f -a "publish" -d 'Publish or update a template in the marketplace'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from help" -f -a "unpublish" -d 'Unpublish a published template from the marketplace'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from help" -f -a "delete" -d 'Delete a template'
complete -c railway -n "__fish_railway_using_subcommand template; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand check_updates" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand check_updates" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand check_updates" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand check-updates" -l json -d 'Output in JSON format'
complete -c railway -n "__fish_railway_using_subcommand check-updates" -s h -l help -d 'Print help'
complete -c railway -n "__fish_railway_using_subcommand check-updates" -s V -l version -d 'Print version'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "add" -d 'Add a service to your project'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "agent" -d 'Interact with the Railway Agent'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "api" -d 'Query the Railway public GraphQL API'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "autoupdate" -d 'Manage auto-update preferences'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "cdn" -d 'Manage CDN caching for a service'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "ca" -d 'Manage Railway cloud agents'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "code" -d 'Launch a coding agent on a Railway cloud agent VM'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "completion" -d 'Generate completion script'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "config" -d 'Manage Railway configuration and IaC ownership'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "connect" -d 'Connect to a database\'s shell (psql for Postgres, mongosh for MongoDB, etc.)'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "cron" -d 'View recent runs of a cron service or trigger one off-schedule'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "deploy" -d 'Provisions a template into your project'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "dev" -d 'Run Railway services locally'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "domain" -d 'Add, list, inspect, update, or delete domains for a service'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "docs" -d 'Open Railway Documentation in default browser, or print doc URLs in non-interactive mode'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "down" -d 'Remove the most recent deployment'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "environment" -d 'Create, delete or link an environment'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "flag" -d 'Manage feature flags'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "init" -d 'Create a new project'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "link" -d 'Associate existing project with current directory, may specify projectId as an argument'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "login" -d 'Sign in to Railway — also creates a new account if you don\'t have one'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "logout" -d 'Logout of your Railway account'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "logs" -d 'View build, deploy, HTTP, network flow, or DNS logs'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "mcp" -d 'Connects AI agents to Railway\'s MCP server, or installs the MCP config into AI coding tools'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "metrics" -d 'View resource and HTTP metrics for a Railway service'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "open" -d 'Open your project dashboard'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "outbound-network" -d 'Manage outbound networking for a service'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "mysql" -d 'Manage MySQL features: high availability and point-in-time recovery'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "postgres" -d 'Manage Postgres features: point-in-time recovery, high availability, and connection pooling'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "private-network" -d 'Manage private networking for a service'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "run" -d 'Run a local command using variables from the active environment'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "sandbox" -d 'Manage ephemeral sandboxes'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "service" -d 'Manage services'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "setup" -d 'Set up your editor for Railway agent functionality (skills, MCP, login)'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "shell" -d 'Open a local subshell with Railway variables available'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "skills" -d 'Install Railway agent skills for AI coding tools (Claude Code, Cursor, Codex, OpenCode, GitHub Copilot, Factory Droid, Pi, Antigravity, and all tools that support .agents/skills)'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "ssh" -d 'Connect to a service via SSH or manage SSH keys'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "starship" -d 'Starship Metadata'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "status" -d 'Show information about a Railway project'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "telemetry_cmd" -d 'Manage telemetry preferences'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "tcp-proxy" -d 'Manage public TCP proxies for a service'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "trace" -d 'Manage tracing for a service in an environment and inspect its traces'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "unlink" -d 'Disassociate project from current directory'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "up" -d 'Upload and deploy project from the current directory'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "upgrade" -d 'Upgrade the Railway CLI to the latest version. Use `--yes` for non-interactive agent/script usage'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "usage" -d 'Show workspace usage and manage usage limits'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "variable" -d 'Manage environment variables for a service'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "waf" -d 'Manage WAF settings for a service'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "whoami" -d 'Get the current logged in user'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "redeploy" -d 'Redeploy the latest deployment of a service'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "redis" -d 'Manage Redis features: high availability'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "restart" -d 'Restart the latest deployment of a service (without rebuilding)'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "scale"
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "functions" -d 'Manage project functions'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "list" -d 'List all projects in your Railway account'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "delete" -d 'Delete a project'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "project" -d 'Manage projects'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "bucket" -d 'Manage project buckets'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "volume" -d 'Manage project volumes'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "deployment" -d 'Manage deployments'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "templates" -d 'Discover Railway templates'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "check_updates" -d 'Test the update check'
complete -c railway -n "__fish_railway_using_subcommand help; and not __fish_seen_subcommand_from add agent api autoupdate cdn ca code completion config connect cron deploy dev domain docs down environment flag init link login logout logs mcp metrics open outbound-network mysql postgres private-network run sandbox service setup shell skills ssh starship status telemetry_cmd tcp-proxy trace unlink up upgrade usage variable waf whoami redeploy redis restart scale functions list delete project bucket volume deployment templates check_updates help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from api" -f -a "schema" -d 'Print the live GraphQL introspection schema'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from api" -f -a "search" -d 'Search GraphQL types and fields'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from api" -f -a "describe" -d 'Describe a GraphQL type or field'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from autoupdate" -f -a "enable" -d 'Enable automatic updates'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from autoupdate" -f -a "disable" -d 'Disable automatic updates'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from autoupdate" -f -a "status" -d 'Show current auto-update status'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from autoupdate" -f -a "skip" -d 'Skip the current pending version (useful if a release is broken)'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from cdn" -f -a "status" -d 'Show CDN settings for a service'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from cdn" -f -a "enable" -d 'Enable CDN caching'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from cdn" -f -a "disable" -d 'Disable CDN caching'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from cdn" -f -a "update" -d 'Update CDN caching settings'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from cdn" -f -a "purge" -d 'Purge cached content'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from ca" -f -a "bootstrap" -d 'Save and select reusable cloud-agent bootstraps'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from ca" -f -a "setup" -d 'Configure how cloud agents are launched (default agent, skills)'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from ca" -f -a "desktop" -d 'Connect a desktop coding app to a cloud agent'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from ca" -f -a "manage" -d 'Open the TUI directly on the manage screen, skipping the first-run nudge'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from ca" -f -a "list" -d 'List your cloud agents'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from ca" -f -a "create" -d 'Create a cloud agent VM, without connecting to it'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from ca" -f -a "ssh" -d 'Connect to an existing cloud agent over SSH'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from ca" -f -a "wake" -d 'Wake a sleeping agent'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from ca" -f -a "sleep" -d 'Put an agent to sleep, keeping its disk and stopping the compute bill'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from ca" -f -a "delete" -d 'Delete an agent and everything on its disk'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from ca" -f -a "herdr" -d 'Show cloud agents in herdr as machines (herdr 0.9+)'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from ca" -f -a "start" -d 'Launch a coding agent on a cloud agent VM, without the TUI'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from code" -f -a "get-config" -d 'Show locally saved connection details for the latest or a named agent'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from config" -f -a "plan" -d 'Preview the changes Railway would make from the authoring file without applying them'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from config" -f -a "stage" -d 'Staged Railway configuration changes are not available yet; use `railway config plan` or `railway config apply`'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from config" -f -a "apply" -d 'Apply the changes from the authoring file to the linked Railway project'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from config" -f -a "init" -d 'Create .railway/railway.ts (or .py / .go) for this repo or import from the linked project'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from config" -f -a "pull" -d 'Import the linked Railway project\'s current configuration into the authoring file'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from config" -f -a "migrate" -d 'Translate railway.json / railway.toml into an authoring file'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from config" -f -a "partials" -d 'List, release, or transfer named IaC partial ownership without changing resources'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from cron" -f -a "list" -d 'List recent runs of a cron service with status, start time and duration'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from cron" -f -a "run" -d 'Trigger an off-schedule run of a cron service now'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from dev" -f -a "up" -d 'Start services (default when no subcommand provided)'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from dev" -f -a "down" -d 'Stop services'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from dev" -f -a "clean" -d 'Stop services and remove volumes/data'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from dev" -f -a "configure" -d 'Configure local code services'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from domain" -f -a "list" -d 'List domains for a service'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from domain" -f -a "status" -d 'Show status and DNS details for a domain'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from domain" -f -a "delete" -d 'Delete a custom or service domain'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from domain" -f -a "update" -d 'Update a domain'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from domain" -f -a "certificate" -d 'Manage custom domain certificates'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from environment" -f -a "link" -d 'Link an environment to the current project'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from environment" -f -a "new" -d 'Create a new environment'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from environment" -f -a "delete" -d 'Delete an environment'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from environment" -f -a "edit" -d 'Edit an environment\'s configuration'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from environment" -f -a "config" -d 'Show environment configuration'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from environment" -f -a "list" -d 'List all environments in the project'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from flag" -f -a "list" -d 'List feature flags for the current project'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from flag" -f -a "set" -d 'Set a flag\'s default value, or set a targeting rule with --when'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from flag" -f -a "delete" -d 'Delete a feature flag'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from flag" -f -a "unset" -d 'Remove a rule from a flag'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from mcp" -f -a "install" -d 'Install Railway\'s MCP server config into AI coding tools (Claude Code, Cursor, OpenCode, Codex, Pi, Antigravity)'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from mcp" -f -a "local" -d 'Serve the in-process MCP server over stdio, without reaching mcp.railway.com'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from mcp" -f -a "proxy" -d 'Proxy the remote MCP server over stdio — what a bare `railway mcp` now does'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from outbound-network" -f -a "status" -d 'Show outbound networking status'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from outbound-network" -f -a "static-ip" -d 'Manage Static Outbound IPs'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from outbound-network" -f -a "ipv6" -d 'Manage Outbound IPv6'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from mysql" -f -a "ha" -d 'Manage high-availability clustering'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from mysql" -f -a "pitr" -d 'Manage point-in-time recovery (continuous backups)'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from mysql" -f -a "history" -d 'Show the local audit trail of MySQL operations'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from postgres" -f -a "pitr" -d 'Manage point-in-time recovery (continuous backups)'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from postgres" -f -a "ha" -d 'Manage high-availability clustering'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from postgres" -f -a "pgbouncer" -d 'Manage PgBouncer connection pooling'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from postgres" -f -a "history" -d 'Show the local audit trail of Postgres operations'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from private-network" -f -a "status" -d 'Show private networking status'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from private-network" -f -a "update" -d 'Update the private networking endpoint name'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from sandbox" -f -a "create" -d 'Create a sandbox and remember it as the active sandbox'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from sandbox" -f -a "fork" -d 'Fork an existing sandbox into a new one and make it active'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from sandbox" -f -a "template" -d 'Manage sandbox templates (pre-built filesystem snapshots)'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from sandbox" -f -a "checkpoint" -d 'Manage sandbox checkpoints (named disk snapshots captured from running sandboxes, bootable with `create --checkpoint`)'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from sandbox" -f -a "list" -d 'List sandboxes in the environment'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from sandbox" -f -a "ssh" -d 'Connect to a sandbox over SSH (defaults to the active sandbox)'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from sandbox" -f -a "exec" -d 'Run a single command inside a sandbox (defaults to the active sandbox)'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from sandbox" -f -a "forward" -d 'Forward local ports into a sandbox (defaults to the active sandbox)'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from sandbox" -f -a "destroy" -d 'Destroy a sandbox (defaults to the active sandbox)'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from service" -f -a "list" -d 'List services in the current environment'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from service" -f -a "delete" -d 'Delete a service from an environment'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from service" -f -a "link" -d 'Link a service to the current project'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from service" -f -a "source" -d 'Connect or disconnect a service source'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from service" -f -a "status" -d 'Show deployment status for services'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from service" -f -a "logs" -d 'View logs from a service'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from service" -f -a "redeploy" -d 'Redeploy the latest deployment of a service'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from service" -f -a "restart" -d 'Restart the latest deployment of a service'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from service" -f -a "files" -d 'Manage files in a service filesystem'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from service" -f -a "scale" -d 'Scale a service across regions'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from setup" -f -a "agent" -d 'Install Railway agent skills + MCP server into your editor and log in'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from skills" -f -a "install" -d 'Install Railway agent skills for AI coding tools (Claude Code, Cursor, Codex, OpenCode, GitHub Copilot, Factory Droid, Pi, Antigravity, and all tools that support .agents/skills)'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from skills" -f -a "remove" -d 'Remove Railway skills from all tools'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from ssh" -f -a "config" -d 'Add, preview, or remove an OpenSSH config block for a service'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from ssh" -f -a "keys" -d 'Manage SSH keys registered with Railway'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from telemetry_cmd" -f -a "enable" -d 'Enable telemetry data collection'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from telemetry_cmd" -f -a "disable" -d 'Disable telemetry data collection'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from telemetry_cmd" -f -a "status" -d 'Show current telemetry status'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from tcp-proxy" -f -a "list" -d 'List TCP proxies for a service'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from tcp-proxy" -f -a "create" -d 'Create a TCP proxy for an application port'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from tcp-proxy" -f -a "status" -d 'Show status for a TCP proxy'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from tcp-proxy" -f -a "delete" -d 'Delete a TCP proxy'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from trace" -f -a "enable" -d 'Turn tracing on for a service in the environment, or for every service with --all'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from trace" -f -a "disable" -d 'Turn tracing off for a service in the environment, or for every service with --all'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from trace" -f -a "status" -d 'Show tracing settings and when spans were last exported'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from trace" -f -a "list" -d 'List traces, newest first'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from trace" -f -a "get" -d 'Show the spans of one trace as a tree'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from usage" -f -a "projects" -d 'Show usage by project'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from usage" -f -a "limit" -d 'Show or update usage limits'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from variable" -f -a "list" -d 'List variables for a service'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from variable" -f -a "set" -d 'Set a variable'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from variable" -f -a "delete" -d 'Delete a variable'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from variable" -f -a "edit" -d 'Bulk-edit variables in $EDITOR, then confirm an IaC-style diff'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from waf" -f -a "under-attack" -d 'Manage Under Attack Mode'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from redis" -f -a "ha" -d 'Manage high-availability clustering'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from redis" -f -a "history" -d 'Show the local audit trail of Redis operations'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from functions" -f -a "list" -d 'List functions'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from functions" -f -a "new" -d 'Add a new function'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from functions" -f -a "delete" -d 'Delete a function'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from functions" -f -a "push" -d 'Push a new change to the function'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from functions" -f -a "pull" -d 'Pull changes from the linked function remotely'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from functions" -f -a "link" -d 'Link a function manually'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from project" -f -a "list" -d 'List all projects in your Railway account'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from project" -f -a "link" -d 'Link a project to the current directory'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from project" -f -a "delete" -d 'Delete a project'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from bucket" -f -a "list" -d 'List buckets'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from bucket" -f -a "create" -d 'Create a new bucket'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from bucket" -f -a "delete" -d 'Delete a bucket'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from bucket" -f -a "info" -d 'Show bucket details'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from bucket" -f -a "credentials" -d 'Show or reset S3-compatible credentials'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from bucket" -f -a "rename" -d 'Rename a bucket'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from volume" -f -a "list" -d 'List volumes'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from volume" -f -a "add" -d 'Add a new volume'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from volume" -f -a "delete" -d 'Delete a volume'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from volume" -f -a "update" -d 'Update a volume'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from volume" -f -a "detach" -d 'Detach a volume from a service'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from volume" -f -a "files" -d 'Manage files in a volume'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from volume" -f -a "browse" -d 'Browse files in a volume interactively'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from volume" -f -a "attach" -d 'Attach a volume to a service'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from deployment" -f -a "list" -d 'List deployments for a service with IDs, statuses and other metadata'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from deployment" -f -a "up" -d 'Upload and deploy project from the current directory'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from deployment" -f -a "redeploy" -d 'Redeploy the latest deployment of a service'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from templates" -f -a "search" -d 'Search published templates in the marketplace'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from templates" -f -a "list" -d 'List templates owned by a workspace'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from templates" -f -a "create" -d 'Create an unpublished template from a project'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from templates" -f -a "publish" -d 'Publish or update a template in the marketplace'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from templates" -f -a "unpublish" -d 'Unpublish a published template from the marketplace'
complete -c railway -n "__fish_railway_using_subcommand help; and __fish_seen_subcommand_from templates" -f -a "delete" -d 'Delete a template'
