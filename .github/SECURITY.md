# Security Policy

## Supported Versions

We actively support the following versions of CodeBangla with security updates:

| Version | Supported          |
| ------- | ------------------ |
| 0.2.x   | :white_check_mark: |
| 0.1.x   | :x:                |

## Reporting a Vulnerability

We take the security of CodeBangla seriously. If you believe you have found a security vulnerability, please report it to us as described below.

### How to Report

**Please do not report security vulnerabilities through public GitHub issues.**

Instead, please report them via one of the following methods:

1. **Email**: Send details to `security@codebangla.org`
2. **GitHub Security Advisory**: Use GitHub's private vulnerability reporting feature
3. **Direct Contact**: Contact the maintainers directly through secure channels

### What to Include

Please include the following information in your report:

- Type of issue (e.g. buffer overflow, SQL injection, cross-site scripting, etc.)
- Full paths of source file(s) related to the manifestation of the issue
- The location of the affected source code (tag/branch/commit or direct URL)
- Any special configuration required to reproduce the issue
- Step-by-step instructions to reproduce the issue
- Proof-of-concept or exploit code (if possible)
- Impact of the issue, including how an attacker might exploit the issue

### Response Timeline

- **Initial Response**: We will acknowledge receipt of your vulnerability report within 72 hours
- **Investigation**: We will investigate and validate the reported vulnerability within 7 days
- **Updates**: We will provide regular updates on our progress every 7 days
- **Resolution**: We aim to resolve critical vulnerabilities within 30 days

### Disclosure Policy

- We practice coordinated disclosure
- We will work with you to understand the scope and impact of the vulnerability
- We will not take legal action against researchers who report vulnerabilities in good faith
- We will credit researchers who report valid vulnerabilities (unless they prefer to remain anonymous)

### Security Measures

CodeBangla implements several security measures:

1. **Code Review**: All code changes are reviewed before merging
2. **Automated Scanning**: Dependencies are automatically scanned for vulnerabilities
3. **Regular Updates**: Dependencies are updated regularly via Dependabot
4. **Secure Distribution**: Packages are signed and distributed through official channels
5. **Access Control**: Repository access is restricted to trusted maintainers

### Scope

This security policy applies to:

- The CodeBangla Python package and all its modules
- Official distribution channels (PyPI, GitHub releases)
- Documentation and example code
- CI/CD infrastructure and automation scripts

### Out of Scope

The following are generally considered out of scope:

- Vulnerabilities in third-party dependencies (report to the respective maintainers)
- Issues in user-provided translation files or custom code
- Denial of service attacks on public services
- Physical security issues
- Social engineering attacks

### Security Best Practices for Users

To use CodeBangla securely:

1. **Keep Updated**: Always use the latest version of CodeBangla
2. **Verify Downloads**: Download only from official sources (PyPI, GitHub releases)
3. **Review Translations**: Carefully review generated Python code before execution
4. **Sandboxing**: Consider running generated code in isolated environments
5. **Input Validation**: Validate and sanitize input files before processing

### Security Features

CodeBangla includes these security features:

- **Input Sanitization**: All input is validated and sanitized
- **Safe Code Generation**: Generated Python code follows secure coding practices
- **Error Handling**: Proper error handling prevents information disclosure
- **No External Dependencies**: Minimal dependency footprint reduces attack surface

### Contact Information

- **Security Email**: security@codebangla.org
- **General Contact**: team@codebangla.org
- **GitHub**: https://github.com/saky-semicolon/codebangla/security

### Acknowledgments

We would like to thank the following researchers for their responsible disclosure of security vulnerabilities:

- No vulnerabilities have been reported yet

---

Thank you for helping keep CodeBangla and our users safe!
