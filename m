Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796262917;
	b=hsKe4HleYgQOQX0Jw3RfFbtF3MtyNJjiHz/3K1kRFvNcallQO3A/xcltRcn/ejTywIwy
	 9QDgDfa3pcoh9GZpY5zJX/inR5sS6qGnzL2gsqvqGM5/f27c2ctwv9noV0PtSvUB2oq1h
	 Flqbn3maTX+ebUF/J/bPAX4USmi1+a6AllMokKML5OG5NIBPT9rzWg0UXwjwUorzwIsw0
	 /7RUrh50bJieRl7Np4uv/oiRFObEBwgAJRu1hmpHyS7tJ5A9/pczlRoL2QpUrkJdXNU7k
	 kyE8MZTEJMXv16GRaW4zCRh5lEIf8aC+q0omYsB++N8BW24yrTWKE+pYcCaWKbXNsdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796262917;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6UZlt4P9ETVg5VToHZjbF8zvtE0oRJgYYke4ID/inV0=;
	b=1ECB+m2kFBnmk3lLSbPKcKPW7WB8ssK6N427PZHFrCKJFBaU6KJeZZFBRG0Laefs7n8L
	 h2aGoDChNnYHFo5JtLsVibBr4BQo/Om9fz6IKP6/MgsaVr660z7zDLeMWBXKhSOsDdfHo
	 77Fi62X7m+73kpUsF7Rl+/PL2/DUjsB7wpX7IGkjxNTW0HNsY+sjvR1HvWCSQMfgdxNo9
	 AYRc4m+M5RuaJ1miYC8EInq1JiwFZ+TqqpQRYZNLzXIFXKT5Qby3Bx6xb1bYh/oun9Pzv
	 wH8tVFUy5TEzVa45O+tEn4DSmLuJsdoaEcgYCiou0nwDLWwiM7ZsbE78e1E1b4ANm6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=gYuzxzKh;
	arc=none smtp.remote-ip=109.224.244.116
Received: from mail-244116.protonmail.ch (mail-244116.protonmail.ch [109.224.244.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D27F606A332
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 01:55:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D27F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=gYuzxzKh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796262914; x=1796522114;
	bh=6UZlt4P9ETVg5VToHZjbF8zvtE0oRJgYYke4ID/inV0=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=gYuzxzKhtwBI/KKAdP40o1gsHiFN+O+GfQO4dUpu5LMmKWepbCC+SUCF4lWNwEwGO
	 A0rjvMvblce1kO45ZXeg4QoSHVzzHD1rQkWhhU/E/8JJHY3NeINLDcAVkd/GGrFoiz
	 Vr1zSa9GGcIpojcqsmVPg8bYOt13/0OCfCaEnLnRd0Vt96f0vwJfi0wTM1a7Syr3GP
	 c6qqiUN0B9/ehjLMoP6UM1ugCUCIif2l6EFhduB1Dq5a9rHgqRz/7PxlUa698eHO9D
	 HPCk/sPbgm7hUrahv+OLpEJdlui0lZYvEbHlzY8HWILb9KZnuG8/oUKqaKiCduEZII
	 tfXzWaW704eXA==
Date: Thu, 03 Dec 2026 01:55:08 +0000
To: linux-bluetooth@vger.kernel.org
From: Kyle Pepper <cochcoder@proton.me>
Cc: marcel@holtmann.org, luiz.dentz@gmail.com
Subject: [RFC PATCH v2 0/2] Bluetooth: LE connection event length requests
Message-ID: <20261203015454.3566161-1-cochcoder@proton.me>
Feedback-ID: 97716137:user:proton
X-Pm-Message-ID: a042895622a81a162e235d6fca7bfb147532af83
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

Expose connection-wide advisory CE length hints to connected Central LE
sockets so ASHA can request event time and wait for setup before START.
First correct synchronous LE update completion matching and error reporting=
.
No controller-specific defaults or connection interval changes are added.

The hints are in 0.625 ms units and can be ignored by the controller.
The API uses shared last-writer state, not per-socket reservations. Option =
23
is provisional. The getter returns native-endian u16 min/max hints and an
optional s32 completion status; its full result is eight bytes.

AI assistance: Codex (GPT-6).

Base: bluetooth-next 7a1a7a5baa1e0f84d0568fc999421ee7dcbccaf5.
Changes in v2: patch 1 is unchanged. Patch 2 avoids a recursive device lock
on cancellation and balances queue-time references and pending accounting.
All other feature code is unchanged.

Previous version (human-reported Message-ID; archive fetch unavailable):
https://lore.kernel.org/linux-bluetooth/20261202235608.3238527-1-cochcoder@=
proton.me/

BlueZ companion, already archived:
https://lore.kernel.org/linux-bluetooth/20261202160403.226082-1-cochcoder@p=
roton.me/

Validation of v2: defconfig with BT/BT_LE/BT_L2CAP enabled; W=3D1 hci_conn.=
o
and full net/bluetooth/ including l2cap_sock.o build without warnings.
GCC/Clang UBSan tests execute the production callback and setter; the old
callback reproduces recursive locking. Unsigned strict CheckPatch is clean
with the human sign-off check deferred until DCO certification.
The exact source has no hardware, PTS or running-kernel lockdep result.
Older integrated N8/MT7922 trials do not establish general controller suppo=
rt.

