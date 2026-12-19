Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797660506;
	b=N1NpNKNUNf5z657bTUvg6WHpWeiMWkfLv4J87aKYJoVlT8Sbqn0tM7Ariw0V0slFoQ0u
	 08xJ9D5I6t/bp0PB30E1Z9lrKG1+JMvofymcpKlJf60DhZpY8j7c8iz7lR7czNKjJ4z6/
	 RM3L8b2cCWmfNpIMf/mjsly1RthgCdOKlWs07Wa7BP14WB+Dgi9EbEJdA0kGMPr9IS4UQ
	 cA+jGWYn71kw2tCw2/3soXKqkM5wWekGrENzDb4LuqL5T4jy89ypM9sEjYhmNhhvk19gO
	 +2cgQNlwEMrreJs5GAblizh8UPPEv5dA3ZOnpOpthnSwWTUdD4V49a88pDx2/Tc6hBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797660506;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=b6mQjvQ0eC2CdkXeig0cVcLVABzB4TY9bLb/vF94Lsk=;
	b=QVZIyaJlyLdpeXh5k4+Z5JLWFWwNAg6wtlQAp2zauDV9QmS2Vu04Mb0NmlEMJPZnMSXT
	 ZZqpSdwLXXjGlOqKhRtARaQ/441Qk/ZtFOUhGL5XHaoIGEUFXnhEwo1mElJStRUg4mEoC
	 GpUFNTjQ7grxCMZ0h7gk2MG/doOtGVt/fyYpnXf2AprQxo/Q+7WVbP7e2O3LC1qEj6Bs1
	 c9U8Q9d+LcEdhusszn2Pcou2iJiIwMgHLlI5jB7ArmcSlHQAKXZt3c72qgEN5zmWqPK/c
	 14TlBjN2qkyvcYRriFxN07SpadUVyRpZEuQ5XDIqvmGlp8jmNbvqnQHT76it5B8VTVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=A27ktP2v;
	arc=none smtp.remote-ip=185.70.43.22
Received: from mail-4322.protonmail.ch (mail-4322.protonmail.ch [185.70.43.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D0F1606A32D
	for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 06:08:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D0F1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=A27ktP2v
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797660504; x=1797919704;
	bh=b6mQjvQ0eC2CdkXeig0cVcLVABzB4TY9bLb/vF94Lsk=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=A27ktP2vv6wkiCesyLLTwlLiHGTu67rhz6jmMfr7CrsoU3F2FcHrp4kO2Rmf6Ilhw
	 sehICfXHOvPTEtAYpWVYfvk+v+U1elWk9V+hiUUUoqLhbFbJxj3KBUDMbAtCloWNwK
	 faFWI/GhiALIFgReU41/3R98xtmfQh7BArinabXg+htP9qZ2ectkwFlf7JGkVH+gWk
	 7KGutTZ5wMaGLnmU6ibenqoNhlcDyWZbr9qvZcnpv8dvM2kcR/ggr3sO7YFZ5dw5ky
	 a/ImjgvN/5aolHVo7D/s56Ky3+XTU468ibBmk7j4tBSceOdVIYs6Gdq4C9jeySSU5t
	 yV4/cUfx4Uckg==
Date: Sat, 19 Dec 2026 06:08:19 +0000
To: linux-bluetooth@vger.kernel.org
From: Kyle Pepper <cochcoder@proton.me>
Cc: luiz.dentz@gmail.com, marcel@holtmann.org, artu72@gmail.com, Kyle Pepper <cochcoder@proton.me>
Subject: [RFC PATCH BlueZ v3 0/2] Request live LE intervals and leave PHY selection to the ACL
Message-ID: <20261219060757.157042-1-cochcoder@proton.me>
In-Reply-To: <cover.1797037665.git.cochcoder@proton.me>
References: <20261211062837.22768-1-cochcoder@proton.me> <cover.1797037665.git.cochcoder@proton.me>
Feedback-ID: 97716137:user:proton
X-Pm-Message-ID: 7a853943edd14fd3ac41cff627b1a30868620932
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

The active interval request preserves the existing latency and
supervision timeout without changing stored reconnect parameters.
The PHY experiment follows Luiz's review and moves selection to
kernel ACL setup. Neither path adds a wait before ASHA START.

On MT7922 with two Nucleus 8 processors, both links reached 2M and
20 ms before the first CoCs opened, with a six-second supervision
timeout. This single combined-stack capture
establishes command behavior. May need a regression=20
check with Andrea's AX210.

Previous revision:
https://lore.kernel.org/linux-bluetooth/cover.1797037665.git.cochcoder@prot=
on.me/

Linux companion:
https://lore.kernel.org/linux-bluetooth/20261219060120.116861-1-cochcoder@p=
roton.me/T/#t

Kyle Pepper (2):
  profiles/audio: Request the ASHA interval on the active LE link
  profiles/audio: Leave ASHA link PHY selection to the kernel

 doc/mgmt-protocol.rst | 28 ++++++++++++++++++++
 lib/bluetooth/mgmt.h  |  9 ++++++-
 profiles/audio/asha.c | 60 +++++++++++++++++++++++++++++++------------
 src/adapter.c         | 31 ++++++++++++++++++++++
 src/adapter.h         |  4 +++
 src/device.c          |  7 +++++
 src/device.h          |  2 ++
 7 files changed, 124 insertions(+), 17 deletions(-)


base-commit: 7059c22db485a2586c274a810df6489b011264b6
--=20
2.56.1


