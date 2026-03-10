# EXPLANATION

What was the bug?

- `HttpClient.request()` did not attach an `Authorization` header nor reliably refresh credentials when `oauth2Token` was a plain object (e.g. `{ accessToken, expiresAt }`). The code only refreshed when `oauth2Token` was falsy or an `OAuth2Token` instance that was expired, and it only set the header for actual `OAuth2Token` instances.

Why did it happen?

- The runtime/type-check relied on `instanceof OAuth2Token`. A plain object with the same fields is not an instance of the class, so the code neither refreshed nor emitted an Authorization header for that shape.

Why does the fix actually solve it?

- The minimal fix treats non-`OAuth2Token` values as needing refresh: it refreshes when the token is missing, not an `OAuth2Token`, or expired. This ensures a fresh `OAuth2Token` instance exists and an `Authorization` header is set. The change is a single conditional and preserves the public API and behavior for class instances.

One realistic case / edge case tests still don’t cover


One realistic edge case not covered by the tests is when `oauth2Token` is a plain object that already contains a valid `accessToken` and an unexpired numeric `expiresAt`.

For example:

{
  accessToken: "abc123",
  expiresAt: 2000000000
}

With the minimal fix, any value that is not an instance of `OAuth2Token` will trigger a token refresh. This behavior is correct for the purpose of fixing the bug and making the tests pass, but it may be unnecessarily aggressive in a real production system.

In practice, a plain object token with a valid shape might still be usable. The current tests do not verify whether such tokens should be preserved or validated. They also do not cover malformed token shapes, such as missing `accessToken` or a non-numeric `expiresAt`.