# Global Agent Instructions

## Cross-Session & Multi-Agent Communication (`agent-bus`)

When working across multiple repositories or terminal sessions simultaneously, use `agent-bus` to communicate, share schemas/contracts, and coordinate changes with peer agents without manual copy-pasting.

### Core Commands

1. **Check Incoming Messages (Inbox)**
   Check for messages, contracts, or requests from other repository agents:
   ```bash
   agent-bus inbox
   ```
   - To inspect messages without clearing unread status: `agent-bus inbox --peek --all`
   - To explicitly check under a specific repository name: `agent-bus inbox --as <name>`

2. **Send Message to Another Repository Agent**
   Send updates, API schemas, type definitions, or verification requests to another repo's agent:
   ```bash
   agent-bus send <recipient> "<message>"
   ```
   *Examples:*
   ```bash
   agent-bus send backend "Updated auth payload in frontend to { user_id: string, role: string }. Please update token validation."
   agent-bus send nginx "Frontend static bundle path changed to /var/www/dist. Please verify proxy pass."
   ```

3. **Broadcast to All Active Agents**
   ```bash
   agent-bus broadcast "Migration 004 applied to dev database. All services can now run test suites."
   ```

4. **View Cross-Agent Discussion Log**
   ```bash
   agent-bus log -n 20
   ```

5. **Channel & Status**
   - Active channel defaults to `default` or can be switched: `agent-bus channel <feature-or-issue>`
   - Check registered agents and unread counts: `agent-bus status`
   - Identity is automatically inferred from the git repository folder name.
