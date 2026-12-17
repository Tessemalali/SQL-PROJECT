def triangle_star_pattern(n):
    for i in range(n):
        # spaces decrease by 1 each row
        spaces = " " * (n - i - 1)
        # stars increase by 2 each row (odd numbers: 1, 3, 5, ...)
        stars = "*" * (2 * i + 1)
        print(spaces + stars)

# Example usage:
triangle_star_pattern(5)
