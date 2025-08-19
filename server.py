#!/usr/bin/env python3
"""
Simple HTTP server for serving static files.
Supports basic static file serving with proper MIME types.
"""

import http.server
import socketserver
import os
import sys
import signal
import logging
from pathlib import Path

# Configure logging
logging.basicConfig(
    level=logging.INFO,
    format='%(asctime)s - %(levelname)s - %(message)s'
)
logger = logging.getLogger(__name__)

class StaticFileHandler(http.server.SimpleHTTPRequestHandler):
    """Custom handler with better logging and error handling."""
    
    def __init__(self, *args, **kwargs):
        super().__init__(*args, directory=kwargs.pop('directory', None), **kwargs)
    
    def log_message(self, format, *args):
        """Override to use proper logging instead of print."""
        logger.info(f"{self.address_string()} - {format % args}")
    
    def end_headers(self):
        """Add security headers."""
        self.send_header('X-Content-Type-Options', 'nosniff')
        self.send_header('X-Frame-Options', 'DENY')
        self.send_header('X-XSS-Protection', '1; mode=block')
        super().end_headers()

def signal_handler(signum, frame):
    """Handle graceful shutdown."""
    logger.info("Received shutdown signal. Stopping server...")
    sys.exit(0)

def main():
    """Main server function."""
    # Configuration
    PORT = int(os.environ.get('PORT', 80))
    HOST = os.environ.get('HOST', '0.0.0.0')
    STATIC_DIR = os.environ.get('STATIC_DIR', './static')
    
    # Ensure static directory exists
    static_path = Path(STATIC_DIR)
    if not static_path.exists():
        static_path.mkdir(parents=True, exist_ok=True)
        logger.warning(f"Created static directory: {static_path.absolute()}")
    
    # Change to static directory
    os.chdir(static_path)
    
    # Set up signal handlers for graceful shutdown
    signal.signal(signal.SIGINT, signal_handler)
    signal.signal(signal.SIGTERM, signal_handler)
    
    # Create server
    try:
        with socketserver.TCPServer((HOST, PORT), StaticFileHandler) as httpd:
            logger.info(f"Server starting on http://{HOST}:{PORT}")
            logger.info(f"Serving files from: {static_path.absolute()}")
            logger.info("Press Ctrl+C to stop the server")
            
            httpd.serve_forever()
            
    except OSError as e:
        if e.errno == 98:  # Address already in use
            logger.error(f"Port {PORT} is already in use. Please choose a different port.")
        else:
            logger.error(f"Failed to start server: {e}")
        sys.exit(1)
    except Exception as e:
        logger.error(f"Unexpected error: {e}")
        sys.exit(1)

if __name__ == "__main__":
    main()
