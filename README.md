# AETHER

Cloud-first, multi-user AI workspace MVP. The current implementation includes account signup/login, per-user workspaces, persistent chat history, memory records, project endpoints, and an approval-gated agent task queue.

## Stack
- Cloudflare Workers + Workers AI (default model provider)
- Optional OpenAI API provider (configure `OPENAI_API_KEY`; Workers AI is used otherwise)
- Cloudflare D1 (EU jurisdiction)
- TypeScript + Wrangler
- GitHub repository: https://github.com/ragnarok-lab/aether-ai

## Repository structure
```text
.
├── migrations/0001_initial.sql
├── public/index.html
├── src/index.ts
├── package.json
├── tsconfig.json
├── wrangler.jsonc
└── README.md
```

## Cloudflare resources
- D1 database: `aether-ai-db`
- Database ID: `4955e79b-0a8f-4317-b351-5a49921f5b87`
- Jurisdiction: EU (primary region EEUR)
- Worker name: `aether`

## Run locally
1. Install Node.js 20+.
2. Run `npm install`.
3. Authenticate with `npx wrangler login`.
4. Set a strong JWT signing secret with `npx wrangler secret put JWT_SECRET`.
5. Optional: set `OPENAI_API_KEY` with `npx wrangler secret put OPENAI_API_KEY`; otherwise Workers AI is used.
6. Apply migrations: `npx wrangler d1 migrations apply aether-ai-db --remote`.
7. Start locally: `npm run dev`.
8. Deploy: `npm run deploy`.

## API
- `GET /api/health`
- `POST /api/signup` with `{ email, password, display_name }`
- `POST /api/login` with `{ email, password }`
- `GET /api/me` (Bearer token)
- `GET|POST /api/projects` (Bearer token)
- `GET|POST /api/tasks` (Bearer token; new tasks wait for approval)
- `GET|POST /api/memories` (Bearer token)
- `POST /api/chat` with `{ message }` (Bearer token)

## Important MVP limitations
- Workspace invitations and role-management UI are not implemented yet.
- Agent tasks are recorded but not executed; they deliberately remain in `waiting_approval`.
- Learning is currently explicit memory plus a schema for experiments/evaluations; no automatic model-weight updates occur.
- Add rate limiting, email verification, password reset, CSRF/session hardening, and a production security review before inviting external users.
- The initial MVP uses a basic email/password flow. For production multi-user rollout, prefer managed identity or Cloudflare Access/Zero Trust integration.


## Public access
AETHER is configured for anonymous public chat. No account is required; anonymous chat requests are not stored as conversations.
