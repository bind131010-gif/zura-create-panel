import "./globals.css";
import type { Metadata } from "next";
export const metadata: Metadata = {title:"ZURA CREATE PANEL",description:"Panel pengelolaan proses pendaftaran akun melalui alur resmi Google"};
export default function RootLayout({children}:{children:React.ReactNode}){return <html lang="id"><body>{children}</body></html>}