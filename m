Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797667852;
	b=q24NAPyoDmvqstYExHrKoknMWoZ/lKsH5+lP9wtMybGMDsSEpeEc8psZSk5QWxxBi6dM
	 rhWDm6NwWRK/9peyVa9cgjIYUEepMAuHazPCM0HWtOyK8UD0HCJg3nvXiCKqg7cdlnd0H
	 fCwFMFb2eWKgPJEQFDpZIDXLWQ/amZF4kTAy0Em4ZWEs7bWd9tW7rsvnE3WlTEY6k/xZJ
	 Xd7pY2vNVu6eAHFqh3WayGLJybXFLIswYSRGgQw7hXrqqi3JFgg/XviWXFC2qtLV7dCQR
	 ujaS/0cQVQy5mWoIpmSZCrrq/dZaJ8FznDhRTL1F8dS2H/sIEaa1qE8XgZ4nkhYuKOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797667852;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=vDaLYM5dEeGfijr/nQu5aRJ6D+6LUxFGf+llkCX0B3Q=;
	b=lzkfG9VObb+8/F4fQd9m+qgi1RtgocnWX2sEofRpkZppMRujDlDxb1YRbBZeQQQraPJa
	 6MBCFvQSvVFripuf05oRAcjzF4GM1wZWkSyKAR1UCXTJLc7nik9pUT9hGQhcpGLDHKWbE
	 +w0JfH2Na93+Arnxj2QuAzWyAeUgsQf46gsZpnKeTnXF5AB6xTc7gusSAEkEcCZQ1T9Ls
	 99NEqlWRMoYrUZQhW3VLpN+Kqbc9ygo7y5JsUc5k/aq2zpkoQBeHtQmy6FoNdQXwBGJAH
	 K34P0IXK20hExXvMCbXHQBqN0/uI1cBVcrAg73dZ6rMYKg3HW9SqdXCl3U8nBt37qFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=n2YOd5vE;
	arc=none smtp.remote-ip=79.135.106.118
Received: from mail-106118.protonmail.ch (mail-106118.protonmail.ch [79.135.106.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2331D606A331
	for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 08:10:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2331D606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=n2YOd5vE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797667849; x=1797927049;
	bh=vDaLYM5dEeGfijr/nQu5aRJ6D+6LUxFGf+llkCX0B3Q=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=n2YOd5vEsy7HRLXsCea7FmFmpie+goQYCJrraKcCNM9T1EbKsQAPYG7smSDdiEsEF
	 Mby5tHlANLhdm/ZJogt2Y1fXKeWLwAad6Z8bmbqvxIkbZmpvM//79FQZ105QFG+3cf
	 rnYq1DGOioE4+s+Sx5fILQiImKCNVH9ykM2YFNgqzlwc9ob4bfA3oZ68vIfqoN38wy
	 KK3Wz8lsVpKVigoiNa4OnrJtkzHIhFiMq0IWCN6TH5jrA002eAQ7qLOZTDclhgOeJt
	 eBjA9hRCSlCBCmIlw1FM+PBsEZBGJH1MzBJ/DNv0vM5XsLxV6Fu6YsNbr+lhHgKrZr
	 cvRmiM1cMH20Q==
Date: Sat, 19 Dec 2026 08:10:42 +0000
To: linux-bluetooth@vger.kernel.org
From: Kyle Pepper <cochcoder@proton.me>
Cc: luiz.dentz@gmail.com, marcel@holtmann.org, artu72@gmail.com, Kyle Pepper <cochcoder@proton.me>
Subject: [RFC PATCH v2 0/2] Live LE interval requests and MT7922 PHY selection
Message-ID: <20261219081013.669804-1-cochcoder@proton.me>
In-Reply-To: <20261219060120.116861-1-cochcoder@proton.me>
References: <20261219060120.116861-1-cochcoder@proton.me>
Feedback-ID: 97716137:user:proton
X-Pm-Message-ID: e5ab597b1ff09ba9cdd65f4138ee630876a1ed0f
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Two changes for review. The first gives BlueZ a way to request the
streaming interval without storing a short timeout for the next ACL.
The second tries early PHY selection on eligible MT7922 central links,
where ATT and CoC share the same PHY. The opcode is provisional.

In one MT7922 trial with two Nucleus 8 processors, both LE Set PHY
commands completed at 2M in both directions before the first CoCs
opened. Both active links reached 20 ms with latency 5 and a six-second
supervision timeout. Brief startup crackle remained, and the PipeWire
log recorded staged-packet expiries later in the run. There was no
matched control. AX210, 1M-only peers and non-ASHA MT7922 peripherals
still need comparative hardware testing.

Related BlueZ discussion:
https://lore.kernel.org/linux-bluetooth/cover.1797037665.git.cochcoder@prot=
on.me/

The test kernel also carried the separate CE v8 series:
https://lore.kernel.org/linux-bluetooth/20261218232240.784882-1-cochcoder@p=
roton.me/

AI assistance: gpt-6.2-astra
AI assistance: gpt-6.2-sol

Codex helped analyze traces, develop the changes and run offline checks.

Changes in v2:
- Rebase on Bluetooth-next 0c7c851510a2. Append the MT7922 quirk
  after HCI_QUIRK_BROKEN_LL_PRIVACY to resolve the CI apply failure.
- No functional changes from v1.

Previous version:
https://lore.kernel.org/linux-bluetooth/20261219060120.116861-1-cochcoder@p=
roton.me/

Codex prepared the rebase and offline checks.

Kyle Pepper (2):
  Bluetooth: Add a management command to update the active LE interval
  Bluetooth: btmtk: Request LE PHY update on MT7922 central links

 drivers/bluetooth/btmtk.c        |   6 +-
 include/net/bluetooth/hci.h      |   7 ++
 include/net/bluetooth/hci_sync.h |   1 +
 include/net/bluetooth/mgmt.h     |   7 ++
 net/bluetooth/hci_event.c        |   3 +
 net/bluetooth/hci_sync.c         |  60 ++++++++++++++++
 net/bluetooth/mgmt.c             | 118 +++++++++++++++++++++++++++++++
 7 files changed, 200 insertions(+), 2 deletions(-)


base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
--=20
2.56.1


