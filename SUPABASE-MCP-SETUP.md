# =====================================================
# SUPABASE MCP SETUP GUIDE
# =====================================================
# Connect Supabase to opencode via MCP
# =====================================================

## OPTION 1: Remote HTTP (Recommended)

### Step 1: Create Supabase Account

1. Go to https://supabase.com
2. Sign up / Login
3. Create a new project:
   - Name: `dental-clinic`
   - Database Password: (save this)
   - Region: Choose closest

### Step 2: Get Project Reference

1. Go to Project Settings → General
2. Copy "Project ID" (looks like: `abcdefghijklmnop`)

### Step 3: Configure MCP

The remote MCP server uses OAuth for authentication. When you first connect, it will open a browser for you to login.

**URL format:**
```
https://mcp.supabase.com/mcp?project_ref=YOUR_PROJECT_REF
```

---

## OPTION 2: Local stdio (with Personal Access Token)

### Step 1: Create Personal Access Token

1. Go to https://supabase.com/account/tokens
2. Click "Generate new token"
3. Name: `opencode-mcp`
4. Scopes: Select all (or at least `projects:read`, `sql:write`)
5. Click "Generate token"
6. **Copy the token immediately** (you won't see it again)

### Step 2: Get Project Reference

1. Go to your project → Settings → General
2. Copy "Project ID"

### Step 3: Update opencode.json

Edit `~/.config/opencode/opencode.json`:

```json
{
  "mcp": {
    "supabase": {
      "type": "local",
      "command": "npx",
      "args": [
        "-y",
        "@supabase/mcp-server-supabase@latest",
        "--project-ref=YOUR_PROJECT_REF"
      ],
      "env": {
        "SUPABASE_ACCESS_TOKEN": "sbp_YOUR_TOKEN_HERE"
      },
      "enabled": true
    }
  }
}
```

Replace:
- `YOUR_PROJECT_REF` → Your project ID
- `sbp_YOUR_TOKEN_HERE` → Your personal access token

### Step 4: Restart opencode

Close and reopen opencode for changes to take effect.

---

## VERIFY CONNECTION

After setup, ask me:

```
List all tables in my Supabase project
```

If connected, I'll be able to:
- List tables
- Run SQL queries
- Create/edit tables
- Insert/update data
- Manage your database

---

## AVAILABLE TOOLS

Once connected, I'll have access to:

| Tool | Description |
|------|-------------|
| `list_projects` | List all your Supabase projects |
| `list_tables` | List all tables in a project |
| `execute_sql` | Run SQL queries |
| `apply_migration` | Apply database migrations |
| `get_project` | Get project details |
| `get_logs` | Get project logs |

---

## SECURITY NOTES

- **Use read-only mode** for development: Add `--read-only` to args
- **Scope to project**: Always use `--project-ref` to limit access
- **Never use on production**: MCP is for development/testing only
- **Rotate tokens**: Regularly rotate your personal access token

---

## TROUBLESHOOTING

### "Unauthorized" Error
- Check your personal access token is correct
- Token might be expired → create new one
- Make sure token has correct scopes

### "Project not found"
- Check project reference ID
- Make sure you're using the correct organization

### MCP not loading
- Restart opencode
- Check Node.js version (need 18+)
- Run `npx -y @supabase/mcp-server-supabase@latest` manually to test

---

## QUICK START

1. Create Supabase account → https://supabase.com
2. Create project → Name: `dental-clinic`
3. Copy Project ID from Settings
4. Create Personal Access Token
5. Update `~/.config/opencode/opencode.json`
6. Restart opencode
7. Ask me: "List my Supabase tables"
