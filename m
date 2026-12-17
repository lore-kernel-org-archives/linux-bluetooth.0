Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797475319;
	b=5diMAfLO+E3OxVwHgxLrxTYmz7omJF0tuy01moQuWXg5SkAyydzsXbWsRTuCR6emWWmI
	 uE26h7J3BsNPJhq82gP/qm3zNpz8R0cq5As2xKRziizsMXyzB7ZqmA7er+24O6yRGPGEr
	 /E2TkfM4MqYsIoq9NSD21i3nOSbTs0eFdOntd6V8GFqWOJgEoOr7UcZzds5QtLPGRhIbp
	 6y0/GtLTIxeAYpKAuoTUdl40uxsreiJYIYbW0wvqTL47wi4tINlkSl7GiPAdnruOxgsFC
	 ELF93tWJ8e6NAdSynNtUesauqvMEDIMeMBMP9+QBvCw/4PytMrHxY/PYwEuTMjil4pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797475319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=wcki8cFcg9cRMTsaIXM7IhwR8wvKD5hng7FjDtE2Ps8=;
	b=I6Lu0YuMdKPs6TrVU2w5TQqlpaOKu0QpGbUK0nC+4BUQ6nihhOBNI1ygveGKz32PpJ/y
	 fmw2E4fBoM8wMRAhQxSPJ5AMhrzm7Bzez+TKk/pV6ZkOTbfnm2if4n0rRONLBY5LycAdH
	 vPZk+rix6nm8UPGv1naTJBrixcW6IUEbEA/UXCozCpDAQjniwf8SEwsL5SyJ0FhRk0s2h
	 AC0MxDXI0uyESqZsX9/wNOz1ojjd1QLNnrSxNxSBYyugCb7KY8QHqq4Cy/fD2b3cuqvdl
	 LQwJGCqN4oO9odlbPhGNkwm3oFLrqW2CZcBkxMM2BqATB2cYULDG/i3WpbXxL/1IQ3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G7EkQoJz;
	arc=none smtp.remote-ip=209.85.217.45
Received: from mail-vs1-f45.google.com (mail-vs1-f45.google.com [209.85.217.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1207D606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 02:41:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1207D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G7EkQoJz
Received: by mail-vs1-f45.google.com with SMTP id ada2fe7eead31-7db1bb9523aso534665137.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 18:41:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797475318; x=1798080118; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wcki8cFcg9cRMTsaIXM7IhwR8wvKD5hng7FjDtE2Ps8=;
        b=G7EkQoJztlVVQWVpla6u8Hsk8MvsKxVJkYy6ST+wquLRO3QT49iq23k0rjtqx/NBgy
         fnogvrqUc25NoiVqufimE/egytrVDID6V38W6c1FpFgTnEvr0USeh/xcQGOFPGoCTweg
         SbaIFcjfLBg6YeyKTWf+f2heCeoHC47Af2bx8edpgeJ3sgjYoHUJrqUYVRU4Brt28tC6
         oW3ayqt5MktAgdH34gw4v2IRQhOeScVt83GBSHMNGYCd8najFhZ12JjXdG/FbDdShsAn
         0gOwpcqqjMOqZNRoLlk42CAShatE1P3EgdtK3kmhb4UWGDhg1XeqAhJ7wQF7bFfvgH+8
         oMvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797475318; x=1798080118;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wcki8cFcg9cRMTsaIXM7IhwR8wvKD5hng7FjDtE2Ps8=;
        b=qF2XsaOKzIARFe6Oa17BgiE5j41Tg7OqZkPYedWivihN6IPTmlYyIhijqiRkbwIftX
         T3uGbr7VSvhgmqs80M71Y3jQkBmxRt2NvDAzn9DNRrejPLoUntFj5iv57Jil9b7iMPpN
         eXN4GV3YXn4l6tYCanH7H1jWaQqzxljAF4TIcljDdxx+9+tXVqjfKkB4Q5cqPU9hn6he
         bmGEqjzKLgP1kqDBhOyKMV+T2zR1ZSOmVnpsWSoXEqY2HcQC7Ahqmsz1CV41hybD/aB1
         qmHUTGsA5fSIsDEH9ijcQxq3XKXIyWZQA8n5Su81hKTdZ7KjhZsPwZfBDGg6Qn/1p4ci
         ZvDA==
X-Gm-Message-State: AB4q+uHkmlfC34LH++tgbU7g9UAdn3gdmDuQBnLx0k86MCdWcSlu9kfv
	EB6m96ERtToHr1FeCVhXUiREmVQcB57PL6yqihAWJ5t5GGmmLd79bvLAZH/U8JA7/YE=
X-Gm-Gg: AZFdTZeeb1VM7dvGQ80yrhn1qm0KeVDXuasvQpjY5YiV7/3hArAfsfHVLXVHl88XIT5
	FM+h7OyO+x4HMfzqc9fkOHCsMkIWNmmN12nljmz+HdOPKwZETToXmJh0G+PUBszbVEwXpXyxNhJ
	jJrI9UjNWu16GPRYNrorHoKxcIRKwDV1fuqkozjGlpEx+dC7Pu8lVN1Z2M8CmlR/EMvunoIvcLY
	6IGjPLVP5qP1Y2FiB+rgajxVaCZtOQrdah8xRGeuGNDNFEFH3rMXA2SZr5We7zF9fa1uUZKKuMB
	CyS20QQMn6/Ca4XjbvbMCJ+NFdCfkvUrdPBvmARJSYM9wCeHbnfX7y/VCxiiRYBgKuKwWii5t3n
	MHqafzjlQzJs/2dhTyhk4WkP1RnJ8kEwly7seeHeJpKVQXIePHCWezwlxY4CKfd4IjH0mEtFiJ0
	rnd0jADWlG4HpxAORrvv64Mm6QZ6OJwsG0EWP/2H3lGQWVy6ThzSyq+DBn5obQaKR9gT4CnIFge
	HhKynOIUr7bretcmBI/j2sBYMJGhrfGoQwXzQTdLSlMuIYH3PajqdYozNSK2Rg6B5ZUB+U4HgBL
	CZ8+SzLEaIQpcBr4PaFQBD7qVeFj1fRxLFC1YnhguMNWluMBBeZUhm+yu9nBzntTdIfUbTIjTWa
	DKUGXJSCuvex4GHgJJ09LqLgxwhrDyIQW9OEMLaA/M/m1Fkf2jy03UmNVs08sMQmaKFOwQLb7Kc
	Fj7kkzQcmmLqOUIgU5pJukOg==
X-Received: by 2002:a67:e713:0:b0:7db:ca8f:975b with SMTP id ada2fe7eead31-7dd6c359483mr61269137.11.1797475317961;
        Wed, 16 Dec 2026 18:41:57 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc0790f56sm2242807137.5.2026.12.16.18.41.56
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:41:57 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v3 0/1] Bluetooth: Fix discoverable timeout handling
Date: Wed, 16 Dec 2026 21:41:46 -0500
Message-ID: <20261217024147.512909-1-luiz.dentz@gmail.com>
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

Expire timed discoverability before the controller goes to sleep so
that the controller and MGMT agree on the discoverable state after
resume. General discoverability without a timeout survives suspend.

The two legacy advertising fixes from v2 are now in bluetooth-next.
This leaves only the MGMT patch, previously 3/3.

Tested with the companion BlueZ mgmt-tester under QEMU. All 23 tests
matching "discover" and all 6 tests starting with "Resume" passed,
including expiry of both timed modes and preservation of untimed mode.

---
Changes since v2 (following Sashiko review, with OpenCode assistance):
 - Restore the paused global advertising set after the other instances,
   taking shared handle 0 into account. Refresh the private address for
   both legacy and extended advertising when needed.
 - Defer bondable-related address updates while suspended and derive AD
   flags from the applied mode rather than a queued command.
 - Distinguish a busy controller from a command rejected before changing
   settings. Drop a queued timeout update superseded by a new mode.

Changes since v1:
 - Initialize the timer at controller allocation, serialize changes with
   suspend and defer address changes while advertising is paused.

v2: https://lore.kernel.org/linux-bluetooth/20261216210756.369575-1-luiz.dentz@gmail.com/

Luiz Augusto von Dentz (1):
  Bluetooth: MGMT: Expire timed discoverability on suspend

 include/net/bluetooth/hci.h      |   1 +
 include/net/bluetooth/hci_core.h |   4 +
 net/bluetooth/hci_core.c         |   1 +
 net/bluetooth/hci_sync.c         |  72 ++++++++++-----
 net/bluetooth/mgmt.c             | 147 ++++++++++++++++++++-----------
 5 files changed, 151 insertions(+), 74 deletions(-)


base-commit: e3671e6b14eca4a112a8f4ea8bc6e43b31f5131a
-- 
2.56.1

