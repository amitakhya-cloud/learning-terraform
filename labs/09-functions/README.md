erraform Lab 09 — Functions and Expressions Cheat Sheet
1. String functions
Function	Purpose	Example	Result
upper()	Converts to uppercase	upper("dev")	"DEV"
lower()	Converts to lowercase	lower("PROD")	"prod"
length()	Counts characters or collection elements	length("terraform")	9

output "uppercase" {
  value = upper("terraform")
}

output "lowercase" {
  value = lower("TERRAFORM")
}

output "name_length" {
  value = length("terraform")
}


2. List and string conversion
Function	Purpose	Example	Result
join()	Converts a list into a string	join("-", ["dev", "aws"])	"dev-aws"
split()	Splits a string into a list	split("-", "dev-aws")	["dev", "aws"]

output "joined_name" {
  value = join("-", ["dev", "aws", "terraform"])
}

output "split_name" {
  value = split("-", "dev-aws-terraform")
}


Remember:
- join() = list → string
- split() = string → list
3. Map functions
A map stores key-value pairs.
locals {
  instance_types = {
    dev  = "t3.micro"
    test = "t3.small"
    prod = "t3.large"
  }
}


lookup() — retrieve a value using a key
output "production_instance_type" {
  value = lookup(local.instance_types, "prod")
}


Result: "t3.large"

With a fallback:
output "unknown_instance_type" {
  value = lookup(local.instance_types, "staging", "t3.nano")
}


Result: "t3.nano"

Think of lookup() as asking: "Find the value associated with this key. If it doesn't exist, use this fallback."
4. Collection checking
contains() — check whether a list contains an element
output "prod_exists" {
  value = contains(["dev", "test", "prod"], "prod")
}


Result: true
output "staging_exists" {
  value = contains(["dev", "test", "prod"], "staging")
}


Result: false

It returns a Boolean, not the matching value.
5. Conditional expressions
Syntax:
condition ? value_if_true : value_if_false


Example:
variable "environment" {
  type    = string
  default = "prod"
}

output "selected_instance_type" {
  value = var.environment == "prod" ? "t3.large" : "t3.micro"
}


Environment	Result
prod	t3.large
dev	t3.micro
test	t3.micro

Think of this as an if/else expression.
6. Handling optional and missing values
Function	What it does	Example
coalesce()	Returns the first non-null, non-empty string	coalesce("", "prod", "dev")
try()	Returns the first expression that doesn't produce an error	try(local.config.port, 8080)
can()	Tests whether an expression can be evaluated	can(local.config.port)

Examples:
# First non-empty string
output "preferred_environment" {
  value = coalesce("", "", "production", "development")
}

# Fallback if attribute doesn't exist
output "application_port" {
  value = try(local.application_config.port, 8080)
}

# Returns true or false
output "port_exists" {
  value = can(local.application_config.port)
}


Important distinctions:
- coalesce() handles null and empty strings.
- try() handles evaluation errors and returns a fallback expression.
- can() checks whether an expression succeeds; it returns true or false.
7. for expressions — transforming collections
This is where Terraform becomes particularly powerful.
A. Transform a list
locals {
  environments = ["dev", "test", "prod"]

  uppercase_environments = [
    for env in local.environments : upper(env)
  ]
}

output "uppercase_environments" {
  value = local.uppercase_environments
}


Result:
["DEV", "TEST", "PROD"]


Syntax:
[for temporary_variable in collection : transformation]


- env is a temporary iteration variable.
- Terraform processes each element.
- upper() transforms each element.
- The result is a new list.
B. Filter a list
locals {
  production_environments = [
    for env in local.environments : upper(env)
    if env == "prod"
  ]
}


Result:
["PROD"]


The if clause filters the elements included in the resulting collection.
C. Transform a map
locals {
  environment_instance_types = {
    for environment, instance_type in local.instance_types :
    environment => upper(instance_type)
  }
}


Result:
{
  dev  = "T3.MICRO"
  test = "T3.SMALL"
  prod = "T3.LARGE"
}


Here:
- environment = map key.
- instance_type = map value.
- => associates the resulting value with its key.
- upper() performs the transformation.
D. Filter a map
output "production_instance_type" {
  value = {
    for environment, instance_type in local.instance_types :
    environment => instance_type
    if environment == "prod"
  }
}


Result:
{
  prod = "t3.large"
}


Notice that this is still a map, not a string.

To retrieve only the string value, use:
output "production_instance_type" {
  value = lookup(local.instance_types, "prod")
}


Result:
"t3.large"


This distinction is worth remembering:
- for expression → transforms or filters a collection.
- lookup() → retrieves an individual map value.

8. Quick syntax reference
Syntax	Meaning
var.environment	Access an input variable
local.instance_types	Access a local value
==	Equality comparison
? :	Conditional selection
=>	Map key-value construction inside a for expression
[]	List
{}	Map/object block or expression, depending on context
""	String literal
null	Null value
#	Comment

A common mistake: Terraform interprets an unquoted value such as t3.micro as a reference, not a string. Use "t3.micro".

9. Which function should I use?
This is probably the most useful section to revisit when you forget a function.
What you want to do	Use
Change text to uppercase	upper()
Change text to lowercase	lower()
Count characters or elements	length()
Join list elements into text	join()
Split text into a list	split()
Find a value using a map key	lookup()
Check whether a list contains a value	contains()
Choose a value based on a condition	? :
Find the first non-empty string	coalesce()
Provide a fallback when an expression errors	try()
Check whether an expression is valid	can()
Transform or filter a collection	for expression

10. Active recall — test yourself
Don't run Terraform for these questions initially. Try answering from memory, then check your answers by writing the expressions.