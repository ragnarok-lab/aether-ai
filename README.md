# AETHER

Cloud-first, multi-user AI workspace MVP. The current implementation includes account signup/login, per-user workspaces, persistent chat history, memory records, project endpoints, and an approval-gated agent task queue.

## Stack
- Cloudflare Workers + Workers AI (default model provider)
- Optional OpenAI API provider (`OPENAI_API_KEY`) with Cloudflare Workers AI fallback
- Cloudflare D1 (EU jurisdiction)
- TypeScript + Wrangler
- GitHub for source control (connect the repository after creating it)

## Repository structure
```text
aether/
├── migrations/0001_initial.sql
├── public/index.html
├── src/index.ts
├── package.json
├── tsconfig.json
├── wrangler.jsonc
└── README.md
```

## Existing Cloudflare resources
- D1 database: `nova-ai-db`
- Database ID: `5e500254-67ee-4141-bf1d-77fcd165fa30`
- Jurisdiction: EU
- Worker name: `aether` (deploy after configuring secrets)

## Run locally
1. Install Node.js 20+.
2. Run `npm install`.
3. Run `npx wrangler login`.
4. Set the JWT signing secret: `npx wrangler secret put JWT_SECRET`.
5. Optional: `npx wrangler secret put OPENAI_API_KEY` to enable the OpenAI route; otherwise Workers AI is used.
6. Apply migrations: `npx wrangler d1 migrations apply nova-ai-db --remote`.
7. Start locally: `npm run dev`.
8. Deploy: `npm run deploy`.

## API
- `GET /api/health`
- `POST /api/signup` `{ email, password, display_name }`
- `POST /api/login` `{ email, password }`
- `GET /api/me` (Bearer token)
- `GET|POST /api/projects` (Bearer token)
- `GET|POST /api/tasks` (Bearer token; new tasks wait for approval)
- `GET|POST /api/memories` (Bearer token)
- `POST /api/chat` `{ message }` (Bearer token)

## Important MVP limitations
- Workspace invitations and role-management UI are not implemented yet.
- Agent tasks are recorded but not executed; they deliberately remain in `waiting_approval`.
- Learning is currently explicit memory plus a schema for experiments/evaluations; no automatic model-weight updates occur.
- Add rate limiting, email verification, password reset, CSRF/session hardening, and a production security review before inviting external users.
- The initial MVP uses a basic email/password flow. For production multi-user rollout, prefer a managed identity provider or Cloudflare Access/Zero Trust integration.

## Next milestones
1. Add workspace invitations and roles.
2. Add agent orchestration with Cloudflare Agents SDK + Workflows.
3. Add retrieval-augmented memory and source provenance.
4. Add offline evaluation suites and isolated learning experiments.
5. Add admin approval queue, usage limits, and audit dashboard.
