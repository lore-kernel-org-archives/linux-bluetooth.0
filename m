Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005874;
	b=q6pf5+9cy+x9YOiefQN94/xl/e3hs6iFxwliHd4wv6nj/5OueKLidDOXCgphavOQR5Td
	 vgPRNepuiSYHHufhardA1y8b63Lf18dYRHUoXgBtBqaGNViOwWjltwrOp8GP0RXDZ2ogl
	 sFCQ03+jbZSV+dpcvGWv49m3d+fNt+09hwKw8bBwMxBj9FFikHno02dMkbt3gatwTkhov
	 1KevA/bTqCfu+0jB9IQbV3aX4l/z79R5QfDC3lWFdk10cvHj1QfbKve9Lnl1Jg8FHPX6a
	 9LPJ4/xvHaMITHSuQ+3xBRMUcZULszpOpWCybSeXDy3U/qN1+5KIo1AANQ2pf/KpBtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=1bqGOL+HIwT/oIzIJeGZYsJeNzZg3S+0rSjsdRHXqak=;
	b=NuUE5/Pd2PwaMVvU0zsj+7GHszMPiQqUvjH+gNz3h3ctx1tEQxfP1CHtQSisA7bBiTxB
	 FEFrfmfr/qU1uxIKMGBhSZ/Zbiyhklw5oD0zdkyZ/RgPRUR1MPnvzXwcGLk0S6px6qxOx
	 7bZEmNSFDUliyQ9zFU5fjgCwDUHHT1uei60RtNxs9SzICMvB2UMQ74yxh6JcN930kAcLy
	 jiQe2PWJJh8djYOpXN+6iJILp/AoxaY1PiY7u73V+SPF2NBdEgBTiN4p2Vhu4ZfYxSthG
	 TvUZXzlwer4Ou3HmSS/SnjH11/NowUxWAFtfxgINwROZLLCq3iCE83lXn/x+Z3kDudw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TZIDKwcs;
	arc=none smtp.remote-ip=209.85.222.49
Received: from mail-ua1-f49.google.com (mail-ua1-f49.google.com [209.85.222.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48D56606A31A
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:17:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48D56606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TZIDKwcs
Received: by mail-ua1-f49.google.com with SMTP id a1e0cc1a2514c-9908c849564so292968241.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:17:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005873; x=1797610673; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1bqGOL+HIwT/oIzIJeGZYsJeNzZg3S+0rSjsdRHXqak=;
        b=TZIDKwcstSvdziivNnIdWXaSKbOTn4WoCdcnCgcra52kgfaA3H94nPOqJ9Q6JNmwNM
         HAtiFPQSqv3BLse3SS8y3l9ByLuOhgpfieh0RGAqc5UBsAjOoh3kEdmCk4PKididNH+L
         ELmqv7Q5wVW//aiRU8opVLBFmRh0uygOY4DMs0hV36UQ5WTTORl2jCH0uNbCQwkXWvJG
         SS+SOGtjnu7RrV+pSfQfPj6HR8E4PPZBYVvYw5j1IDiXZlExH4F7+HXaE9u3f1ROokC+
         +P6fx6esQocJHo2T/IcVYBM1TWWnO8dkx+1FsKTH+UqV1jEvgK0fMrNzK95ru4NuMN3R
         fpTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005873; x=1797610673;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1bqGOL+HIwT/oIzIJeGZYsJeNzZg3S+0rSjsdRHXqak=;
        b=f4l+obqjkkm+Oj/rexzFgCJb0VErbSF72omN/JXCTnGKuzwe2Q94Xdnsy7LYCnccyt
         cK1ch6uU/r72WnxvM63vZW1Ozk7Hea4kwTUm/vHX3iCQN2rH/JSO/NuAL2KYA4+WDPmM
         NzpWU3uvGyP16QZB7xYENWCUpGxa60EomokseCKz2sFDoYnb5Q0P7jteo3kDdzqDX6VJ
         Jk0mMQAa50LhOtCrGe3sDodpWzci7u87Gl2hpZcjGPawoOhhyebsOv2dqvDTpyGQ2yPh
         cV8XL/JHiZQZ0cMCRNvlScz6hDDYvSCjyIz2heQUzYrF0SSEfMT+TLK/laYkxgb4Qm8v
         ZOIQ==
X-Gm-Message-State: AB4q+uF93PYoOm8OdjWIpyaYodbDjRVlJv48PxWKKw1O9oSdhQQn0LBz
	rngnvHvO5s625MfI4Z/IOGPHs99zo18PzjYk8qqnNxAu9yXucy/Z9J37JuoZjyED
X-Gm-Gg: AZFdTZdNC6Yqc5RpozDt7TT1l5fEOzZLdCqXcmGaMVBvlPRMWI9x2qQfzqPli1xwuDu
	yngGkcRzhx8ODqcgFwGjUnRhvYtxMk6JxjC1ei/qi3lEfg9iRElyDwqBmXVF6c6390yu2HgPxv3
	QSuRCKVXnHK4sMvkhR5R/0r02Jx2gCu8zJf2/h/IoV8y4ws73cIwPvW/mLXAkJ8sBL+l4YoaOh8
	IMmmW7gUvYWPJpXAgpQOb0GPoeBhAUXqQny6lEQA7gzZCo9TTfWCA7fXORx9lVhoR4+hL8VrMcD
	9eL890FHSis3xyj/iKwxEGCBphVHW9882UFGfmKPGgU7eRu1guy+KS8iyOrXAjfU/+aPQRxqtkM
	7ztoVH9Ug+4YHm83gmcHJK8pheErHH/AJY7kRZGahO1de2TlZrCqKt0lFxcoik9bcH0yMsMef/q
	4MRku2pbDIS4yBEFWRKrCIb/jggw5X2iuTzKOXiI/IBhgLxMaZNOwQegyZhK8TQv60FOE710aTN
	q5nNLK6nd8aMmSN2qVErhnJm2xHAVuu4Se6oH9V1SADBMzRpcZ+g088DrU0ce5fv2+dqi9wwx3N
	6qBxiHeGmJAFnXytZMAOm0kTNpn4aNfU55OHTbkYU4FtQlVfMTE7YN0ffWGVLQKRor4zZLSToim
	Tc+LRhzjgrkn670LBxT+U3XNCujxaar+3RXk51/xtvkcW7XqlAj3OLHSu
X-Received: by 2002:a05:6102:1627:b0:7d8:f6f7:2052 with SMTP id ada2fe7eead31-7db732b7a5cmr2173485137.25.1797005873022;
        Fri, 11 Dec 2026 08:17:53 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db727854casm1367496137.0.2026.12.11.08.17.51
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:17:52 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v4 00/39] test: functional: Add GAP, OPP, HoG and LE Audio tests
Date: Fri, 11 Dec 2026 11:17:04 -0500
Message-ID: <20261211161743.4125097-1-luiz.dentz@gmail.com>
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

This adds functional test cases for GAP procedures over BR/EDR, Object
Push, HoG devices, BAP discovery and disconnection, SMONO (audio
configurations 8(i) and 8(ii)), broadcast audio configurations 13 and
14 with the 48_4_2 preset, streams running alongside discovery and HoG
devices, and reconnection after an adapter power cycle or a bluetoothd
restart, and lists all the test cases in doc/test-functional.rst.

The tests are driven through bluetoothctl, obexctl and rctest, so each
step is a command that can be reproduced manually, using the scripts
added to client/scripts. They are documented first in
doc/functional-*.rst.

The tests uncovered, and this fixes:

 - emulator: devices with only Page Scan enabled reported in inquiry
   results, receivers not losing the PA sync and BIG of a broadcaster
   which reset, PA sync only established once the broadcaster scans,
   and the BIGInfo of a new BIG not reported to synchronized receivers;
 - obexd crashing when the RFCOMM socket cannot take more data during
   an OPP transfer;
 - a broadcast sink reporting a transmit MTU, as the QoS used to
   synchronize to a BIG was set as transmit QoS;
 - a broadcast sink not synchronizing again to a lost broadcast;
 - bluetoothd keeping the controller in the mode it was left in, e.g.
   BR/EDR disabled in dual mode, if started with it powered;
 - profiles accepted as initiator when the remote connected first while
   a connection attempt of our own was pending, so both sides acted as
   BAP client with the same CIG and CIS IDs.

Dependencies, kernel ("[PATCH v7 0/3] Bluetooth: Fix discoverable
timeout and broadcast sink QoS"):

 - "Bluetooth: MGMT: Fix discoverable timeout not disabling Inquiry
   Scan": without it test_gap_discoverable_timeout is reported as
   expected to fail.
 - "Bluetooth: ISO: Fix BIS receive QoS overwritten by the listener's"
   and "Bluetooth: ISO: Report the QoS of a broadcast from its BIGInfo":
   without them test_bap_broadcast_ac13_transport_acquire fails.

Changes since v3:
 - bap: when the BIG is lost, drop the streams that were not selected
   instead of waiting for them, which blocked synchronizing again.
 - test_bap_broadcast_restart: also run it selecting one of two BIS.

Changes since v2:
 - test_gap: wait for both the removal reply and the device deletion,
   in either order, when removing a device.

Changes since v1:
 - Add SMONO, broadcast AC 13/14 48_4_2, unicast with HoG keyboard or
   mouse, A2DP with inquiry and HoG, HoG idle, adapter power cycle,
   bluetoothd restart (HoG, A2DP and HoG, broadcast), unicast with
   BR/EDR inquiry and controller mode tests, and the restart_bluetoothd
   fixture.
 - Strictly check the broadcast QoS reported over D-Bus against the
   48_4_2 preset.
 - Add the emulator, shared/bap, bap, adapter and device fixes above.

Luiz Augusto von Dentz (39):
  doc/functional-gap: Document GAP test cases
  doc/functional-testing: Reference functional-gap
  doc/functional-obex: Document Object Push test cases
  doc/functional-hog: Document mouse and discovery test cases
  doc/functional-bap: Document discovery and disconnection test cases
  emulator: Report only devices with Inquiry Scan enabled
  test: functional: add GAP tests
  gobex: Fix crash when the transport cannot take more data
  test: functional: add Object Push tests
  test: functional: add HoG mouse and discovery tests
  test: functional: add BAP discovery and disconnection tests
  shared/bap: Fix QoS direction when synchronizing to a BIG
  emulator: Synchronize to PA once the receiver scans
  emulator: Report the BIGInfo of a new BIG to synchronized receivers
  adapter: Power off the controller to switch its mode
  device: Fix accepting profiles before connection is known
  bap: Synchronize again to a lost broadcast
  doc/functional-bap: Document SMONO and broadcast AC 13/14 test cases
  test: functional: add SMONO and broadcast AC 13/14 tests
  doc/functional-bap: Document unicast with HID test case
  test: functional: add unicast with HID test
  doc/functional-a2dp: Document A2DP with inquiry and HoG test cases
  test: functional: add A2DP with inquiry and HoG tests
  doc/functional-hog: Document idle test case
  test: functional: add HoG idle test
  doc/functional-bap: Document voice, mouse and power cycle test cases
  test: functional: add voice, mouse and power cycle unicast tests
  emulator: Make receivers lose a broadcast on broadcaster reset
  doc/functional-hog: Document restart test case
  test: functional: add HoG restart test
  doc/functional-a2dp: Document A2DP and HoG restart test case
  test: functional: add A2DP and HoG restart test
  doc/functional-bap: Document broadcast restart test case
  test: functional: add broadcast restart test
  doc/functional-bap: Document unicast with inquiry test case
  test: functional: add unicast with inquiry test
  doc/functional-gap: Document controller mode test case
  test: functional: add controller mode test
  doc/test-functional: List the test cases

 Makefile.am                                |   1 +
 client/scripts/bap-smono-8i.bt             |  41 ++
 client/scripts/bap-smono-8ii-left.bt       |  42 ++
 client/scripts/bap-smono-8ii-right.bt      |  26 +
 client/scripts/bap-smono-initiator.bt      |  43 ++
 client/scripts/broadcast-source-ac13.bt    |  40 ++
 client/scripts/broadcast-source-ac14.bt    |  31 +
 client/scripts/gap-discoverable-timeout.bt |   7 +
 client/scripts/gap-discoverable.bt         |   7 +
 client/scripts/gap-identity.bt             |   7 +
 client/scripts/hog-mouse.bt                |  39 ++
 doc/functional-a2dp.rst                    |  75 +++
 doc/functional-bap.rst                     | 413 ++++++++++++-
 doc/functional-gap.rst                     | 276 +++++++++
 doc/functional-hog.rst                     | 111 ++++
 doc/functional-obex.rst                    |  68 +++
 doc/functional-testing.rst                 |   1 +
 doc/test-functional.rst                    | 226 ++++++++
 emulator/btdev.c                           | 117 +++-
 gobex/gobex.c                              |  16 +-
 monitor/bt.h                               |   1 +
 profiles/audio/bap.c                       |  52 ++
 src/adapter.c                              |  33 ++
 src/device.c                               |  25 +-
 src/shared/bap.c                           |   3 +-
 test/functional/conftest.py                |  91 ++-
 test/functional/test_a2dp.py               | 168 ++++++
 test/functional/test_bap.py                | 642 +++++++++++++++++++--
 test/functional/test_gap.py                | 399 +++++++++++++
 test/functional/test_hog.py                | 136 +++++
 test/functional/test_obex.py               | 128 ++++
 31 files changed, 3188 insertions(+), 77 deletions(-)
 create mode 100644 client/scripts/bap-smono-8i.bt
 create mode 100644 client/scripts/bap-smono-8ii-left.bt
 create mode 100644 client/scripts/bap-smono-8ii-right.bt
 create mode 100644 client/scripts/bap-smono-initiator.bt
 create mode 100644 client/scripts/broadcast-source-ac13.bt
 create mode 100644 client/scripts/broadcast-source-ac14.bt
 create mode 100644 client/scripts/gap-discoverable-timeout.bt
 create mode 100644 client/scripts/gap-discoverable.bt
 create mode 100644 client/scripts/gap-identity.bt
 create mode 100644 client/scripts/hog-mouse.bt
 create mode 100644 doc/functional-gap.rst
 create mode 100644 test/functional/test_gap.py

-- 
2.56.1

