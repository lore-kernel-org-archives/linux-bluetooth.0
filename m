Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797055680;
	b=u/njtXBmU+O76+1zs+sJs13+PHBbkWDpkQv3tGLW8+CKb5w4dkdhakmE5ISbFFcOyZ6P
	 Dyql3SUU+uo9JE0Zzkj3CGXtAHlqcyAER4AgE6iG/qlfp9KxqfDNTpm7SRWWFMABO/1Vb
	 A/uPgL7VjQ/GcVQgbIH2b2wWq+CK8Hn4pAKY7V+PcKLawGj1cdwR1u2prkAoNAhmMP7Gj
	 igQ4BqAnpRAqao2nqZMzo3lPOx2fZ4MmQDFe3UKtAUIXq78viZYDVQjXFewhIHccfSVhr
	 vm9Sku1k+NPVGv5cbDZ0oHxAN9+tuFR9ZNDoamwiSI+912wF9UmxW9yIgJls2A4Hr6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797055680;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=YLt8On9L7VAkk9tMBCVw+OUMmXRwwdq60BIuD3cI7os=;
	b=Uqk+FippETEsl2+M2VI4bOqe9DNTav8UMH0uufsW6RzxrRCRny4wyOeBwrfmoKbubkco
	 oXgBBH4sguhb6S7UgJ+tiQsu5II6bZCiUpcftOulTl+8VvBe5BIF705Z9ymrLlBHqp9Ht
	 jiUXtCYbl41gW/fzRFMG5LZcRLpKNFOn8sqxHpkNwdYVSqKrguie5Tev4u13RUqSmvv3t
	 SQcN/L/u1g6L+tRf712kXUC4Xy6KpDzp4/uFFLb06hhrs4aYelnhH+KSn7RmEBwcuL6ew
	 TCzU/n98NPKzEseMBmSSLwlRm2xwqPBnkwLFxMAuEuF/LcXv4xN+RRd/OaiD/ncxhjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=pi917EJD;
	arc=none smtp.remote-ip=79.135.106.121
Received: from mail-106121.protonmail.ch (mail-106121.protonmail.ch [79.135.106.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D8ED606A327
	for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 06:07:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D8ED606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=pi917EJD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797055676; x=1797314876;
	bh=YLt8On9L7VAkk9tMBCVw+OUMmXRwwdq60BIuD3cI7os=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=pi917EJDNuH4V4vNr4NtP/67BwRb3Dw+t2rbhYC1dGgAq/0e0euWaiBqEDHBHooVy
	 rMzZ4Zn+f+rosL4KGmFy4AcWZjVXnJajyw1qA85WyYsyNHZTG5EaL87EJ9/hK3iJfe
	 zn359Kt+pkc69EYa5WjMDdfLqgqzgcWoyCMeO0L6hj6AHXVaU7CsgHnrAcbLFx9HcR
	 ilQmfQYeA4J5QMVS+RKq57z6Kz1aOPmQmLejmnF8LVOUYyaeuizJZVLGd5U7FbV9GF
	 W1EPe7xrfPB6jV71YTOUfq7S7lRBAQ6hHfazNz6waJRQt3aRoZs8UbB+eWHylQlgL5
	 wJH7ysIIkJ/GA==
Date: Sat, 12 Dec 2026 06:07:53 +0000
To: linux-bluetooth@vger.kernel.org
From: Kyle Pepper <cochcoder@proton.me>
Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Andrea Mastellone <artu72@gmail.com>, Marcel Holtmann <marcel@holtmann.org>, linux-kernel@vger.kernel.org
Subject: [RFC PATCH v7 0/2] Bluetooth: LE connection event hints and temporary interval preferences
Message-ID: <20261212060727.195676-1-cochcoder@proton.me>
In-Reply-To: <20261210215230.929887-1-cochcoder@proton.me>
References: <20261210215230.929887-1-cochcoder@proton.me>
Feedback-ID: 97716137:user:proton
X-Pm-Message-ID: d7202d51715f31132e8aa2c7058c1879dfd4c9c4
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

This series gives userspace two controls for LE central links. A client
can load a per-peer connection event length hint before connecting and
set a temporary interval preference on an existing link. Neither
operation sends an HCI update on its own.

Luiz pointed out that a hint for two ASHA links says little about what
happens when other links or scanning compete for airtime. Andrea found
one case on an AX210 where a keyboard link at 22.5 ms reduced delivery
to 24 and 37 packets/s on two 20 ms ASHA links, even with 3.75 ms CE
hints. Moving the keyboard to 20 or 40 ms restored 50 packets/s per ear
with the hints in place. The keyboard then requested 20=E2=80=9325 ms. The
controller picked 22.5 ms and delivery dropped again.

Patch 2 lets a client prefer 20 ms for that keyboard while streaming.
If the host accepts the 20=E2=80=9325 ms request, it sends 20=E2=80=9320 ms=
 to the
controller and keeps 20=E2=80=9325 ms for storage and MGMT reporting. A ran=
ge
that excludes the preference follows the existing path. The setting expires
or ends on disconnect. A client can clear it at stream stop, and an
already misaligned link still needs an ordinary connection update.

Would this be a reasonable split, with the kernel applying the
preference before sending HCI and BlueZ choosing when and where to set
it? The series has no BlueZ policy client. CE hints give no guarantee
of scheduling or priority. Scan and BR/EDR coexistence and vendor LE
ACL priority still need separate evaluation.

Changes since v6:
- Keep the existing Remove Device status and events for hint-only peers.
  Clear a hint-only entry by loading a zero pair.
- Add a temporary per-link preference for L2CAP and LL peer updates.
- Drop the independent HCI credit-only patch from this series while
  Sashiko's reset and shutdown findings are investigated.

On an MT7922, the HCI trace showed 7.5 ms hints in the extended create
and connection update commands for both Cochlear processors. Both
links negotiated 20 ms and each carried 7,952 outgoing ASHA audio ACL
packets during the capture. This run exercised CE hint propagation.
It did not set an interval preference or compare coexistence workloads.

Bluetooth W=3D1 builds passed with BT_LE enabled and disabled on the
tested source. GCC and Clang ASan/UBSan fixtures passed both peer update
paths, out-of-range fallback, expiry and Remove Device behavior.

Previous RFC:
https://lore.kernel.org/linux-bluetooth/20261210215230.929887-1-cochcoder@p=
roton.me/

Codex helped revise the source and tests from the maintainer feedback,
Andrea's measurements, and Sashiko's review, and drafted the changelogs.

AI assistance: gpt-6.2-sol

Kyle Pepper (2):
  Bluetooth: Load per-peer LE connection event length hints
  Bluetooth: Prefer a temporary interval in peer LE updates

 include/net/bluetooth/hci_core.h | 17 ++++++
 include/net/bluetooth/mgmt.h     | 20 +++++++
 net/bluetooth/hci_conn.c         | 37 +++++++++++--
 net/bluetooth/hci_core.c         | 95 ++++++++++++++++++++++++++++++++
 net/bluetooth/hci_event.c        | 13 +++--
 net/bluetooth/hci_sync.c         | 35 ++++++++----
 net/bluetooth/mgmt.c             | 79 ++++++++++++++++++++++++++
 7 files changed, 274 insertions(+), 22 deletions(-)

base-commit: 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845

