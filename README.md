This repository provides a ready-to-use Docker setup for PHP development, including optional Laravel support.

The stack includes **PHP-FPM**, **Nginx** and **MySQL** with all configurations optimized for local development.

**- Clone the repository**

```bash
git clone https://github.com/alishoff/php-dockerized.git
cd php-dockerized
```

**- Create a .env file**

Copy `.env.example` and set your database credentials.

**- Update hosts file**

```bash
127.0.0.1 app.local
```

**- Start the containers**

```bash
docker compose up nginx -d
```

Now you can access the app via: `http://app.local`

If you want to install **Laravel** instead of plain PHP:

- Remove the default `index.php` file from the `src` directory
- Change the Nginx (default.conf) root path to: `/var/www/app.local/public`
- Restart Nginx: `docker compose restart nginx`
- Install Laravel: `docker compose exec php composer create-project laravel/laravel .`
- Check Artisan: `docker compose exec php php artisan`
