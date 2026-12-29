Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798581667;
	b=E6txaFZM0999I09zwrWyp0JO2Z/1Rrg8oyh7Gi/KXWzifNBlEAMLIeRgjUQHxY0ms7CR
	 PxbiRFoN9ZHoh8gjx9YP7CPlObLzuzmMEZRAIAL9Cnat8yoJ1a+oJbLF8JNApXCdTHJnm
	 EiZ6dY/C8vjL1l2Ap1t4j9synpnL8OzZSRnfRELKL7NZzG8P3Fe67RmCwJ5HQjWmxMsRT
	 wEBLiEXsW5DF03kP8gBIQBIYNW9WFmiBx6rYrYoNvc+ewG9iykwWPHiBIbzO7sw7mSuof
	 +GS1CdN+209/BB0SK5/TjVZuV6Sj72z6qBuzDsE+CMKGpFJT6e5Uk868B6bGSFEOdQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798581667;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=v0auxhXmavTshGzaWfd2IUgSlNolPCgZkc1kD38homQ=;
	b=TYNPfIKv2lCjLxQEDRwEVQArMYGvmHFVb5E4Gyoz9qxjErtmh/wDop5uvEMBIb+NykSP
	 GJ+qIlWxcU55DtaFC6ZsFpFGPHl6xn/dSnqXZJOht+QlbQ8bU7jsTAhlL4fFvr1iX1Wk1
	 y3pYGI99eGmVjfNaapG4JmCRYnxKmrTm/axtSlDUMyN8VD96Rdd304ua/4GvNEF3YmzuR
	 e98OFxFuTPkskFGj02UczJK98m3tQVSJi9WkRgE/8dFNiE+zArXpjKx2xaiRhCTN3zi1J
	 OtTO8FVURxpH2LtekgaegslnFJEw7u6+KD9gC64fMot1qQXjbOd3gyn4xNeDh4CTq5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=luG+cZLI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C2FA606A31F;
	Tue, 29 Dec 2026 22:01:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=luG+cZLI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BBB51F000D9;
	Tue, 29 Dec 2026 22:01:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798581667;
	bh=v0auxhXmavTshGzaWfd2IUgSlNolPCgZkc1kD38homQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=luG+cZLID19hmZ9HQgsZqWB3LRJnUKy7u3uaz5GdN5/XbOgyhjOkBsQe1IdUSyuUh
	 lHWlVv3pnA8P4j+41JuvJVN2c4DxokdlziMDBGvgUoaCxw3lP9QTfmZeky9GgXM70D
	 k7MiXGcadh798oPb7eiaDeojr4t3pAjXJpZHjJD7HDH5nJQoxhzWrl088sgfETkWzY
	 K2QfuZt4zZ+IGgL5CpFle3RPF1VnYVJDumNvo297e7CVIFPlLvH8IwAvrI1SZUz8Yd
	 yXzgfqvQsIbzg7NRdjQfv1ZN0x7kZl6WqLL1ARrtKzBmqi+S4eIno8l0BYWHxfIBtz
	 vqZPSRFLmrPGg==
Subject:
 Re: [PATCH] Bluetooth: SMP: reject out-of-order Pairing Confirm in SC mode
From: netdev-bot+sashiko@kernel.org
To: dowens@arescorporation.com
Cc: marcel@holtmann.org, luiz.dentz@gmail.com, linux-bluetooth@vger.kernel.org,
 netdev@vger.kernel.org, stable@vger.kernel.org, linux-kernel@vger.kernel.org,
 kuba@kernel.org
Date: Tue, 29 Dec 2026 22:01:06 +0000
Message-ID: <179858166615.2435140.4738879935870175859@kernel.org>
In-Reply-To: <PH1P110MB1363ED7015408FF732B405E6DA25A@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>
References: <PH1P110MB1363ED7015408FF732B405E6DA25A@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The security outcome that the commit message claims to prevent
  is still reachable in the default (non SC-only) configuration.
- [Medium] Removing fixup_sc_false_positive() in net/bluetooth/smp.c
  breaks LE pairing with the legacy-only peers it was added for, and the…
- [Low] The patch claims to fix a remotely triggerable security problem
  and is marked Cc: stable@vger.kernel.org, but it has no Fixes: tag.
- [Low] The commit message misstates when the removed fallback succeeds.
- [Low] tk_request() in net/bluetooth/smp.c still contains the comment
  "If this function is used for SC -> legacy fallback we can only…
- [Low] The new comment in smp_cmd_pairing_req() (lines 1841-1845) is
  inaccurate in two ways.

--

Bluetooth: SMP: reject out-of-order Pairing Confirm in SC mode

This commit removes fixup_sc_false_positive() and makes
smp_cmd_pairing_confirm() return SMP_UNSPECIFIED when a Pairing Confirm
arrives in SC mode before the remote Public Key. SMP_CMD_PAIRING_CONFIRM
stays armed so that the responder answers with Pairing Failed instead of
silently dropping the PDU.

> If an out-of-order Pairing Confirm arrives before SMP_FLAG_REMOTE_PK is
> set, smp_cmd_pairing_confirm() invokes fixup_sc_false_positive(), which
> clears SMP_FLAG_SC and restarts pairing using legacy TK=0 Just Works
> when the local device has HCI_IO_NO_INPUT_OUTPUT and the peer did not
> request MITM protection.

[Severity: Low]
Is the "and the peer did not request MITM protection" condition accurate?

With a local HCI_IO_NO_INPUT_OUTPUT device, smp_cmd_pairing_req() in
net/bluetooth/smp.c picks BT_SECURITY_MEDIUM regardless of the peer's MITM
bit:

	if (conn->hcon->io_capability == HCI_IO_NO_INPUT_OUTPUT)
		sec_level = BT_SECURITY_MEDIUM;

So unless pending_sec_level was already BT_SECURITY_HIGH or above, a MITM
request is not rejected there.

In tk_request(), a peer that sets SMP_AUTH_MITM goes through
get_auth_method(), which also ends in JUST_WORKS for a local
NoInputNoOutput device. It looks like the removed fallback succeeded in
that case too.

The JUST_WORKS branch in tk_request() also calls
mgmt_user_confirm_request() and sets SMP_FLAG_WAIT_USER, so legacy pairing
could not continue until userspace accepted it.

Could the commit message drop the MITM condition and mention the user
confirmation step?

> This allows an active MITM or rogue initiator
> to strip ECDH passive-eavesdropping protection while still reporting
> BT_SECURITY_MEDIUM to userspace.

[Severity: High]
Is this outcome still reachable after the patch in the default, non SC-only
configuration?

If the same initiator sends a Pairing Request with SMP_AUTH_SC cleared,
smp_cmd_pairing_req() in net/bluetooth/smp.c takes auth from the
unauthenticated req->auth_req and only rejects the missing bit in SC-only
mode:

	if (hci_dev_test_flag(hdev, HCI_SC_ONLY) && !(auth & SMP_AUTH_SC))
		return SMP_AUTH_REQUIREMENTS;

Otherwise the sequence appears to be:

smp_cmd_pairing_req()
  build_pairing_cmd()
    authreq &= ~SMP_AUTH_SC;      SMP_FLAG_SC is never set
  sec_level = BT_SECURITY_MEDIUM  for local NoInputNoOutput
  tk_request()
    memset(smp->tk, 0, sizeof(smp->tk));
    smp->method = JUST_WORKS

That gives zero-TK Just Works at the same reported security level, with no
out-of-order PDU needed.

The removed fallback already refused to run under HCI_SC_ONLY, so that mode
does not seem to gain downgrade protection from this change either.

The negotiation code predates this patch, and the specification permits
negotiating legacy pairing, so rejecting all non-SC requests by default is
not an obvious fix.

Should the claim here, and the matching one in the new comment in
smp_cmd_pairing_confirm(), be narrowed to the mid-pairing fallback? Or is
there another reason to treat the out-of-order Confirm route differently?

> Cc: stable@vger.kernel.org
> Reported-by: Daniel Owens <dowens@arescorporation.com>
> Signed-off-by: Daniel Owens <dowens@arescorporation.com>

[Severity: Low]
This isn't a runtime bug, but should there be a Fixes: tag here, given the
Cc: stable?

fixup_sc_false_positive(), its call in smp_cmd_pairing_confirm() and the
early arming of SMP_CMD_PAIRING_CONFIRM in smp_cmd_pairing_req() all come
from one commit:

Fixes: 19c5ce9c5ff8 ("Bluetooth: Add workaround for broken OS X legacy SMP pairing")

> diff --git a/net/bluetooth/smp.c b/net/bluetooth/smp.c
> index 3d914da84d6fa..681c21a330085 100644
> --- a/net/bluetooth/smp.c
> +++ b/net/bluetooth/smp.c
> @@ -1838,10 +1838,10 @@ static u8 smp_cmd_pairing_req(struct l2cap_conn *conn, struct sk_buff *skb)
>  
>  	clear_bit(SMP_FLAG_INITIATOR, &smp->flags);
>  
> -	/* Strictly speaking we shouldn't allow Pairing Confirm for the
> -	 * SC case, however some implementations incorrectly copy RFU auth
> -	 * req bits from our security request, which may create a false
> -	 * positive SC enablement.
> +	/* Pairing Confirm is only in order for a legacy pairing, but keep
> +	 * accepting it for the SC case as well so that a peer sending it
> +	 * out of order is answered with a Pairing Failed instead of having
> +	 * the PDU silently dropped by smp_sig_channel().
>  	 */
>  	SMP_ALLOW_CMD(smp, SMP_CMD_PAIRING_CONFIRM);

[Severity: Low]
Is this new comment in smp_cmd_pairing_req() accurate for all SC methods?

Pairing Confirm is also a normal in-order PDU from the initiator in SC
passkey entry. smp_cmd_public_key() arms SMP_CMD_PAIRING_CONFIRM for both
DSP_PASSKEY and REQ_PASSKEY.

An out-of-order Confirm in SC mode also seems to get a Pairing Failed only
if it arrives before the Public Key. The bit set here stays set across a
normal Public Key exchange, so with Just Works, numeric comparison or OOB a
later Confirm reaches the responder like this:

smp_cmd_pairing_confirm()
  test_bit(SMP_FLAG_REMOTE_PK, &smp->flags) is true
  sc_check_confirm()
    return 0;

In that case the PDU is accepted silently and pairing continues.

Could the comment be limited to a Confirm received before the Public Key, or
should the later case be rejected as well?

>  
> @@ -2043,47 +2043,6 @@ static u8 sc_check_confirm(struct smp_chan *smp)
>  	return 0;
>  }
>  
> -/* Work-around for some implementations that incorrectly copy RFU bits
> - * from our security request and thereby create the impression that
> - * we're doing SC when in fact the remote doesn't support it.
> - */
> -static int fixup_sc_false_positive(struct smp_chan *smp)
> -{

[ ... ]

> -	if (tk_request(conn, 0, auth, rsp->io_capability, req->io_capability)) {
> -		bt_dev_err(hdev, "failed to fall back to legacy SMP");
> -		return SMP_UNSPECIFIED;
> -	}
> -
> -	clear_bit(SMP_FLAG_SC, &smp->flags);

[Severity: Low]
This isn't a bug, but does removing this call leave dead code behind in
tk_request() in net/bluetooth/smp.c?

	/* If this function is used for SC -> legacy fallback we
	 * can only recover the just-works case.
	 */
	if (test_bit(SMP_FLAG_SC, &smp->flags))
		return -EINVAL;

This was the only caller that ran tk_request() with SMP_FLAG_SC still set.
The two remaining callers, smp_cmd_pairing_req() and smp_cmd_pairing_rsp(),
both return from their SMP_FLAG_SC blocks before reaching tk_request().

Could the comment and check be removed along with the helper, or reworded as
a purely defensive check?

> -
> -	return 0;
> -}
> -

[ ... ]

> @@ -2102,17 +2061,22 @@ static u8 smp_cmd_pairing_confirm(struct l2cap_conn *conn, struct sk_buff *skb)
>  	skb_pull(skb, sizeof(smp->pcnf));
>  
>  	if (test_bit(SMP_FLAG_SC, &smp->flags)) {
> -		int ret;
> -
>  		/* Public Key exchange must happen before any other steps */
>  		if (test_bit(SMP_FLAG_REMOTE_PK, &smp->flags))
>  			return sc_check_confirm(smp);
>  
> +		/* A Pairing Confirm before the Public Key means the peer is
> +		 * not following the SC procedure it asked for. Fail the
> +		 * pairing rather than clearing SMP_FLAG_SC and restarting as
> +		 * legacy: nothing about the peer is authenticated yet, and
> +		 * the only legacy method such a restart could complete is
> +		 * zero-TK Just Works, so the SC protection being negotiated
> +		 * would be surrendered on the say-so of an unauthenticated
> +		 * PDU.
> +		 */
>  		bt_dev_err(hdev, "Unexpected SMP Pairing Confirm");
>  
> -		ret = fixup_sc_false_positive(smp);
> -		if (ret)
> -			return ret;
> +		return SMP_UNSPECIFIED;

[Severity: Medium]
Does this unconditional failure in smp_cmd_pairing_confirm() regress LE
pairing with the legacy-only peers that fixup_sc_false_positive() was added
for?

Commit 19c5ce9c5ff8 ("Bluetooth: Add workaround for broken OS X legacy SMP
pairing") records that OS X 10.10.2, and possibly older versions, does not
support LE Secure Connections but copies all auth_req bits from our Security
Request into its Pairing Request.

With such a peer the sequence would be:

smp_conn_security()
  authreq |= SMP_AUTH_SC;         sent in our Security Request
smp_cmd_pairing_req()
  set_bit(SMP_FLAG_SC, ...)       from the echoed bit
  return 0;                       waits for a Public Key that never comes
smp_cmd_pairing_confirm()
  return SMP_UNSPECIFIED;         peer sent a legacy Pairing Confirm

With a local NoInputNoOutput device outside SC-only mode, the old code could
recover here and complete Just Works pairing. Now the peer gets Pairing
Failed, and each retry that starts from our Security Request fails the same
way because smp_conn_security() sets SMP_AUTH_SC whenever SC is enabled.

These peers also did not really ask for SC, so is "not following the SC
procedure it asked for" correct for them?

The commit message does not mention this trade-off, and both in-tree
comments describing the affected peers are removed. Since the patch is
marked for stable, could the changelog describe the loss of the workaround
and why it is acceptable?

>  	}
>  
>  	if (test_bit(SMP_FLAG_INITIATOR, &smp->flags)) {

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/PH1P110MB1363ED7015408FF732B405E6DA25A%40PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
