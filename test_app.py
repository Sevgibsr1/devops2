"""
Basit test dosyası - CI/CD pipeline için
"""
import unittest
import sys
import os

# app.py'yi import etmek için path ekle
sys.path.insert(0, os.path.dirname(__file__))

from app import app

class TestApp(unittest.TestCase):
    """Uygulama testleri"""
    
    def setUp(self):
        """Her test öncesi çalışır"""
        self.app = app.test_client()
        self.app.testing = True
        
    def test_health_endpoint(self):
        """Health check endpoint testi"""
        response = self.app.get('/health')
        self.assertEqual(response.status_code, 200)
        data = response.get_json()
        self.assertEqual(data['status'], 'healthy')
        self.assertIn('timestamp', data)
        
    def test_info_endpoint(self):
        """Info endpoint testi"""
        response = self.app.get('/api/info')
        self.assertEqual(response.status_code, 200)
        data = response.get_json()
        self.assertIn('app_name', data)
        self.assertIn('version', data)
        
    def test_counter_endpoint(self):
        """Counter endpoint testi"""
        response = self.app.get('/api/counter')
        self.assertEqual(response.status_code, 200)
        data = response.get_json()
        self.assertIn('counter', data)
        
    def test_increment_endpoint(self):
        """Increment endpoint testi"""
        response = self.app.post('/api/increment')
        self.assertEqual(response.status_code, 200)
        data = response.get_json()
        self.assertIn('counter', data)
        self.assertIn('message', data)
        
    def test_reset_endpoint(self):
        """Reset endpoint testi"""
        response = self.app.post('/api/reset')
        self.assertEqual(response.status_code, 200)
        data = response.get_json()
        self.assertEqual(data['counter'], 0)

if __name__ == '__main__':
    unittest.main()

