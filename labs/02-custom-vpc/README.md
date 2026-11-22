## For the below tests, only terraform commands were used
# Test 1:
- Created AWS VPC. Corrected the placement of tags

# Test 2:
- Created AWS VPC and subnet. Initially, use of hyphen in name did not work, Google suggested using underscore. Now, using hyphens also work

# Test 3:
- Create subnet and internet gateway

# Test 4:
- Created route table. Learnt about set of object required instead of map created by syntax error -- used route = {}. Should be route []

# Test 5:
- Created Security groups