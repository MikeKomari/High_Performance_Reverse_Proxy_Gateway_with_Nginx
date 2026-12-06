// Secrets come from the environment (see .env.example). Never hard-code them.
export const JWT_SECRET = process.env.JWT_SECRET;
export const DATABASE_URL = process.env.DATABASE_URL;

if (!JWT_SECRET) {
	throw new Error("JWT_SECRET is not set. Copy .env.example to .env and set it.");
}
