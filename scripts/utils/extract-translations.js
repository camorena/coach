#!/usr/bin/env node

/**
 * This script extracts translation keys from React components using t() function
 * and outputs them to the console in JSON format.
 * 
 * Usage: node extract-translations.js [directory]
 * 
 * Example: node extract-translations.js src/components > translations.json
 */

const fs = require('fs');
const path = require('path');

const directory = process.argv[2] || 'src';
const translationKeyRegex = /t\(['"]([^'"]+)['"](,\s*{[^}]+})?\)/g;
const nestedKeyRegex = /['"]([^'"]+)['"]:\s*['"]([^'"]+)['"]/g;
const jsonKeysRegex = /['"]([^'"]+)['"]/g;

const keys = new Set();
const translations = {};

function processFile(filePath) {
  const content = fs.readFileSync(filePath, 'utf8');
  let match;
  
  // Extract keys from t() function
  while ((match = translationKeyRegex.exec(content)) !== null) {
    const key = match[1];
    keys.add(key);
    
    // Add to nested structure
    const parts = key.split('.');
    let current = translations;
    
    for (let i = 0; i < parts.length; i++) {
      const part = parts[i];
      
      if (i === parts.length - 1) {
        current[part] = part;
      } else {
        if (!current[part]) {
          current[part] = {};
        }
        current = current[part];
      }
    }
  }
  
  // Extract keys from nested structures like { 'key': t('translation') }
  while ((match = nestedKeyRegex.exec(content)) !== null) {
    const key = match[2];
    if (key.includes('.')) {
      keys.add(key);
      
      // Add to nested structure
      const parts = key.split('.');
      let current = translations;
      
      for (let i = 0; i < parts.length; i++) {
        const part = parts[i];
        
        if (i === parts.length - 1) {
          current[part] = part;
        } else {
          if (!current[part]) {
            current[part] = {};
          }
          current = current[part];
        }
      }
    }
  }
}

function processDirectory(directory) {
  const files = fs.readdirSync(directory);
  
  for (const file of files) {
    const filePath = path.join(directory, file);
    const stats = fs.statSync(filePath);
    
    if (stats.isDirectory()) {
      processDirectory(filePath);
    } else if (stats.isFile() && /\.(js|jsx|ts|tsx)$/.test(file)) {
      processFile(filePath);
    }
  }
}

processDirectory(directory);

console.log(JSON.stringify(translations, null, 2));
