Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047527;
	b=050YJr3+iWtYXZGzGlXt7rHIvuKpkVQ8Mh5PAmrIaW152ZfUAR48gWhtTJ4DwtdQUTjs
	 7KUpNSYE0QbI0HXI5KhCcOdW3nHkoq2URE/JjuDRWmPzRLg23VaitZ+I7V7pwf8DYTEmz
	 atsmNNhtoK/8MAtxm0gzVGdwDSwG3BYYTcSVJVk58PVeKOFwIVHnXL91Tg+jUrJHJ80kw
	 1rybFqgCQPeuFn7M4rRhaiJ49mIAaWNQgLtaQ3CeCW7NSEYOUm0HXNCHT+Rq/QJ7Q3QS7
	 3R92BNxUgGaCNHZfkffmuLJ0LEgNwrWE35oA0O7U/svpE0I/fljhN/VINAREUtwW5Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047527;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=JvFt2KD5rooWARjDyBlI+zuPRjWQuPGQKavaUifxUrE=;
	b=WCmuOtzFRXd2x93SZNPusCSWw8jmc5V1CwfuLi6JLncQCQrlPaAYzoTD9Zh9AhGx3tz9
	 yiuiQE9T3K6tqQE+5kXooH4xRKBYshAtC/JiJ68I+sFUTamk76QFURtg5ZgYKfBceJJ4M
	 OOTUHJN1pkzVx4nwo8WyzzCDSDAOl072E4KCbFJyfGiRVwCcElZlg7qUayf7t5w0xs3NE
	 tEyyWhiBHGQZLXkj2V3KIcli7HvaKG/AkOtgQilgBeaU1y2socuJ9EG1B2SmVIyLrv5eP
	 crRlOqbb2AmENcTMu540ZoT2PFsV2LeOgfkgheiUsinrlD97pjgWxvtgtKXcKJVLBrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=L4lYOcn3;
	arc=none smtp.remote-ip=109.224.244.17
Received: from mail-24417.protonmail.ch (mail-24417.protonmail.ch [109.224.244.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2E12606A31A
	for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 03:52:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2E12606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=L4lYOcn3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797047525; x=1797306725;
	bh=JvFt2KD5rooWARjDyBlI+zuPRjWQuPGQKavaUifxUrE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=L4lYOcn3AQToquuecf9P17naEwpXOhQVOrtat5PvU23Shb9iEohue1tHbVk7uuYX9
	 RK/Jea2fq3rAb152mzkSJQZ1wHcYJugEMA5ThrW+Hp2aCF2xAqjU8AMzWOqSg8fmHv
	 pIlDylggSj+41QDAsMXAjROZAr6F3XPKnnt7bggLfmvZsrS887YAjsWFNQUE/b7kP0
	 M0SF9Yj1qYAuJA4kIXx5dsTHJnrUkLi4T+KPlmS2nvDCjg8R5/TFid1vVLQBW4YPhl
	 H2aaHcOl2XvzStE8qVsCXx/SjSojol9e6IjiJNHDRWUd6nXfU1Dm9V8L0wGy2bhMYo
	 ibn5XVONvVDFw==
Date: Sat, 12 Dec 2026 03:52:00 +0000
To: linux-bluetooth@vger.kernel.org
From: Kyle Pepper <cochcoder@proton.me>
Cc: Andrea Mastellone <artu72@gmail.com>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Kyle Pepper <cochcoder@proton.me>
Subject: Re: [RFC PATCH BlueZ] profiles/audio: Request ASHA connection parameters at attach
Message-ID: <20261212035137.1086454-1-cochcoder@proton.me>
In-Reply-To: <20261211062837.22768-1-cochcoder@proton.me>
References: <20261211062837.22768-1-cochcoder@proton.me>
Feedback-ID: 97716137:user:proton
X-Pm-Message-ID: eeaa100b765e5246181ad2d46e0c734ac393651f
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

Thanks Andrea and Luiz,

In v2, the early interval request waits for the GATT client to be ready.
On a cached reconnect where discovery is still running, the ready callback
makes the request after successful discovery. If GATT is already ready at
attach, the request goes out then. Acquire can still open the audio socket
during discovery.

The second patch requests LE 2M on ATT at ASHA attach. If the request fails
before GATT is ready, it retries at readiness while the audio CoC is still
closed. The CoC request remains a fallback. In a bilateral N8 trial of the
exact series, both links reached 2M TX/RX before their first START and
before the audio CoCs opened. PHY negotiation is asynchronous, so the
patch requests 2M early without adding a wait at START.

