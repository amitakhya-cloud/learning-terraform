
# Lab 09 — Terraform Functions & Expressions Revision

Use this file for short revision sessions. Try the questions before checking the answer key.

## 1. Quick reference

| Need to… | Use |
|---|---|
| Change string case | `upper()` / `lower()` |
| Count characters or elements | `length()` |
| Join a list into a string / split a string into a list | `join()` / `split()` |
| Retrieve a map value by key | `lookup()` |
| Check whether a list contains a value | `contains()` |
| Select between two values | Conditional `? :` |
| Return the first non-null, non-empty string | `coalesce()` |
| Use a fallback if an expression errors | `try()` |
| Test whether an expression can be evaluated | `can()` |
| Transform or filter a collection | `for` expression |

## 2. Core patterns

### Map lookupa

```hcl
locals {
  instance_types = {
    dev  = "t3.micro"
    test = "t3.small"
    prod = "t3.large"
  }
}

output "production_instance_type" {
  value = lookup(local.instance_types, "prod")
}
```

Returns `"t3.large"`. A fallback can be supplied as a third argument:

```hcl
lookup(local.instance_types, "staging", "t3.nano")
```

Returns `"t3.nano"` because `"staging"` is not a key in the map.

### Conditional expression

```hcl
var.environment == "prod" ? "t3.large" : "t3.micro"
```

If the condition is true, return the value before `:`. Otherwise, return the value after `:`.

### `coalesce()`, `try()`, and `can()`

```hcl
coalesce("", null, "test", "production")
```

Returns `"test"`: the first non-null, non-empty string.

```hcl
try(local.application_config.port, 8080)
```

Returns the port if that expression succeeds; otherwise, returns `8080`.

```hcl
can(local.application_config.port)
```

Returns `true` if the expression can be evaluated successfully, otherwise `false`.

### `for` expressions

Transform a list:

```hcl
[for env in local.environments : upper(env)]
```

Filter a list:

```hcl
[for env in local.environments : upper(env) if env == "prod"]
```

Transform a map into a list of values:

```hcl
[for environment, instance_type in local.instance_types : instance_type]
```

Transform a map into another map:

```hcl
{
  for environment, instance_type in local.instance_types :
  environment => upper(instance_type)
}
```

Filter a map:

```hcl
{
  for environment, instance_type in local.instance_types :
  environment => instance_type
  if environment == "prod"
}
```

Remember:
- `[]` produces a list/tuple.
- `{}` with `key => value` produces a map/object.
- The expression after `:` determines what each result element contains.
- `if` filters which elements are included.
- When a `for` expression produces an ordered result from a map, Terraform sorts the map keys lexically.

## 3. Active recall — answer before checking

1. Which function retrieves a map value using a key?
2. Which function checks whether a list contains an item?
3. What does `coalesce("", "", "prod", "dev")` return?
4. What is the difference between `try()` and `can()`?
5. What does `var.environment == "prod" ? "t3.large" : "t3.micro"` return when the environment is `"dev"`?
6. In a `for` expression, what does the `if` clause do?
7. What does `environment => instance_type` construct?
8. What is the difference between these expressions?

   ```hcl
   [for env, type in local.instance_types : type]
   ```

   ```hcl
   {for env, type in local.instance_types : env => type}
   ```

## 4. Mini practice

Given:

```hcl
locals {
  instance_types = {
    dev  = "t3.micro"
    test = "t3.small"
    prod = "t3.large"
  }
}
```

Write Terraform expressions to:

1. Retrieve the `prod` instance type as a single string.
2. Return `"t3.large"` for `prod`, and `"t3.micro"` for any other environment.
3. Create a list of all instance type values.
4. Create a list containing only the production instance type.
5. Create a map containing only the `prod` key and its value.
6. Create a list of strings such as `"dev: t3.micro"` for every map entry.

## 5. Locals-focused challenge — build an environment configuration

Create a new file, `locals_challenge.tf`, in `labs/09-functions`.

Use `locals` to define:

- A map of instance types for `dev`, `test`, and `prod`.
- A list of environment names.
- A local value for the selected environment, initially `"test"`.

Then create these outputs using your locals:

1. `selected_instance_type` — look up the instance type for the selected environment.
2. `environment_summary` — a string such as `"test: t3.small"`.
3. `all_instance_types` — a list of all instance type values.
4. `production_only` — a map containing only the production entry.
5. `uppercase_environments` — a list of environment names in uppercase.

**Rules:**
- Use `locals` to define the data once, then refer to it with `local.<name>`.
- Use `lookup()` for the selected instance type.
- Use `for` expressions for the list and map transformations.
- Do not hard-code the same instance type in multiple outputs.

**Test:** Change the selected environment from `"test"` to `"prod"` and confirm that `selected_instance_type` and `environment_summary` change accordingly.

## 6. Answer key

### Active recall

1. `lookup()`
2. `contains()`
3. `"prod"`
4. `try()` returns a fallback when an expression errors; `can()` returns a Boolean indicating whether an expression can be evaluated.
5. `"t3.micro"`
6. It filters which elements are included in the result.
7. A key-value pair in the resulting map.
8. The first expression creates a list of values; the second creates a map of key-value pairs.

### Mini practice examples

1. `lookup(local.instance_types, "prod")`
2. `var.environment == "prod" ? "t3.large" : "t3.micro"`
3. `[for env, type in local.instance_types : type]`
4. `[for env, type in local.instance_types : type if env == "prod"]`
5. `{for env, type in local.instance_types : env => type if env == "prod"}`
6. `[for env, type in local.instance_types : "${env}: ${type}"]`

### Locals challenge answer

One valid solution is:

```hcl
locals {
  instance_types = {
    dev  = "t3.micro"
    test = "t3.small"
    prod = "t3.large"
  }

  environments         = ["dev", "test", "prod"]
  selected_environment = "test"

  selected_instance_type = lookup(
    local.instance_types,
    local.selected_environment,
    "t3.micro"
  )

  environment_summary = "${local.selected_environment}: ${local.selected_instance_type}"

  all_instance_types = [
    for environment, instance_type in local.instance_types : instance_type
  ]

  production_only = {
    for environment, instance_type in local.instance_types :
    environment => instance_type
    if environment == "prod"
  }

  uppercase_environments = [
    for environment in local.environments : upper(environment)
  ]
}

output "selected_instance_type" {
  value = local.selected_instance_type
}

output "environment_summary" {
  value = local.environment_summary
}

output "all_instance_types" {
  value = local.all_instance_types
}

output "production_only" {
  value = local.production_only
}

output "uppercase_environments" {
  value = local.uppercase_environments
}
```

With `selected_environment = "test"`, the key outputs are:

```text
selected_instance_type = "t3.small"
environment_summary    = "test: t3.small"
```

After changing it to `"prod"`:

```text
selected_instance_type = "t3.large"
environment_summary    = "prod: t3.large"
```

The other outputs remain the same.

## 7. Suggested revision routine

- First pass: answer the active-recall questions without looking at the quick reference.
- Second pass: complete the mini practice in `main.tf`, run `terraform fmt` and `terraform validate`, then inspect the outputs.
- Third pass: attempt the locals challenge in `locals_challenge.tf` without copying the earlier examples.
- If you get stuck, look up only the relevant section, close the file, and try again.

The goal is to recognise what the problem requires and choose the right Terraform expression—not to memorise every function name perfectly.
