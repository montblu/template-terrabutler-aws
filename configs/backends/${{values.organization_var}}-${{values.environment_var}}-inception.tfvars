bucket       = "${{values.organization_var}}-${{values.environment_var}}-site-inception-tfstate"
encrypt      = true
key          = "${{values.environment_var}}-site-inception.tfstate"
region       = "${{values.region_var}}"
profile      = "${{values.organization_var}}-${{values.environment_var}}"
use_lockfile = true
