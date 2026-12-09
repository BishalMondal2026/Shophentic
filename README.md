# Shophentic

**Developer:** Bishal Mondal (bishalmondal.online)  
**Brand:** Shophentic  
**Tech Stack:** React, TypeScript, Tailwind CSS, PHP, MySQL

Shophentic is your trusted destination for authentic product reviews and direct shopping links across a wide range of categories. We help you make confident buying decisions by providing honest reviews and curated recommendations from Amazon and other reputable marketplaces.

## Features

- **Authentic Reviews**: Honest, unbiased product reviews
- **Direct Shopping Links**: Seamless redirects to Amazon and other marketplaces
- **Admin Dashboard**: Full CRUD operations for blog posts and products
- **Responsive Design**: Mobile-first approach with modern UI
- **Dark/Light Mode**: Theme toggle for better user experience
- **SEO Optimized**: Meta tags and structured content

## Tech Stack

### Frontend
- React 18 with TypeScript
- React Router for navigation
- Tailwind CSS for styling
- Shadcn/ui components
- Lucide React icons

### Backend
- PHP with PDO
- MySQL database
- Session-based authentication
- RESTful API endpoints

## Getting Started

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd affiliate-crafter-main
   ```

2. **Install dependencies**
   ```bash
   npm install
   ```

3. **Set up the database**
   - Create MySQL database
   - Import the database schema
   - Update `backend/db.php` with your database credentials

4. **Start development server**
   ```bash
   npm run dev
   ```

## Database Schema

The application uses four main tables:
- `admins`: Admin user authentication
- `posts`: Blog posts and reviews
- `products`: Product information and affiliate links
- `product_pros_cons`: Product pros and cons

## Admin Access

- **Login URL**: `/admin-login` or click the shield icon in navigation
- **Dashboard**: `/admin` (requires authentication)
- **Session Timeout**: 15 minutes of inactivity

## Deployment

1. Build the frontend: `npm run build`
2. Upload files to your web server
3. Configure `.htaccess` for SPA routing
4. Set up database and update credentials

## License

© 2025 Shophentic. All rights reserved.
