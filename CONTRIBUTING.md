# Contributing to SQL Learning Project

Thank you for your interest in contributing! This document provides guidelines for contributing to this project.

## How to Contribute

### Reporting Issues

- Check if the issue already exists
- Provide clear description of the problem
- Include steps to reproduce (if applicable)
- Mention your MySQL version and environment

### Suggesting Enhancements

- Clearly describe the enhancement
- Explain why it would be useful
- Provide examples if possible

### Pull Requests

1. **Fork the repository**
2. **Create a feature branch**
   ```bash
   git checkout -b feature/your-feature-name
   ```

3. **Make your changes**
   - Follow the existing code style
   - Add comments to complex queries
   - Test your SQL queries thoroughly

4. **Commit your changes**
   ```bash
   git commit -m "Add: brief description of changes"
   ```

5. **Push to your fork**
   ```bash
   git push origin feature/your-feature-name
   ```

6. **Open a Pull Request**
   - Provide a clear description
   - Reference any related issues

## SQL Style Guidelines

- Use uppercase for SQL keywords (SELECT, FROM, WHERE, etc.)
- Use lowercase for table and column names
- Indent nested queries properly
- Add comments for complex logic
- Use meaningful aliases
- Format dates consistently

### Example:

```sql
-- Good
SELECT
    customer_id,
    name AS customer_name,
    email
FROM customers
WHERE created_at >= '2024-01-01'
ORDER BY name;

-- Avoid
select customer_id,name,email from customers where created_at>='2024-01-01';
```

## Adding New Learning Levels

If you want to add a new level:

1. Create a new file: `level_XX_topic_name.sql`
2. Include 10-20 progressive examples
3. Add comments explaining each query
4. Update the README.md with the new level
5. Test all queries against the sample database

## Questions?

Feel free to open an issue for any questions or clarifications.

Thank you for contributing! 🎉
