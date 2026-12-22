---
name: laravel-php
description: Laravel / PHP conventions. Use when working in a PHP or Laravel project (composer.json, artisan, .php).
---

Existing project conventions win over these. Follow the Laravel and PHP versions in composer.json.

- Laravel way first: Eloquent, Form Requests for validation, policies/gates for auth, resource controllers, API Resources for JSON.
- No repository layer over Eloquent unless present. Service class only for logic shared across controllers or jobs.
- Schema via migrations. Never edit an applied migration; add a new one.
- `config()` in code; `env()` only inside config files.
- `$fillable` for mass assignment. Eager-load with `with()` to avoid N+1.
- Slow work in queued jobs.
- Blade `{{ }}` escaping; `{!! !!}` only for trusted HTML. CSRF on forms.
- Tests: Pest or PHPUnit, whichever the project uses. Format: Pint.
- Commands, only when asked: `php artisan test`, `./vendor/bin/pint`, `composer`.
