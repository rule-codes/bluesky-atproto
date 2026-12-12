# bluesky-atproto

The AT Protocol's values, `Bluesky.Atproto`, are now in [bluesky](https://github.com/rule-codes/bluesky), the package for the vendor Bluesky. A vendor's API is one package named for the vendor. Use bluesky: `Bluesky.API` is the root of its interfaces, and the product `Bluesky HTTP Client` with the trait `HTTPClient` sets the origin and the authorization.

## Laws

- The product `Bluesky Atproto` adds nothing. It exports the product `Bluesky` of bluesky.
