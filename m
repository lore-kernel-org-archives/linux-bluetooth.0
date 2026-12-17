Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530840;
	b=kMm5lO6l9ohIFs1yeWKSD/jC4ck7+Po3chNNdfi8dkUCLsPZcttQ5dioROmKHOEabWga
	 i150Lt8asQQqMH6FpoOEv7XZ0bb81aq3SwWfuyVseqj5ohoziepAv6cvtzQSwf/TooPHj
	 ro35jSyWvHAnK6UfhgvLXr8BsqCrXU8bgLqVj+ov+3ifw7ZWnUcwEvI6bUFmwTXz3V9gk
	 Cr3t2TsEbYbvgd5XMbXomR/zycrvbZXKcP1j/x9i1v0z7O/FLGDKYoqbMxNovkrLzpMJ9
	 HTDB6ekjm697/5HYeFkSHGOUyd8TvktltDM0sWPGst8w6/BCuZzf0r7PrZac2vAKLOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=E3bpkSiuar2g7FYQ/OKb051aTystudWauEOlzxsxYvw=;
	b=d4l/wBbqomT3SSlwmjeMJupET/FPoPoOh/VAMMoYoR6xtHEPtwImchNBdkChpYoNFTjR
	 aqFybKiL4qK63aYi1SPsg3xQ+SfWIXIfeIpL4XlRdypUFqD19vvdnehItLtiGa77iKNds
	 TIYHZ1skdf+RoCgaXmm2ORx3m5EuL2p+phaZ7sHtVk/HoYwYVqb7KoOKtN9gP+MTXW8Cn
	 N9o+oaKCOqhvsARrckhV3CyTYg4mBGpDSYS2QVPH/juBL1L02Q3qB4gq/Odv/K13yWI/X
	 3jWMz6+yf33gdX/JI3QRa/xnnrFapJB0WT6510J2zSKC+5pRyHtwBy5CGjSzVoqjK0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ABvYosQa;
	arc=none smtp.remote-ip=209.85.221.182
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com [209.85.221.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5A70606A323
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 18:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5A70606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ABvYosQa
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5f17c7bea8bso520208e0c.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 10:07:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797530839; x=1798135639; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=E3bpkSiuar2g7FYQ/OKb051aTystudWauEOlzxsxYvw=;
        b=ABvYosQa+TTCVFcowJd/Lz0pIETtrtBCZvCv30zc21dfyJhP2SfQ8NHNEx3Cm/E9sl
         qplqTS9DKYjfYaxMBTTPmuw4K827l5kRaF44yHtEin9OyTrSH4dKEG62leWQ0y8ukRKc
         4UUPFo6LYyx7Wc1Livonf3T5JWNeAx13BjvmR8v4r45WuoQzWqip6ygg5i69kerLjxtm
         RRxREbj7jjxvm2sJy/J1/fYjwSx2ZCibohrk6l3G97Cbl+nFEe2DeuU6MORlwx/SUcIm
         fT2xZGsdI4HpbWksBAJH92Okd6j8OFl+hVa8qGzWG3OCGj9rhN9u1Oi3o2fq9I/qisa7
         ZJHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530839; x=1798135639;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=E3bpkSiuar2g7FYQ/OKb051aTystudWauEOlzxsxYvw=;
        b=F9co2ZtF1u1ZrsKVJe95/LSoNr0+aYJi5dAw6ziAmjXqautqO+A20BAfLBoxbikGqe
         dVD9oibFAtVOm91BdpElJ0cE0s5hAAuZdCGNXGuwOQdsxxKFKi+5ZmYM7oEhMV7aoB1m
         Uw7rSZJ7m3zXBkd7snovJoRIRdXv3sBuoEO546FAmXvAQTYZ5HENEyxBi5MVgsFzTnqA
         ljpiYskiABUykwAXWXpUq849Bhc4mk0ELZ+9z2OQm3yTRlZlnzlLTRpJG9i/aMlKl7z+
         QkDNNy3BC0SY9H+rnbzXHz5fhzxK7D1EBQAaffS2jNURfiHlM1h1gWZY/5mJFamGfzev
         rBJQ==
X-Gm-Message-State: AB4q+uGHv+HYF+BavpVZ/RTbzau3p5o5c7igN1YabQwFW2Nuc2R3Ifwj
	uK41mg9B8vBcFjL2kON3IODv1bvHX23IDN3cepJshYKyC6kQb2+K6tym7pFIRYTk9gs=
X-Gm-Gg: AZFdTZdpjxNGFL/NuGipdD4k3gAiNgrqnoQrKK5nCXaBl/EAs0nx1EsHImyaWs2OXqI
	NqVwLkc4fH6Z0JQWRLN5Aqyn329tFIpdCyv7ILRfnezQmPz5mA5sGJsxOXMI5V610LS6S0+lJ2p
	XawtavyXxQE/isYRL6ste+GMr6ZwPUuz+36cXr2YTapuiuSvm+JAfys26V39hhBx9XXWIm1nBTw
	Rnv966bX9PFg23jt6jGF2UvhetnBAH3hiiBlSWLllg4oHGEYL1mCWB9j3TkFjatrA8qmq7jpnfi
	VnCR2+SuRXh0/fSiGzZlsM6UQ0+bPEIeSMQkqrIEpGpFMIy3tyKpkylxqWz1qf9tR7p4U5oxbxu
	otU4KRkozcTLQEm3//yzpT3fUtvurHCNG1oGDxoRVfv3gsYIGuSIoROrx6iN2DUPpKV4/gU45aq
	jn4tgW/if/lo8a2A6EK2HzRpPbwLDdWVfhmftJaC0E3+mUtLbSGf/KJT+96kOaX6qljwGXxtAq4
	ebcFkgJfq0Ng1YjZdvFXFW3aVwO+HkSTzziXRGnakISOy1wDdva34pGQQsaxXZ+qLzqd4XcL8j1
	bSo4DpQpcLxb4dNhHnCTncsb8+lgz/JY0Jp1tSbO4/mpxVq24BQOn0FkllBBzSL6SxjHdDPbllk
	hv9+4eHWbZowjPJoqDtXZQmdO2B9GYxuZLvYlwA/W1lROycDZZb+mt1DVEn+sQEFbMLsOOS6F/q
	Xeow==
X-Received: by 2002:a05:6122:130f:b0:5f0:428e:5866 with SMTP id 71dfb90a1353d-5f1bfaae9e6mr1702301e0c.2.1797530838766;
        Thu, 17 Dec 2026 10:07:18 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a17002fd6asm3013694241.1.2026.12.17.10.07.17
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:07:18 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 0/3] Fix btvirt timeout use-after-free
Date: Thu, 17 Dec 2026 13:07:06 -0500
Message-ID: <20261217180709.939661-1-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

btvirt carried its own copy of the mainloop timeout backend so it
could redirect timers to the time travel calendar. The copy missed the
fix for a timeout removing itself, which crashed btvirt under ASan in
test_a2dp_open_collision. The calendar timers had the same problem.

Move the calendar into the shared mainloop library, schedule
timeout_add() on it while it is open and remove the copy, so the
timeout unit tests also cover the calendar.

Changes in v2:
- Move the calendar to src/shared and use it from the shared timeout
  backend instead of fixing the copy in emulator/timeout.c.
- Fix a calendar timer removing itself from its callback.
- Drop unit/test-btvirt-timeout and run the self-removal test on the
  calendar in unit/test-mainloop.

Luiz Augusto von Dentz (3):
  emulator: Move the time travel calendar to src/shared
  shared/timetravel: Fix use-after-free when a timer removes itself
  shared/timeout: Schedule timeouts on the time travel calendar

 Makefile.am                           |   1 +
 Makefile.tools                        |   4 +-
 emulator/main.c                       |   2 +-
 emulator/timeout.c                    | 102 --------------------------
 emulator/vconsole.c                   |   2 +-
 emulator/virtio.c                     |   2 +-
 src/shared/timeout-mainloop.c         |  17 +++++
 {emulator => src/shared}/timetravel.c |  36 ++++++---
 {emulator => src/shared}/timetravel.h |   0
 unit/test-mainloop.c                  |  71 ++++++++++++++++++
 10 files changed, 120 insertions(+), 117 deletions(-)
 delete mode 100644 emulator/timeout.c
 rename {emulator => src/shared}/timetravel.c (96%)
 rename {emulator => src/shared}/timetravel.h (100%)

-- 
2.56.1

