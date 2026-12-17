docs-rs:
    cargo +nightly docs-rs -p webfinger-rs

docs-rs-open:
    cargo +nightly docs-rs -p webfinger-rs --open

# Publish both crates. The CLI needs the library version just published, so it skips the minimum age.
publish:
    cargo publish -p webfinger-rs
    CARGO_RESOLVER_INCOMPATIBLE_PUBLISH_AGE=allow cargo publish -p webfinger-cli
