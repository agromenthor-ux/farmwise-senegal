/** @type {import('next').NextConfig} */
const nextConfig = {
  images: {
    domains: ['images.unsplash.com', 'firebasestorage.googleapis.com'],
  },
  experimental: {
    optimizePackageImports: ['lucide-react', 'recharts'],
  }
}
module.exports = nextConfig
