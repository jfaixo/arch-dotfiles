#!/usr/bin/env python3
import os
import subprocess
import json
from pathlib import Path

HOME = os.path.expanduser("~")
IGNORE_FILE = os.path.join(HOME, ".config/waybar/git-status-ignore")

def load_ignores():
    ignores = {
        ".git", ".cache", "node_modules", "target", "build", "dist", "out",
        "__pycache__", ".venv", ".idea", ".vscode", ".gradle", ".build",
        "bin", "obj", ".DS_Store"
    }
    if os.path.exists(IGNORE_FILE):
        with open(IGNORE_FILE, "r") as f:
            for line in f:
                line = line.strip()
                if line and not line.startswith("#"):
                    ignores.add(line)
    return ignores

GLOBAL_IGNORE = load_ignores()

def get_git_status(repo_path):
    try:
        status = subprocess.check_output(
            ["git", "status", "--porcelain"],
            cwd=repo_path,
            stderr=subprocess.DEVNULL
        ).decode().strip()
        dirty_files = [line[3:] for line in status.split("\n") if line.strip()]
        is_dirty = len(dirty_files) > 0

        unpushed = 0
        try:
            unpushed_str = subprocess.check_output(
                ["git", "rev-list", "--count", "@{u}..HEAD"],
                cwd=repo_path,
                stderr=subprocess.DEVNULL
            ).decode().strip()
            unpushed = int(unpushed_str)
        except subprocess.CalledProcessError:
            remotes = subprocess.check_output(
                ["git", "remote"],
                cwd=repo_path,
                stderr=subprocess.DEVNULL
            ).decode().strip()
            if remotes:
                try:
                    subprocess.check_call(["git", "rev-parse", "HEAD"], cwd=repo_path, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
                    unpushed = 1 
                except subprocess.CalledProcessError:
                    unpushed = 0
        return is_dirty, unpushed, dirty_files
    except Exception:
        return False, 0, []

def is_ignored(repo_path, path):
    try:
        rel_path = os.path.relpath(path, repo_path)
        if rel_path == "." or not rel_path: return False
        check_path = rel_path
        if os.path.isdir(path) and not check_path.endswith("/"):
            check_path += "/"
        subprocess.check_call(["git", "check-ignore", "-q", check_path], cwd=repo_path, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        return True
    except subprocess.CalledProcessError:
        return False

def scan():
    results = {}
    
    def walk_folder(current_root, in_repo_path=None, parent_is_orphan=False):
        rel_root = os.path.relpath(current_root, HOME)
        if rel_root == ".": rel_root = ""
        
        folder_name = os.path.basename(current_root)
        if folder_name in GLOBAL_IGNORE and rel_root != "":
            return

        # 1. Check if this is a repo
        is_repo = os.path.isdir(os.path.join(current_root, ".git"))
        current_in_repo = in_repo_path
        current_orphan = parent_is_orphan
        
        if is_repo:
            is_dirty, unpushed, dirty_files = get_git_status(current_root)
            if is_dirty or unpushed > 0:
                key = rel_root if rel_root else "Home"
                reasons = []
                if is_dirty:
                    files_str = ", ".join(dirty_files[:5])
                    if len(dirty_files) > 5: files_str += "..."
                    reasons.append(f"dirty ({len(dirty_files)} files: {files_str})")
                if unpushed > 0:
                    reasons.append(f"{unpushed} unpushed commits")
                results[key] = reasons
            current_in_repo = current_root
            current_orphan = False # Repos are not orphans
            
        # 2. Check for orphan status
        is_orphaned_now = False
        if not current_in_repo:
            is_orphaned_now = True
        elif current_in_repo == HOME and is_ignored(HOME, current_root):
            is_orphaned_now = True
            
        # 3. Report orphan files if this is a NEW orphan root
        if is_orphaned_now and not parent_is_orphan:
            orphan_files = []
            try:
                for f in os.listdir(current_root):
                    if f.startswith(".") or f in GLOBAL_IGNORE: continue
                    f_path = os.path.join(current_root, f)
                    if os.path.isfile(f_path):
                        orphan_files.append(f)
            except PermissionError: pass
            
            if orphan_files:
                key = rel_root if rel_root else "Home"
                if key not in results: results[key] = []
                files_to_add = [f"{f} (not in a git repo)" for f in orphan_files[:5]]
                if len(orphan_files) > 5:
                    files_to_add.append(f"... and {len(orphan_files)-5} more files")
                results[key].extend(files_to_add)
                current_orphan = True # Mark as orphan root for subdirs

        # 4. Recurse
        try:
            for d in os.listdir(current_root):
                if d.startswith(".") or d in GLOBAL_IGNORE: continue
                d_path = os.path.join(current_root, d)
                if os.path.isdir(d_path) and not os.path.islink(d_path):
                    walk_folder(d_path, current_in_repo, current_orphan)
        except (PermissionError, FileNotFoundError): pass

    walk_folder(HOME)
    return results

def main():
    results = scan()
    count = len(results)
    
    if count == 0:
        print(json.dumps({
            "text": "0",
            "tooltip": "All files properly saved and pushed",
            "class": "saved",
            "alt": ""
        }))
    else:
        tooltip = "<b>Unproperly saved folders:</b>\n"
        sorted_keys = sorted(results.keys())
        first_folder = sorted_keys[0] if sorted_keys else ""
        for folder in sorted_keys:
            tooltip += f"<b>{folder}</b>\n"
            for item in results[folder]:
                tooltip += f"  - {item}\n"
        
        # Truncate tooltip if extremely long (Waybar limit)
        if len(tooltip) > 30000:
            tooltip = tooltip[:30000] + "\n... (truncated)"

        print(json.dumps({
            "text": str(count),
            "tooltip": tooltip.strip(),
            "class": "unsaved",
            "alt": first_folder
        }))

if __name__ == "__main__":
    main()
