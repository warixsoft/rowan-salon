import type { Config } from "tailwindcss";

const config: Config = {
  content: ["./src/**/*.{js,ts,jsx,tsx,mdx}"],
  theme: {
    extend: {
      colors: {
        row: { blush: "#F4E4E0", ink: "#2C1810", rose: "#A64B4B", cream: "#FBF6F2" },
      },
      fontFamily: { sans: ["var(--font-sans)"], serif: ["var(--font-serif)"] },
    },
  },
  plugins: [],
};
export default config;
