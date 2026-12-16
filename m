Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436464;
	b=ktHjL53eNz5X4S+YCK3diNnwHM3KVr2g09dhRcLrYiy3QgIsAEITf53LlCmZ7FYToP4s
	 6Cj/AU7zBsCPBr8tAmqcBYpG9v7Nxet4IOeAJa53jJNba65WHCkiqc2gXROsXUeXptwab
	 hXWULNnkqbuK5tPfhgOX6vYhPoMhBrk1bsS5rhsx9Ptq2c82QynbcT7Ij0eO8kWaj2/7f
	 wyb1y0/AGgb9D1HwtxXhXGjNTFQ39J2+LX84Jw5YM6xr6EgBkQPEPnlQX58jJVPUlAWi3
	 Bi8QcqoyfJwekUomiSWeMTgaxJiWeecr0DiiY2nQtO0khsUOJY7OHXfu18SIXtDfXSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=TUCrV/gYWnqEdMgYoy+y9lESD85Jbgq3rVYJg8YY6PI=;
	b=vOlApuf7FFy19YQ6b3z1nIz6NRBnbbBzySPzipufmgGe+etrdCvUGNR1zangvn16Qejh
	 iKjL1pTISFYhCeAjAT7y+/XW+Ivcbzd+q8MmF/PebnExzIudbYrt6dzN/oKTZpQz/BwgP
	 9+P0/IfpmMWj2GAO+ImArDtPX/FEZeDHviMRWYQ97LLlYm/oviKYOCK/C9M5twYBbkSMB
	 5F95T2aEl4OlR2ucbbpiiXIh9uVP2UMHiJh2SNrPn7ejGmmlBFalGEjHhJehB9CON+5PQ
	 zHptG5VepB9BN83mCHi2jh3fufSTFUkChQqHyQ2m8hK10uLhkbVeoOYXHdBs8n5lpnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F5Qy4wMv;
	arc=none smtp.remote-ip=209.85.217.44
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com [209.85.217.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAA27606A320
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 15:54:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAA27606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F5Qy4wMv
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7db1113ab5eso1158951137.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 07:54:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436463; x=1798041263; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TUCrV/gYWnqEdMgYoy+y9lESD85Jbgq3rVYJg8YY6PI=;
        b=F5Qy4wMvLSSHwvf5vTaE9opMFQ693n/Q9K9fExRW4U65FD5kSnS7vgc0j1hFE157jh
         ZuH5SVK9lxnHgHAs7FgLkd1bFbYQtifzd1XliwQBc6A5IFc0ZcTGvFRNajQi+Jvgkh3M
         Mc2pwLlGAncP4cSRrS3yEramYBPI9sLkZIkXF07BkbcPF/oAkQCJXTrRPSz83lIM/okg
         ZcqFZ99ZZgPThh26LDyO00pQXYwl/GEIAixV0BalB0UABBxP4SWWWp2b4zrH/EUPuojw
         moDDNkQoXocn/AyNZbefH7OzLznPAzmPlvLbnzudqaMn6qe/v2EVG+PgHDiQW4jV/eWY
         +xIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436463; x=1798041263;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TUCrV/gYWnqEdMgYoy+y9lESD85Jbgq3rVYJg8YY6PI=;
        b=qKkYl3jov0Pp8QP4VGVC6er286yZOeBUSbP9bt374Di7yKWs8LItDCKk1Iq9DheVkx
         PmSycDQhydRIrCc3ghIMUHXzRcmgziFqKqYfyYclb6Nvc03a+yqlt1R93ZG0ojtZp7m7
         epWJ0HpKYSUNGKOAxXzxsdnDTyat0gk5WwqsTwRy+NP6HqQfsZYfW6lTLu5GyUPJG+kR
         X5XLsT1hxiz9BFGBOAhmcUM0KSGjmforVhllcjP+lAa2xRG1pMzCt3uM2FG396a09hFG
         8JRR6gQsMcKQRanQ66jo20oO5V/s1VkcTDP8shfLQo6uCHcZAF2/sSEPQsfZuzUTCYHx
         BrWw==
X-Gm-Message-State: AB4q+uH1PwrrSer1+/+P1mL9LRYvUXcOoPwfoF/tm8WW+SyW0cR87mXP
	sZsevB1jvi/4kbBTxsU1ldePl7V6a7vQPa8xdQtdEDSVqYvduvwkxlFm2CqpxOsP
X-Gm-Gg: AZFdTZcrjXhYofGnrGJ8XEqmi8EXATMhi8PoZ9UwOpawLT9mTjrYCmgFhtu8WGX9isL
	WwW44+08PijFxxJUwIv7RYhpOx47Hc+iMZVJIg6eiH0BL7oyLpXZ+/lPg1RQZF3zhzKtrhbnwlZ
	1yOMWDJwPkyQ4Y9CN7dYJnLR5SfIOxBoPfgcTOstQ7t9qABjr2eFjs9MLQt+KBAvwmGYbB1zny0
	HydYfaLRDAx1+lla/hHCTEIOjVcpMZCzpMUlVjQ89YRpBVdNEx24kxB5SguYLUNlBXfk7SJZCjc
	yp3EhWDyio4hOdTC2IRoGn8bcqLomLzEPsqSu2mTlvT1e1nZ0z97ueTN5xzjMx5vaRH7/CJgpiL
	p+v6Txaj2EqNOmyEKz4URirAAbgo8ey1mDVB2qoPlHlRR6UbLVr5Ql2uokmRcL6m/5SXb/mizoW
	2gqgxwys3mVU2MKy/HVJ5o5uaVEwmVUErp3YttlpJNKI6mswx39Fl0xPtefOre2NxvHVSlSTWAh
	43gUixINkweYO/Tfe3WGdvNcv9Amw7ajjzbtJG1P3fl2dKUlPKYdMB4FiHCbOFvF4P9ann9T+Zc
	2ER1quYC0RevgQH2pH/QVsFkBNiRdMrl22QO3w6EFYQmVOSlPPLPFOXyJwXRC3ZAXvoNbeY9f9Z
	MuvWcIUzR75Ed/dxtnl1MxUmlVdt7I/k2VJUvU5dWokUmfOeXY2eESCso/b/qSTK7Daw8zci8c7
	J0
X-Received: by 2002:a05:6102:a47:b0:7d2:cbb5:71fe with SMTP id ada2fe7eead31-7dbd260b033mr1346670137.29.1797436462708;
        Wed, 16 Dec 2026 07:54:22 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc0790f56sm1768399137.5.2026.12.16.07.54.21
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:54:22 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 00/15] test: functional: Extend discovery, HoG and LE Audio coverage
Date: Wed, 16 Dec 2026 10:53:58 -0500
Message-ID: <20261216155413.91596-1-luiz.dentz@gmail.com>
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

This adds 17 functional test cases, including parameter variants.

Observe a timed BR/EDR scan from a second bluetoothctl client and check
that discovery ends when the scanning client exits. Exercise HoG mouse
reports during inquiry, during SBC playback and after a daemon restart.

Check LC3 presets in both directions of a voice call and with SMONO.
Exercise coordinated sets during BR/EDR discovery and adapter power
cycles, checking the channel assignments, negotiated QoS and transport
states. Also check that both members can disconnect independently.

The manual steps use bluetoothctl and the scripts in client/scripts.
The four-host cases use a dual-mode initiator, two LE Audio set members
and a BR/EDR-only peer.

Changes in v2:
- Match only SetConfiguration output when collecting SMONO acceptor
  paths to ignore buffered transport removals after a power cycle.
- Acquire one sink per CIS to avoid duplicate requests for linked
  transports. Check that all transports become active and update the
  manual steps accordingly.

Luiz Augusto von Dentz (15):
  doc/functional-gap: Document timed discovery
  doc/functional-hog: Document mouse reports during inquiry
  doc/functional-a2dp: Document HoG mouse variants
  doc/functional-bap: Document voice presets and set tests
  test: functional: Ignore stale SMONO transport removals
  test: functional: Acquire each unicast CIS only once
  test: functional: add timed BR/EDR discovery test
  test: functional: add HoG mouse test during BR/EDR inquiry
  test: functional: add mouse variants to A2DP and HoG tests
  test: functional: add duplex and SMONO voice preset checks
  test: functional: add disconnection of both BAP set members
  test: functional: add 32 kHz duplex voice with HoG input
  test: functional: add power cycling with BAP sets
  test: functional: add BR/EDR inquiry with a BAP set
  doc/test-functional: List the new functional test cases

 client/scripts/bap-duplex-lc3.bt |   4 +
 client/scripts/bap-source-lc3.bt |   5 +
 client/scripts/scan-observer.bt  |   4 +
 doc/functional-a2dp.rst          |  18 +-
 doc/functional-bap.rst           | 150 +++++++++++++++--
 doc/functional-gap.rst           |  18 ++
 doc/functional-hog.rst           |  19 +++
 doc/test-functional.rst          |  12 +-
 test/functional/test_a2dp.py     |  36 ++--
 test/functional/test_bap.py      | 280 +++++++++++++++++++++++++++----
 test/functional/test_gap.py      |  24 +++
 test/functional/test_hog.py      |  32 ++++
 12 files changed, 534 insertions(+), 68 deletions(-)
 create mode 100644 client/scripts/scan-observer.bt

-- 
2.56.1

