Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797726655;
	b=SJTHNaBayF+jpGr7jxcGi8+OalTZjeVdD7mab+itWbLnLhqxTZpcaS7Kn+1RL7fIgTvb
	 CUGoTnY4l6C0nho+tt/s2tBbjAyu8S+sgSqM7jPGafDBzx1NUxFhx1Uo9WLdbyvvtUOIv
	 BXY3B5zn4w/83KC6eW0PUa4T/vvwZw8kp753RY7IQX7OkEk3RbmViiMvh9O14p2NffeW+
	 KuJu2eDDmwUwawKXvfDcGuLapwu2EVgXfJlTkZaiKqMXRVBqpcizPoOVPuJ4iUKNEojBG
	 guLRow1SgcpKuDB+lTRKjBpK3PgG8JZjxHKH7wziqRyyxpUtvYn7bnLYu8Bh+QNMg7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797726655;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=F8N2238gh2tB2JfnBLZ+lGfCTUwa8h/Spru+HGEee/4=;
	b=WisVjDxm8HmpP0jTA3OLo1t1ToEoKAfDXDkAhu4ZmylfcryKlg4/iwpb1q8CA1cknpkg
	 JORkaNsUSD7nKO6WbN9cMD8igxtKTTem/velIdhA7sfsDEWAveo8YRn96ir9DXcZPzpXs
	 PHRfVdcMBWjtpWrkmC/JU+F9R19xbpeE65YPWKgJdUyNksWpIynMVcA/y9qVxaIFKkHQL
	 5RapTG3H8EEpLppgyEmzmva5UV0GMr/Q1SmX0xmkQScjWUtgGn64nXcPKq1vd17+hfFjO
	 gUk/JhxgtGgZ5C73zmHwpzimXf5DHSuPzi5UP9MXnVqpRd0/PzFG1HGhzTJdH5noY6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=XWIUHnwf;
	arc=none smtp.remote-ip=109.224.244.122
Received: from mail-244122.protonmail.ch (mail-244122.protonmail.ch [109.224.244.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64525606A32F
	for <linux-bluetooth@vger.kernel.org>; Sun, 20 Dec 2026 00:30:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64525606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=XWIUHnwf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797726652; x=1797985852;
	bh=F8N2238gh2tB2JfnBLZ+lGfCTUwa8h/Spru+HGEee/4=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=XWIUHnwfQdnGaf+0JMSjLiqAGOD3enTdP4wbL4nJR2ct6s6b9jcMEdolmpVB4s/PU
	 1jaOe+dqP9SYu3mbPQb9yEqTMmuqUrsqz7RqJiVuJm83g91ZwYeb+cfcRko9Hiwi9s
	 EHMDZ7An11KGGVyeeZOeuHO1UV8m5Lj3KalFAWFjGzm/B+4dxXuDUcnV3hFdUu0NHj
	 r/V59v2CQf8xnJzQhNdtehxwvOfDEgH/BfqarFp0r+EfNC5is/YRdkfmHko9rsJT1t
	 SknMYV7BeghFw+6lhJpnBJcXwlGtDkCsHGK6ulyrAETZR3A91m1xhzwlpqzfUsbW3y
	 oty7ChBjbX/NQ==
Date: Sun, 20 Dec 2026 00:30:46 +0000
To: linux-bluetooth@vger.kernel.org
From: Kyle Pepper <cochcoder@proton.me>
Cc: luiz.dentz@gmail.com, marcel@holtmann.org, artu72@gmail.com, Kyle Pepper <cochcoder@proton.me>
Subject: [RFC PATCH v3 0/2] Live LE interval requests and MT7922 PHY selection
Message-ID: <20261220003017.853093-1-cochcoder@proton.me>
In-Reply-To: <20261219081013.669804-1-cochcoder@proton.me>
References: <20261219060120.116861-1-cochcoder@proton.me> <20261219081013.669804-1-cochcoder@proton.me>
Feedback-ID: 97716137:user:proton
X-Pm-Message-ID: ab0a68636fd74a37e9e48a4bc3292de88970b29e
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
matched control. Non-ASHA MT7922 peripherals still need testing.

Andrea Mastellone tested patch 1 with BlueZ RFC v4 on AX210 with
Nucleus 7 (1M only) and Nucleus 8 processors. The live requests kept
latency 5 and the six-second timeout, including on later connections.
After a forced drop during or shortly after streaming, the first
reconnection stalled at encryption. Recovery took about eight seconds
with the six-second timeout versus 1.5 to two seconds with one second.
The MT7922 PHY patch and real link-loss detection were outside the
scope of that test.

Related BlueZ discussion:
https://lore.kernel.org/linux-bluetooth/cover.1797037665.git.cochcoder@prot=
on.me/

The test kernel also carried the separate CE v8 series:
https://lore.kernel.org/linux-bluetooth/20261218232240.784882-1-cochcoder@p=
roton.me/

AI assistance: gpt-6.2-astra
AI assistance: gpt-6.2-sol

Codex helped analyze traces, develop the changes and run offline checks.

Changes in v3:
- Shorten the patch 1 subject to fit the Bluetooth CI GitLint limit.
- Record Andrea's AX210 results. No source changes from v2.

Previous version:
https://lore.kernel.org/linux-bluetooth/20261219081013.669804-1-cochcoder@p=
roton.me/

Codex prepared the v3 mail text and checked the subject lengths.

Kyle Pepper (2):
  Bluetooth: Add mgmt command to update the live LE interval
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


