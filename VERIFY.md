# Verify the release

Check the **signing** key independently through [GitHub’s SSH signing keys endpoint](https://api.github.com/users/gmongell/ssh_signing_keys). The expected Ed25519 fingerprint is `SHA256:4+qYWE2p/Lxy3eYbRDaIbS/lWbV8spRY3XN/YZNXKig`.

From a clean checkout on Linux with Git and OpenSSH, run the following commands.

```sh
ssh-keygen -lf signing/aurora.pub
git -c gpg.ssh.allowedSignersFile="$PWD/signing/allowed_signers" verify-commit HEAD
ssh-keygen -Y verify -f signing/allowed_signers -I 5167580+gmongell@users.noreply.github.com -n file -s SHA256SUMS.sig < SHA256SUMS
sha256sum -c SHA256SUMS
```

The detached signature covers the manifest, which binds every notebook, test, guide, source table and notice to its exact bytes. The Git commit also covers the signature. Check the key fingerprint against an independent trusted copy before relying on a local signers file. A signature establishes provenance and integrity, not scientific validity or rights in cited material.
