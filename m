Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797636199;
	b=uyYEwrDfR4OxutaLqPjSXOBiREBj1xJfkPGifL18B8oECzoeyiBgt4yaoCMz6eYMGxkL
	 a6NyPjxhDw8vo9cRkmvOlbxxhMVDk7rZjld86QtofaRP+O5KZBe0gzTz4iQiWs9XM5Stx
	 vdCnBbpmAyfv4tLfZeRTRlSiIz1rcSU4WnMRu6Psusf/4NVGQl3S7/vVVITR8mTU/sxYu
	 qSMjdlQZtiaqk22GTxOI0fijKGvjetE6vYE49ICB5vPwUXEf/gZ0Dqn7tj/Vp2l2eprZt
	 /ssQcJSAXTZpGmFISyrYPC9hp50+bryksE2N5uwnhDtH5LcHIPLS6efkukIW0oZc99Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636199;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=SWK5kY7U5f2OEVeBIkdmILcthFfNPRoeTEYp0BR6Lec=;
	b=p/9eHkmGcprNdXs5zz17EVF/lxgiQjZHaYn543/fQ1ReQGQkw00MCNNdeeQblsC87anb
	 zVECJ/ZtA+1EGz5AKvx6Bbo4NjAsHARAJzGPD+MVuRdbFBIVB7zxJSCv2jPvNo4Gbu6uK
	 d1pbDeGwUlMzseXXrmEz0F2jc9JC4xyaBQG34xIeZoiwOuhZy9VFN6B9pibq/sl9mqav6
	 E/kx1G0eeFrv5YPuxwYCEd8XJgC+AW0KRl5YRSLDXAwUcUQkCWAhv68M6zcv0ozRV/pLG
	 heR42NFJnNd4hKV5e3vCjirH044avtgPfXjoSlWeQAdjEuWS5GH3X0BvpRo0T32we/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=cQGfSdAB;
	arc=none smtp.remote-ip=185.70.43.102
Received: from mail-43102.protonmail.ch (mail-43102.protonmail.ch [185.70.43.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3702606A32E
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 23:23:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3702606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=cQGfSdAB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797636194; x=1797895394;
	bh=SWK5kY7U5f2OEVeBIkdmILcthFfNPRoeTEYp0BR6Lec=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=cQGfSdABuKNJooG3TOI+nVOGm6vEzZYj6xbf0EDlmAs00FwwQ7HuzuHpkjWIC4/M1
	 rwshc65dYqrNWeNbIf2bMhONFNAlxv/N2akUucsNqV3zhWOCME+Gob1tMwI0+P9+Id
	 I+FJtd9+LVpFvVjx3dP8ycpMO3C7FJwBfArdvbPcOa23VMwDx1PTOVs7MxJE/IqBE9
	 d1KGhnhfp3sMlAHVat6HGTxcREC31AVnnHiB5HkQZZqdN9HZXUw02/7lH88ve9/kAH
	 A78kv775gea9rMdS3jQD2phGZvgdkyeSoEejLZUKY22dD8WFMNhApjurHi3YLCIMy3
	 GqrzOjAUicq8g==
Date: Fri, 18 Dec 2026 23:23:10 +0000
To: linux-bluetooth@vger.kernel.org
From: Kyle Pepper <cochcoder@proton.me>
Cc: luiz.dentz@gmail.com, artu72@gmail.com, marcel@holtmann.org, linux-kernel@vger.kernel.org
Subject: [RFC PATCH v8 0/2] Bluetooth: LE connection event hints and temporary interval preferences
Message-ID: <20261218232240.784882-1-cochcoder@proton.me>
In-Reply-To: <20261212060727.195676-1-cochcoder@proton.me>
References: <20261210215230.929887-1-cochcoder@proton.me> <20261212060727.195676-1-cochcoder@proton.me>
Feedback-ID: 97716137:user:proton
X-Pm-Message-ID: 5e08526f3d50d7ffbad4bdd9102d82e8e5475b31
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

From: Kyle Pepper <cochcoder@proton.me> Andrea Mastellone <artu72@gmail.com=
>, Marcel Holtmann <marcel@holtmann.org>, linux-kernel@vger.kernel.org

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

Changes since v7:
- Clear a CE hint during wildcard Remove Device only when its peer's LE
  connection parameters are freed.
- Accept interval preferences during remote feature discovery on a
  central LE link and return Not Powered when the controller is off.

GCC and Clang ASan/UBSan source fixtures reproduced these three findings
on v7 and passed on v8. Bluetooth W=3D1 builds passed with BT_LE on and
off. The previous MT7922 run verified hint propagation on v7. V8
controller behavior and interval-preference coexistence remain untested.

Previous RFC:
https://lore.kernel.org/linux-bluetooth/20261212060727.195676-1-cochcoder@p=
roton.me/
Sashiko review:
https://sashiko.dev/#/patchset/20261212060727.195676-1-cochcoder%40proton.m=
e

Codex revised both patches and the source fixtures in response to the
three Sashiko findings, and drafted this cover letter and changelogs.

AI assistance: gpt-6.2-sol

Kyle Pepper (2):
Bluetooth: Load per-peer LE connection event length hints
  Bluetooth: Prefer a temporary interval in peer LE updates

 include/net/bluetooth/hci_core.h | 16 ++++++
 include/net/bluetooth/mgmt.h     | 20 +++++++
 net/bluetooth/hci_conn.c         | 37 +++++++++++--
 net/bluetooth/hci_core.c         | 95 ++++++++++++++++++++++++++++++++
 net/bluetooth/hci_event.c        | 13 +++--
 net/bluetooth/hci_sync.c         | 35 ++++++++----
 net/bluetooth/mgmt.c             | 88 ++++++++++++++++++++++++++++-
 7 files changed, 281 insertions(+), 23 deletions(-)

base-commit: 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845

