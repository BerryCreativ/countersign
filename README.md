# Countersign

**Multi-party signing for any file, recorded on Gno.land.**

Countersign is a public registry of documents that several people have to sign. You pin a file's SHA-256 fingerprint on chain, name the addresses that must sign it, and share one link. Each signer hashes **their own copy** and signs with that hash, so every signature is tied to the exact same bytes. Anyone can later check a file against the registry by its fingerprint, in a browser, with no wallet.

The file itself never goes on chain. Only its fingerprint, a short title, an optional note and the signatures do.

Realm: `gno.land/r/g1shnjmflklgrvzdajccprv4cxd2zhxk79hlvk3n/countersign`
Package: `gno.land/p/g1shnjmflklgrvzdajccprv4cxd2zhxk79hlvk3n/cosign`

## Live on Onyx testnet

Deployed on the Gno.land Onyx testnet (`onyx-1`) on December 8, 2026.

| What | Link |
| --- | --- |
| Realm (gnoweb) | https://onyx.testnets.gno.land/r/g1shnjmflklgrvzdajccprv4cxd2zhxk79hlvk3n/countersign |
| Document #1, studio rental, fully signed | https://onyx.testnets.gno.land/r/g1shnjmflklgrvzdajccprv4cxd2zhxk79hlvk3n/countersign:doc/1 |
| Document #2, invoice, declined | https://onyx.testnets.gno.land/r/g1shnjmflklgrvzdajccprv4cxd2zhxk79hlvk3n/countersign:doc/2 |
| Document #3, the document recorded in the demo video, fully signed | https://onyx.testnets.gno.land/r/g1shnjmflklgrvzdajccprv4cxd2zhxk79hlvk3n/countersign:doc/3 |
| Verify `demo/sample-agreement.txt` by its fingerprint | https://onyx.testnets.gno.land/r/g1shnjmflklgrvzdajccprv4cxd2zhxk79hlvk3n/countersign:hash/6200dcc18b977cf8bc49a3ffb52966a822b39febf13b1b6a4a4d427dfd8a45dc |
| Co-signer's address page | https://onyx.testnets.gno.land/r/g1shnjmflklgrvzdajccprv4cxd2zhxk79hlvk3n/countersign:addr/g13l534zqpq8yps5qnspjty2stdxg4j477k47gdd |
| `cosign` package | https://onyx.testnets.gno.land/p/g1shnjmflklgrvzdajccprv4cxd2zhxk79hlvk3n/cosign |

Transactions, confirmed on chain (the link opens the transaction record from the Onyx RPC):

| Step | Block | Transaction hash | Record |
| --- | ---: | --- | --- |
| Deploy `cosign` package | 1717326 | `CfmH+2VeLtIyb8XR97n+dl0ngdYubnyMLsdzkX9C5og=` | [RPC](https://rpc.onyx.testnets.gno.land/tx?hash=%22CfmH%2B2VeLtIyb8XR97n%2Bdl0ngdYubnyMLsdzkX9C5og%3D%22) |
| Deploy `countersign` realm | 1717337 | `ZldEBrxYTHdmOlNII2xzOjwQKtHCBw4Ua7MABOPpNmk=` | [RPC](https://rpc.onyx.testnets.gno.land/tx?hash=%22ZldEBrxYTHdmOlNII2xzOjwQKtHCBw4Ua7MABOPpNmk%3D%22) |
| Register document #1 | 1717350 | `mjwuuhMInlm+rKaZyk4KKiyk652IwzXWxFWVjocNV/8=` | [RPC](https://rpc.onyx.testnets.gno.land/tx?hash=%22mjwuuhMInlm%2BrKaZyk4KKiyk652IwzXWxFWVjocNV%2F8%3D%22) |
| Owner signs #1 | 1717351 | `em2mLwmafshLiDR3qE8b5diy8w+NdBtMTNp3R7YXlgQ=` | [RPC](https://rpc.onyx.testnets.gno.land/tx?hash=%22em2mLwmafshLiDR3qE8b5diy8w%2BNdBtMTNp3R7YXlgQ%3D%22) |
| Co-signer signs #1, fully signed | 1717352 | `ooq5F7aq/zDhwnurs/FHABaMA4K/PsX/DM5un8Zk6Xs=` | [RPC](https://rpc.onyx.testnets.gno.land/tx?hash=%22ooq5F7aq%2FzDhwnurs%2FFHABaMA4K%2FPsX%2FDM5un8Zk6Xs%3D%22) |
| Register document #2 | 1717353 | `M2Mv2cg4mZT8Fupt4G/aIw9aJMUT9O2aE0j5753/DHo=` | [RPC](https://rpc.onyx.testnets.gno.land/tx?hash=%22M2Mv2cg4mZT8Fupt4G%2FaIw9aJMUT9O2aE0j5753%2FDHo%3D%22) |
| Co-signer declines #2 | 1717354 | `RVMHZhnXlSW7CQC5a7dBLSUZxXe/mx40yaojulP4toY=` | [RPC](https://rpc.onyx.testnets.gno.land/tx?hash=%22RVMHZhnXlSW7CQC5a7dBLSUZxXe%2Fmx40yaojulP4toY%3D%22) |
| Register document #3 (recorded in the demo video) | 1717896 | `vfhRajSebFK51I/SYdmqequOgTzHve4jCq/Fqy0Hvh8=` | [RPC](https://rpc.onyx.testnets.gno.land/tx?hash=%22vfhRajSebFK51I%2FSYdmqequOgTzHve4jCq%2FFqy0Hvh8%3D%22) |
| Owner signs #3 | 1717902 | `xVeIAtGghFtbV/f65ySVAKxTQ4iXQ4oHR8YgcUQFFHE=` | [RPC](https://rpc.onyx.testnets.gno.land/tx?hash=%22xVeIAtGghFtbV%2Ff65ySVAKxTQ4iXQ4oHR8YgcUQFFHE%3D%22) |
| Co-signer signs #3, fully signed | 1717912 | `sIWqu2hDjV6tciIBINa/gmHF1QlS/Jo9qIpbhwi2ypI=` | [RPC](https://rpc.onyx.testnets.gno.land/tx?hash=%22sIWqu2hDjV6tciIBINa%2FgmHF1QlS%2FJo9qIpbhwi2ypI%3D%22) |

Before the co-signer signed #1 and again before the co-signer signed #3 (live in the demo video), a signature with the hash of an edited copy of the file was sent and refused by the realm with "digest does not match the registered document". A failed call is not recorded as a successful transaction.


## The problem

Small agreements get "signed" in ways that are hard to check later: a reply-all saying "agreed", a PDF passed around until nobody knows which version is final, a signing service that holds the only record. Three questions come up again and again:

1. Which exact file did everyone agree to?
2. Who agreed, and when?
3. Can someone outside the deal check it without an account?

Countersign answers all three with a public record that nobody can quietly edit, and that costs nothing to read.

## How it works

1. **Hash the file** on your own machine: `sha256sum agreement.pdf` (macOS: `shasum -a 256 agreement.pdf`).
2. **Register it.** Call `Register` with the hash, a title, an optional note, the signers' addresses and how many days they have to answer. You get a document number and a page at `countersign:doc/NUMBER`.
3. **Signers sign with their own hash.** Each signer hashes the copy they received and calls `Sign` with that hash. If their copy differs by even one byte, the hashes differ and the realm refuses the signature. Nobody signs a file they have not checked.
4. **Signers can decline** with a short reason instead. One decline closes the document.
5. **The page updates live.** It shows each signer's answer, the block and time, and a full history. When every signer has signed, the status turns to **Fully signed**.
6. **Anyone verifies.** Hash any copy of the file and open `countersign:hash/SHA256`. A match lists every document registered with that exact file and its status.

The owner can **revoke** a document (for example when a corrected version replaces it) or **transfer** ownership. Nothing is deleted: revocations, transfers, signatures and declines all stay in the history.

Revoking is allowed at any stage, including after every signer has signed. The owner can still revoke a fully signed document: its status changes to **Revoked**, `IsFullySigned` returns false, and the revocation shows in the document's history and on its page. Countersign records what happened and does not stop the owner from withdrawing a document, so treat a fully signed status as a snapshot until you have checked that the document is not revoked.

### Statuses

| Status | Meaning |
| --- | --- |
| 🟡 Collecting | Waiting for signatures |
| 🟢 Fully signed | Every signer signed with the matching hash |
| 🔴 Declined | A signer declined (the reason is shown) |
| ⚪ Expired | The signing deadline passed before everyone signed |
| ⛔ Revoked | The owner withdrew the document |

## Pages (gnoweb)

| Path | What it shows |
| --- | --- |
| `countersign` | Overview, totals, the latest documents, how to use it |
| `countersign:doc/NUMBER` | The certificate page of one document: fingerprint, owner, deadline, each signer's answer, history, action links |
| `countersign:hash/SHA256` | Verify a file: every document registered with that fingerprint, or "No match" |
| `countersign:addr/ADDRESS` | An address's inbox: documents waiting for its signature, and the others it owns or signed |

Every action link opens gnoweb's Actions form for that function with the document number filled in. The form also shows the matching `gnokey` command.

## Architecture

```
p/ADDRESS/cosign           pure package, no state
  Document, Answer, Entry  the data model
  New / Sign / Decline /   rules and state transitions, given the block
  Revoke / Transfer        time and height
  StatusAt(now)            status is computed, never stored, so a deadline
                           takes effect without any transaction
  NormalizeDigest,         input validation
  ParseSigners

r/ADDRESS/countersign      the realm
  docs      avl.Tree       document number -> *cosign.Document
  byDigest  avl.Tree       sha256 -> document numbers (verification)
  byAddr    avl.Tree       address -> document numbers (inboxes)
  Register, Sign, Decline, Revoke, TransferOwnership   crossing functions
  StatusOf, IsFullySigned, HasSigned, Lookup, Count    read-only API for other realms
  Render                   gnoweb pages, routed with p/nt/mux
```

Design choices:

- **Sign what you hashed.** `Sign` takes a digest and compares it with the registered one. A signature can only exist for the exact file.
- **Status is derived.** `StatusAt(now)` is computed from the answers, the revoke flag and the deadline. An expired document needs no clean-up transaction.
- **Callers are identified with `cur.Previous()`**, never with the transaction origin, so another realm cannot sign on a user's behalf.
- **All user text is escaped** with `p/nt/markdown/sanitize` before it is rendered (titles, notes, reasons, table cells). A title cannot inject links, headings or break a table.
- **Bounded input.** Up to 12 signers, an 80-character title, a 280-character note, a 140-character reason and a deadline of at most 365 days.
- **No coins are held.** The realm never takes or sends funds.
- **Composable.** Other realms can call `IsFullySigned(id)` or `HasSigned(id, addr)` to gate their own logic, for example releasing a payment only once a contract is fully signed. The rules live in `p/cosign`, so another realm can reuse them with its own storage.

## Public functions

| Function | Who can call | Effect |
| --- | --- | --- |
| `Register(digest, title, note, signers, signDays) int` | anyone | Creates a document and returns its number. `signers` is a list of addresses separated by commas or spaces. `signDays` = 0 means no deadline. |
| `Sign(id, digest) string` | a listed signer | Signs, if `digest` matches. Returns the new status. |
| `Decline(id, reason) string` | a listed signer | Declines with an optional reason. |
| `Revoke(id, reason) string` | the owner | Withdraws the document. |
| `TransferOwnership(id, newOwner)` | the owner | Hands over the right to revoke and transfer. |
| `StatusOf(id) string` | read-only | Current status. |
| `IsFullySigned(id) bool` | read-only | True when every signer signed and it is not revoked. |
| `HasSigned(id, addr) bool` | read-only | Whether `addr` signed. |
| `Lookup(digest) []int` | read-only | Document numbers registered with that file. |
| `Count() int` | read-only | Number of documents. |

## Tech stack

- Gno (`gno = "0.9"` in `gnomod.toml`), run and tested with the `gno` CLI built from gno.land commit `296f29ac` (tag `v1.8.1`). The Onyx testnet (`onyx-1`) runs this same commit as `v1.8.1-rc.1`
- gno.land packages: `p/nt/avl/v0`, `p/nt/mux/v0`, `p/nt/ufmt/v0`, `p/nt/markdown/sanitize/v0`; tests use `p/nt/uassert/v0`, `p/nt/urequire/v0`, `p/nt/testutils/v0`
- `gnokey` to deploy and call, `gnodev` for a local chain, gnoweb for the interface
- Go 1.25.9 or newer, only to build the Gno tools

## Run it

Install the Gno tools (from a checkout of github.com/gnolang/gno at tag `v1.8.1`):

```sh
cd gnovm && go install ./cmd/gno
cd ../gno.land && go install ./cmd/gnokey
cd ../contribs/gnodev && go install .
```

Run the tests from the repository root (the `gnowork.toml` file links the two packages):

```sh
gno test ./p/... ./r/...
gno lint ./p/... ./r/...
```

Run a local chain with the realm and open http://localhost:8888:

```sh
gnodev -paths gno.land/r/g1shnjmflklgrvzdajccprv4cxd2zhxk79hlvk3n/countersign .
```

Try the full flow locally (`alice` and `bob` are keys in your local keybase; gnodev funds them):

```sh
DIGEST=$(sha256sum demo/sample-agreement.txt | cut -d' ' -f1)
REALM=gno.land/r/g1shnjmflklgrvzdajccprv4cxd2zhxk79hlvk3n/countersign
COMMON="-gas-fee 25000ugnot -gas-wanted 25000000 -chainid dev -remote 127.0.0.1:26657 -broadcast"

gnokey maketx call -pkgpath $REALM -func Register \
  -args $DIGEST -args "Studio rental, Q1 2027" -args "Room B, Saturdays" \
  -args "ALICE_G1_ADDRESS, BOB_G1_ADDRESS" -args 14 $COMMON alice
gnokey maketx call -pkgpath $REALM -func Sign -args 1 -args $DIGEST $COMMON alice
gnokey maketx call -pkgpath $REALM -func Sign -args 1 -args $DIGEST $COMMON bob
```

Then open `http://localhost:8888/r/g1shnjmflklgrvzdajccprv4cxd2zhxk79hlvk3n/countersign:doc/1`.

## Deploy

Deploys go under your own address namespace, so change the `g1…` part of the module path in `p/cosign/gnomod.toml`, `r/countersign/gnomod.toml` and the `cosign` import in the realm to your address. Get test GNOT from https://faucet.gno.land (pick Onyx), then:

```sh
KEY=YOUR_KEY_NAME ./scripts/deploy.sh
```

Network details: https://docs.gno.land/resources/gnoland-networks

## Demo video

[demo/countersign-demo.mp4](demo/countersign-demo.mp4) is a 2 minute 16 second captioned screen recording of a live run on the Onyx testnet. It creates a file and hashes it, registers it as document #3 with `gnokey`, shows the owner's signature, then the co-signer's signature with an edited copy (refused) and with the correct hash, and finally the gnoweb pages: the certificate, verify by fingerprint and the address page. The terminal uses a small shell function named `gnokey` that adds the network flags, unlocks the demo key without showing the prompt and trims the output to the result lines. Captions are also in [demo/countersign-demo.srt](demo/countersign-demo.srt).

## Tests

`p/cosign` (8 tests): digest normalisation, signer parsing and limits, input validation, signing to completion, wrong-hash and non-signer rejection, declines, deadlines, revoke and transfer rules, labels.

`r/countersign` (10 tests): the full register-sign-complete flow through the realm, every rejection path (non-signer, wrong hash, malformed hash, unknown document, double signing), input validation, decline flow, deadline expiry over simulated blocks, revoke and ownership transfer, markdown injection in titles and notes, every Render page including not-found cases, no angle-bracket placeholders in any rendered page, and escaping of angle brackets in user-written titles and notes.

## Roadmap

- Optional signer roles (witness, approver) and an order in which signers must sign
- Per-document comments from signers
- A small web page that hashes a file in the browser and opens the matching `hash/` page

## License

MIT. Copyright (c) 2026 Berry Creative LLC. Contact: berrycreativeteam@gmail.com
