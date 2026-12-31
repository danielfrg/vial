default:
    @just --list

# Run all tests
test:
    blood test

# Everything: tests, type checks and lint
check:
    blood test
    blood check
    blood lint
