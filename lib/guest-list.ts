export function normalizeGuestName(value: string) {
  return value.normalize("NFKD").replace(/[\u0300-\u036f]/g, "").toLowerCase().replace(/[^a-z0-9]+/g, " ").trim().replace(/\s+/g, " ");
}

export function getMatchedGuests(input: string, invitedNames: string[]) {
  const submitted = normalizeGuestName(input);
  if (!submitted || invitedNames.length === 0) return [];

  const normalizedNames = invitedNames.map(normalizeGuestName);
  const exactMatches = invitedNames.filter((_, index) => normalizedNames[index] === submitted);
  if (exactMatches.length === 1) return exactMatches;
  const words = submitted.split(" ");
  const candidates = invitedNames.filter((_, index) => words.every(word => normalizedNames[index].split(" ").includes(word)));
  return candidates.length === 1 ? [candidates[0]] : [];
}
