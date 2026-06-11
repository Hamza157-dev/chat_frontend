// TODO:
// Implement local caching using a concrete database (Hive / Isar / Drift).
// Responsibilities:
// - Serialize and store user data
// - Deserialize cached data back to domain model
// - Handle cache invalidation and clearing
// Notes:
// - Do NOT expose database keys outside this file
// - Keep this implementation swappable without affecting features