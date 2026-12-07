# bluesky-atproto

Use this package when a program speaks the AT Protocol to an account's data server: it gives the requests and replies of a session, a service token, a record and a blob as types, and the record key a caller may choose. It sends nothing and holds no password; pair it with an HTTP client of your own.

The sources are the specifications at `https://atproto.com/specs` (HTTP API, DID, TID, data model) and the `com.atproto` lexicons of `bluesky-social/atproto`, read at commit `fe62df1`.

## Laws

- A request type gives its method's name and its input: `bytes` as UTF-8 JSON for a procedure, `query` for a query. A method is called at `Bluesky.Atproto.prefix` followed by its name.
- A reply type reads from the JSON bytes of the answer and throws `Bluesky.Atproto.Unreadable` with the member that is missing or of another kind. Members the lexicon lists and nobody needs are ignored.
- `Bluesky.Atproto.TID` is 13 characters of base32-sortable: the top bit 0, then 53 bits of microseconds since 1970, then 10 bits of clock identifier. Two identifiers of the same clock sort as their moments do.
- `Bluesky.Atproto.Repo.Record.Creation` with a key asks the server for a record at that key. The server refuses a key that already names a record, so a caller that keeps its key makes at most one record with it, and finds it again with `Lookup`.
- `Bluesky.Atproto.Server.Session` reads the account's own data server from the `#atproto_pds` service of the DID document, when the reply carries the document.
