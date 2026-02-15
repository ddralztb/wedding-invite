#!/bin/bash

# 1. Create the Directory Structure
echo "🏗️  Scaffolding directory structure..."
mkdir -p src/assets
mkdir -p src/components/ui
mkdir -p src/components/layout
mkdir -p src/features/hero
mkdir -p src/features/story
mkdir -p src/features/rsvp
mkdir -p src/features/location
mkdir -p src/hooks
mkdir -p src/utils
mkdir -p src/styles
mkdir -p .github/workflows

# 2. Create Placeholder Components (so the App compiles immediately)
echo "🧩 Creating placeholder components..."

# UI Placeholder
cat > src/components/ui/Button.tsx <<EOF
import React from 'react';
export const Button = ({ children, onClick }: { children: React.ReactNode; onClick?: () => void }) => (
  <button onClick={onClick} className="px-4 py-2 bg-blue-500 text-white rounded hover:bg-blue-600 transition">
    {children}
  </button>
);
EOF

# Layout Placeholder
cat > src/components/layout/SectionWrapper.tsx <<EOF
import React from 'react';
export const SectionWrapper = ({ children, id }: { children: React.ReactNode; id?: string }) => (
  <section id={id} className="min-h-screen w-full p-8 flex flex-col justify-center items-center">
    {children}
  </section>
);
EOF

# Feature: Hero
cat > src/features/hero/Hero.tsx <<EOF
import { SectionWrapper } from '../../components/layout/SectionWrapper';
export const Hero = () => (
  <SectionWrapper id="hero">
    <h1 className="text-5xl font-bold mb-4">David & Partner</h1>
    <p className="text-xl">Save the Date</p>
  </SectionWrapper>
);
EOF

# Feature: Story
cat > src/features/story/Story.tsx <<EOF
import { SectionWrapper } from '../../components/layout/SectionWrapper';
export const Story = () => (
  <SectionWrapper id="story">
    <h2 className="text-3xl font-bold">Our Story</h2>
    <p>How it all began...</p>
  </SectionWrapper>
);
EOF

# Feature: RSVP
cat > src/features/rsvp/RSVP.tsx <<EOF
import { SectionWrapper } from '../../components/layout/SectionWrapper';
import { Button } from '../../components/ui/Button';
export const RSVP = () => (
  <SectionWrapper id="rsvp">
    <h2 className="text-3xl font-bold mb-4">RSVP</h2>
    <Button onClick={() => alert('RSVP Clicked')}>Confirm Attendance</Button>
  </SectionWrapper>
);
EOF

# Feature: Location
cat > src/features/location/Location.tsx <<EOF
import { SectionWrapper } from '../../components/layout/SectionWrapper';
export const Location = () => (
  <SectionWrapper id="location">
    <h2 className="text-3xl font-bold">Location</h2>
    <p>See you there!</p>
  </SectionWrapper>
);
EOF

# 3. Overwrite App.tsx to use the new structure
echo "🚀 Wiring up App.tsx..."
cat > src/App.tsx <<EOF
import { Hero } from './features/hero/Hero';
import { Story } from './features/story/Story';
import { RSVP } from './features/rsvp/RSVP';
import { Location } from './features/location/Location';
import './App.css';

function App() {
  return (
    <main className="w-full min-h-screen">
      <Hero />
      <Story />
      <Location />
      <RSVP />
    </main>
  );
}

export default App;
EOF

# 4. Create the CI/CD Pipeline (GitHub Actions)
echo "🤖 Generating CI/CD Workflow..."
cat > .github/workflows/deploy.yml <<EOF
name: Production Build & Deploy

on:
  push:
    branches:
      - main

jobs:
  build-and-deploy:
    runs-on: ubuntu-latest

    steps:
      # 1. Checkout Code
      - name: Checkout 🛎️
        uses: actions/checkout@v4

      # 2. Install Node & Dependencies
      - name: Setup Node.js ⚙️
        uses: actions/setup-node@v4
        with:
          node-version: '20'
          cache: 'npm'
      
      - name: Install Dependencies 📦
        run: npm ci

      # 3. Lint & Test (Quality Control)
      # - name: Linting 🔍
      #   run: npm run lint

      # 4. Build the Project
      - name: Build 🏗️
        run: npm run build

      # 5. Deploy to Hostinger via FTP
      # NOTE: You must set these secrets in your GitHub Repo Settings
      - name: FTP Deploy 🚀
        uses: SamKirkland/FTP-Deploy-Action@v4.3.4
        with:
          server: \${{ secrets.FTP_SERVER }}
          username: \${{ secrets.FTP_USERNAME }}
          password: \${{ secrets.FTP_PASSWORD }}
          local-dir: ./dist/
          server-dir: ./public_html/
EOF

echo "✅ Setup Complete! Your project is structured and ready."
echo "👉 Run 'npm run dev' to see the new structure."