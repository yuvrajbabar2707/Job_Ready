#!/usr/bin/env python3
"""
Simple HTTP Server for JobReady Project
This serves the JSP files as HTML for quick preview
"""

import http.server
import socketserver
import os
import webbrowser
from pathlib import Path

# Configuration
PORT = 8080
WEBAPP_DIR = "src/main/webapp"

class MyHTTPRequestHandler(http.server.SimpleHTTPRequestHandler):
    def end_headers(self):
        self.send_header('Cache-Control', 'no-store, no-cache, must-revalidate')
        self.send_header('Expires', '0')
        super().end_headers()

def main():
    # Change to webapp directory
    webapp_path = Path(__file__).parent / WEBAPP_DIR
    os.chdir(webapp_path)
    
    print("╔════════════════════════════════════════════════════════╗")
    print("║          JOBREADY - DEVELOPMENT SERVER                ║")
    print("╚════════════════════════════════════════════════════════╝")
    print()
    print(f"📂 Serving from: {webapp_path}")
    print(f"🌐 Server running at: http://localhost:{PORT}/")
    print()
    print("✨ Your JobReady Portal Pages:")
    print("   • Home:      http://localhost:8080/index.jsp")
    print("   • Jobs:      http://localhost:8080/jobs.jsp")
    print("   • Post Job:  http://localhost:8080/addjob.jsp")
    print("   • Admin:     http://localhost:8080/admin.jsp")
    print("   • About:     http://localhost:8080/about.jsp")
    print("   • Contact:   http://localhost:8080/contact.jsp")
    print("   • Profile:   http://localhost:8080/profile.jsp")
    print("   • Companies: http://localhost:8080/companies.jsp")
    print("   • FAQ:       http://localhost:8080/faq.jsp")
    print()
    print("⚠️  Note: Servlets won't work (AddJob, ApplyJob)")
    print("    But you can see all the beautiful UI!")
    print()
    print("Press Ctrl+C to stop the server")
    print("═══════════════════════════════════════════════════════")
    print()
    
    # Start server
    with socketserver.TCPServer(("", PORT), MyHTTPRequestHandler) as httpd:
        # Open browser
        webbrowser.open(f'http://localhost:{PORT}/index.jsp')
        
        try:
            httpd.serve_forever()
        except KeyboardInterrupt:
            print("\n\n🛑 Server stopped!")
            print("Thanks for using JobReady!")

if __name__ == "__main__":
    main()
