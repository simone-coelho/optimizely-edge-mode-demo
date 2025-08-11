#!/usr/bin/env python3
"""
Simple HTTP server for testing Edge Mode demo pages locally.
Runs on port 8080 by default.
"""

import http.server
import socketserver
import sys

PORT = 8080

class MyHTTPRequestHandler(http.server.SimpleHTTPRequestHandler):
    def end_headers(self):
        # Add CORS headers for Edge Agent testing
        self.send_header('Access-Control-Allow-Origin', '*')
        self.send_header('Access-Control-Allow-Methods', 'GET, POST, OPTIONS')
        self.send_header('Access-Control-Allow-Headers', '*')
        super().end_headers()

    def do_OPTIONS(self):
        self.send_response(200)
        self.end_headers()

if __name__ == "__main__":
    if len(sys.argv) > 1:
        PORT = int(sys.argv[1])
    
    with socketserver.TCPServer(("", PORT), MyHTTPRequestHandler) as httpd:
        print(f"🚀 Serving Edge Mode demo pages at http://localhost:{PORT}")
        print(f"📍 URLs:")
        print(f"   Control: http://localhost:{PORT}/index.html")
        print(f"   Variation A: http://localhost:{PORT}/homepage-v1.html")
        print(f"   Variation B: http://localhost:{PORT}/homepage-v2.html")
        print(f"\n⚡ Ready for Edge Mode testing!")
        print(f"Press Ctrl+C to stop...")
        httpd.serve_forever()