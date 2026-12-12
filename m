Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047483;
	b=HUF7mPjhpR5iAonBNJEaCPMWO7BTisB3++DFqlcLz0jSrXIF/q46OOmK5Xf9drRiqdtu
	 bLTH8q3KFMtCPDolkQ8hC0I8NITZM/hqwdZw8cEF3wmT0m/WPJTORHZFG/M24zY3Z8PEL
	 SQlNpF8vTDW2PMuEkD5VPJO8bK9ZoUT41dgPB7GP4MFjnJB7NyuVaayNYZi0D49+eE/Wp
	 nt7Rr+YXvvcXqflJ2t7wNHcPoPAmKCcVatEfpJ99nLeAC446c5eDzQhE/eZFJzH+tGN0E
	 i/2TF0gZ+JQEbiuH/HAikuP62Tlk5MRKP2W8PSshATmleeii9R5eHsNcgShjbTsmXnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047483;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=29yi9zURuRe04L3e8J6p1IkZTG7iNs+26F9UktkrQ4c=;
	b=AN700kHUMUMW5Tp25jyfXjuLduKfWmY/mso3Oe03bcCfAeT+rkpxqEv6KCkJhBKt5wKz
	 ct9rZWdFaJnmi+tulzigwy5vWLPLXF9ACkuB5rCvjbesJIkw7Qveims7EBWfMl6WLTFcG
	 Q9jWngZCDa46zf9mKWDOi3qdQl7rle8+xalrsGm74DUJH4SNXpyaI0LA1Qae9ZuTpL1tq
	 iBGkUc0Vmfb2NGuT0tSwhZp9O/B9ozJHKl26ae0ZaeEXw+tWNdVuaB+X8eMy6WYUqruSy
	 bFurFa5S7f2hldOmOF2DbYK04Vf8RKoyfQJOUeITXpApzluLqKVWizUPemo6plzRFXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=IVsuxX6A;
	arc=none smtp.remote-ip=79.135.106.118
Received: from mail-106118.protonmail.ch (mail-106118.protonmail.ch [79.135.106.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39DA5606A31A
	for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 03:51:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39DA5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=IVsuxX6A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797047479; x=1797306679;
	bh=29yi9zURuRe04L3e8J6p1IkZTG7iNs+26F9UktkrQ4c=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=IVsuxX6AiM6I//WIOSNw1Y1Uj0pZk9Gg+8ptEUGyzbs5VxDu/K2pkVOLTuIbKDUA0
	 MVzygsqQgGWX0PxzjKJvb8ogMzyOk3ynRyvB1HiUnIrI6Pelnh8pAcMourkeStz+v0
	 rauhlFQxTJYDpBR8OhiRR72ayMwOoOqNg9F1wZjtKSbHdtXnCB4U5sz/HorbezMp+R
	 VULDXkVO0gBkForELQrt2HIRZzPkFB/+eyKF2DeK7L0sDHBYYnOqcTpN/R7ABzvWh3
	 cN3cXHDHNUMLN9a0GkUTQHB/N4/Rl0Hd+eibz8s2gFiH+uyhnQ2nFs3zrds5YIQHdZ
	 ZjwrrC5x7NYLw==
Date: Sat, 12 Dec 2026 03:51:12 +0000
To: linux-bluetooth@vger.kernel.org
From: Kyle Pepper <cochcoder@proton.me>
Cc: Andrea Mastellone <artu72@gmail.com>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Kyle Pepper <cochcoder@proton.me>
Subject: [RFC PATCH BlueZ v2 0/2] Prepare ASHA connection parameters before audio
Message-ID: <cover.1797037665.git.cochcoder@proton.me>
In-Reply-To: <20261211062837.22768-1-cochcoder@proton.me>
References: <20261211062837.22768-1-cochcoder@proton.me>
Feedback-ID: 97716137:user:proton
X-Pm-Message-ID: 982c9d2731018bd3aa56f9bc440cec2b49de9278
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

This revises the attach-time interval RFC and adds the early LE 2M
request Andrea suggested.

Patch 1 waits for LE GATT discovery before requesting the streaming
interval. An Acquire during discovery still opens the audio socket.
Keep requesting the streaming interval at Acquire once discovery is
complete. The processors can request their idle parameters again after
STOP, and another service can also change the shared link's interval.

Patch 2 requests LE 2M on ATT at attach. A previous trial on the local
test kernel saw ENOTCONN on both early ATT requests, so this version
retries at GATT readiness when the CoC is still closed and retains the
CoC fallback. The controller negotiates the PHY asynchronously. START
timing stays the same.

The daemon builds and the ASHA unit tests and mocked discovery/PHY
checks pass. In a bilateral N8 hardware trial of this series, both
links reached 2M TX/RX before their first START and before the audio
CoCs opened. Playback still crackled and one side could stay silent.
The capture confirms earlier PHY negotiation for this setup.

Previous RFC:
https://lore.kernel.org/linux-bluetooth/20261211062837.22768-1-cochcoder@pr=
oton.me/

Andrea's PHY review:
https://lore.kernel.org/linux-bluetooth/bf283d795e1bfbf96f75fcea69783d30e29=
892bb.camel@gmail.com/

Kyle Pepper (2):
  profiles/audio: Request ASHA connection parameters after discovery
  profiles/audio: Request LE 2M PHY when ASHA attaches

 profiles/audio/asha.c | 94 ++++++++++++++++++++++++++++++++++++-------
 1 file changed, 79 insertions(+), 15 deletions(-)


base-commit: 7059c22db485a2586c274a810df6489b011264b6
--=20
2.56.1


