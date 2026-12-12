/** @type {import('tailwindcss').Config} */
export default {
  darkMode: 'class',
  content: ['./index.html', './src/**/*.{js,ts,jsx,tsx}'],
  theme: {
    extend: {
      colors: {
        aurex: {
          primary: '#FF2A6D',
          coral: '#FF6B4A',
          violet: '#6C4DFF',
          cyan: '#00D2FF',
          emerald: '#00E599',
          crimson: '#FF4D6D',
          darkCanvas: '#07080D',
          darkSurface: '#11131C',
          darkElevated: '#1A1D2B',
          lightCanvas: '#F6F7FB',
          lightSurface: '#FFFFFF',
          lightElevated: '#EEF0F7',
        },
      },
      fontFamily: {
        sans: ['"Plus Jakarta Sans"', 'Inter', 'sans-serif'],
        mono: ['"JetBrains Mono"', 'monospace'],
      },
    },
  },
  plugins: [],
};
