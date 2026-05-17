#!/usr/bin/env python3
import os
import sys

def rename_directory(old_path, new_path):
    """Rename directory from old_path to new_path"""
    try:
        if not os.path.exists(old_path):
            print(f"✗ Source directory not found: {old_path}")
            return False
        
        if os.path.exists(new_path):
            print(f"✗ Destination already exists: {new_path}")
            return False
        
        os.rename(old_path, new_path)
        print(f"✓ Successfully renamed:")
        print(f"  From: {old_path}")
        print(f"  To:   {new_path}")
        return True
    except Exception as e:
        print(f"✗ Error renaming {old_path}: {type(e).__name__}: {e}")
        return False

def main():
    print("=" * 70)
    print("Package Migration: Renaming directories from 'adl' to 'data'")
    print("=" * 70)
    print()
    
    # Define directories to rename
    renames = [
        (
            r"C:\Users\HP\workspace\Hack\sivaraj\develop\smartbatch-data-service\src\main\java\com\smartbadge\adl",
            r"C:\Users\HP\workspace\Hack\sivaraj\develop\smartbatch-data-service\src\main\java\com\smartbadge\data"
        ),
        (
            r"C:\Users\HP\workspace\Hack\sivaraj\develop\smartbatch-data-service\src\test\java\com\smartbadge\adl",
            r"C:\Users\HP\workspace\Hack\sivaraj\develop\smartbatch-data-service\src\test\java\com\smartbadge\data"
        )
    ]
    
    all_success = True
    for old_path, new_path in renames:
        if not rename_directory(old_path, new_path):
            all_success = False
        print()
    
    if all_success:
        print("=" * 70)
        print("✓ All directories renamed successfully!")
        print("=" * 70)
        return 0
    else:
        print("=" * 70)
        print("✗ Some renames failed. Please check the errors above.")
        print("=" * 70)
        return 1

if __name__ == "__main__":
    sys.exit(main())
