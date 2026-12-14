-- Additional portfolio case studies: Richard Luxury Hotel and NovaWallet.
-- Run after the initial schema and repository_url migration.
insert into public.projects (
  slug, name, type, description, tags, visual, featured,
  repository_url, category, role, year, overview, challenge, approach,
  solution, highlights, key_decision, outcome, technologies, status, sort_order
) values
(
  'richard-luxury-hotel', 'Richard Luxury Hotel',
  'Hospitality platform · Full-stack development',
  'A hotel website and reservation-management starter with room discovery, private spaces, guest experiences and an admin booking dashboard.',
  array['Full-stack Development','PHP','MySQL','Booking UX'], 'hotel', false,
  'https://github.com/richyboy035/richard-luxury-hotel/tree/development',
  'Development', 'Product Designer & Full-stack Developer', '2026',
  'Richard Luxury Hotel is a hospitality website concept and PHP/MySQL starter that brings hotel discovery and reservation requests into one guest-facing experience, supported by a simple administration area.',
  'Hotel guests need a clear way to explore rooms, private spaces and services before making a reservation request. The hotel team also needs a central place to review guest details and manage request statuses.',
  'Structured the experience around room and suite discovery, spaces, dedicated service experiences, gallery content and a guided reservation form. Built the application with PHP, MySQL, reusable catalog configuration and server-side form handling.',
  'A responsive multi-page hotel website with room and room-detail pages, private spaces, experiences and individual experience details, gallery, contact, booking requests and an admin dashboard.',
  array['Room and suite catalogue with dedicated room details','Private event and meeting spaces discovery','Dedicated Airport Pickup, In-room Dining, and Laundry & Concierge experience pages','Reservation request flow for rooms, spaces and services','Admin dashboard to review guest requests and update booking statuses','MySQL schema, prepared statements and configurable room and service catalogues'],
  'Keep guest discovery and reservation requests separate from the internal booking workflow, while using server-side validation and prepared database statements for submitted requests.',
  'Built a working development starter with public hotel pages, a booking-request flow and a basic admin reservation dashboard. It is a portfolio/template project, not a deployed hotel booking service; payment processing, live availability controls and production hardening remain outside the current build.',
  array['PHP 8.1+','MySQL','HTML','CSS','JavaScript','Responsive UI'], 'published', 7
),
(
  'novawallet', 'NovaWallet', 'Web3 wallet · Testnet portfolio prototype',
  'A non-custodial Ethereum wallet interface prototype for connecting an existing wallet and exploring Sepolia assets and transactions.',
  array['Web3','React','TypeScript','Ethereum'], 'nova', false,
  'https://github.com/richyboy035/nova-wallet',
  'Development', 'Product Designer & Front-end Developer', '2026',
  'NovaWallet is a testnet-first wallet interface prototype built to demonstrate a clear Web3 account experience without taking custody of users’ keys.',
  'Wallet interfaces can feel difficult to understand for newcomers. Account state, network selection, token balances and transaction approval need to be presented clearly before a user interacts with the blockchain.',
  'Designed a responsive wallet dashboard and connected it to an existing browser wallet using wagmi and viem. Used Ethereum Sepolia for development and a public explorer API for token and transaction activity.',
  'A React and TypeScript wallet prototype with injected wallet connection, Sepolia native balance and ERC-20 holdings, recent on-chain activity, transaction details, refresh controls, send review and receive-address QR presentation.',
  array['Connects to an existing injected browser wallet such as MetaMask','Displays connected account and Ethereum Sepolia network state','Reads native ETH balance and ERC-20 token holdings','Loads incoming and outgoing on-chain activity with explorer links','Provides transaction review with recipient, amount and estimated network fee','Includes receive-address QR presentation and copy-address action','Keeps signing and key custody inside the connected wallet provider'],
  'Keep the prototype non-custodial: NovaWallet never asks for or stores seed phrases or private keys, and transactions require explicit approval from the connected wallet. Sepolia testnet is the supported network for this build.',
  'Demonstrated wallet connection, live Sepolia account data, token and transaction history, and a testnet send/receive experience using MetaMask. This is a portfolio and learning prototype, not a production wallet or financial service; mainnet support, fiat services, swaps and smart-contract features are not represented as complete.',
  array['React','TypeScript','Vite','wagmi','viem','Ethereum Sepolia','MetaMask','Blockscout API'], 'published', 8
)
on conflict (slug) do update set
  name = excluded.name,
  type = excluded.type,
  description = excluded.description,
  tags = excluded.tags,
  visual = excluded.visual,
  repository_url = excluded.repository_url,
  category = excluded.category,
  role = excluded.role,
  year = excluded.year,
  overview = excluded.overview,
  challenge = excluded.challenge,
  approach = excluded.approach,
  solution = excluded.solution,
  highlights = excluded.highlights,
  key_decision = excluded.key_decision,
  outcome = excluded.outcome,
  technologies = excluded.technologies,
  status = excluded.status,
  sort_order = excluded.sort_order;
