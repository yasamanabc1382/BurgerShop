BURGERSHOP - PHP & MYSQL FOOD ORDERING WEBSITE
================================================

FEATURES
- English LTR customer website using the original local food photos.
- Menu categories, search, product detail pages and featured items.
- Registration, login, logout and customer order history.
- Session-based shopping cart with quantity editing and removal.
- Checkout, delivery details, order creation and demo payment simulation.
- Admin dashboard, product management, order status management and customer directory.
- Responsive customer pages and admin panel.

INSTALLATION (XAMPP / WINDOWS)
1. Extract this folder into C:\xampp\htdocs\BurgerShop
2. Start Apache and MySQL from XAMPP.
3. Open http://localhost/phpmyadmin
4. Import database/burger_shop.sql. It creates the burger_shop database and sample data.
5. If your MySQL username/password differs, edit config.php.
6. Open http://localhost/BurgerShop/

ADMIN LOGIN
Email: admin@burgershop.test
Password: Admin123!

SAMPLE CUSTOMER LOGIN
Email: olivia@example.com
Password: Admin123!

IMPORTANT
- Checkout currently uses a DEMO payment simulation. It does not connect to a bank,
  charge a card, or verify a real payment. Cash on delivery is also available as a
  recorded order option.
- For a real payment gateway, integrate a provider available in your country and
  verify payment callbacks server-side before marking orders paid.
- Change the default admin password before putting this website online.
- Change BASE_URL in config.php if you use a different project folder name.
- Change currency formatting in includes/functions.php if needed.
- This is a portfolio/demo application, not production-hardened e-commerce software.
