Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921415;
	b=lVZoG9ee4WuJfq3vJwYl2Nq0re9oADj59rcxrJmUQgamcn/5Uw+nm15Hy+o5ME0UVPv2
	 m+3kSwVM1GlFWbRMa52X101mG/hg/ZJRpMRDxko6gQOEz1IHS3polRHb93x4gM/fgswsv
	 fNg+vRy8px+1X7B/ic4ofrpaMM9SPdDvL1H04Q9MSKjh3TpjroF095v0LR6RFVzPfofyB
	 m8oLUflvRHVtspiQgT25M5MiQUivn/LsqRT4HTGsKhbtPQ3gi1ADlT07pQXQ1c9Jb9j6R
	 WBgSvo+EmmZtvhsx21JO7LzTxEIptZ1v9MFVY5ijgR30TEhgSIJrbxkdVwQsc5KFKEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=g4gTaB1O0jitlpJR7rnbXJx2buUw9jOqvkzecQL1sYs=;
	b=Bwl/HU5MppkzVZ1p2oO+J20zMCDV6j2GnldxKHKt5foPfGHByyYWUvam7dwoUOwuTbin
	 EIWMW1xu3PNsPfFUnU+KkmVrBsc+fC2krufTwKv05GvqZBLqstBzs79SzYgof5KkYVgqt
	 Rd8ypP74vGOiJKBlZKGrydoSHfXCtBAe4lvSYTCjQdwf2b3Esn+KHxzdrfjySIDU20ltj
	 Hcb9niqdTLYb/Ah4fvI21ijFQqTlf1VZE+UVlTUSn1/Dr9ehugsMyaK9yKTH7TBhhYon0
	 RmtEOM25gc6TrYyFDTQh4PEhI+OWpAGRz95NnebqH4qmscl9TNTqhqSvmYq6j6fVrjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0x8zyuOn;
	arc=none smtp.remote-ip=209.85.222.42
Received: from mail-ua1-f42.google.com (mail-ua1-f42.google.com [209.85.222.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B12C7606A327
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:50:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B12C7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0x8zyuOn
Received: by mail-ua1-f42.google.com with SMTP id a1e0cc1a2514c-99e0b348a05so668213241.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:50:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921414; x=1797526214; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=g4gTaB1O0jitlpJR7rnbXJx2buUw9jOqvkzecQL1sYs=;
        b=0x8zyuOnIxUug9A7E02HRe4Lf4F2PTkFnXiL9lhaCiGcHah41FJMaJC5ZtkT36GFch
         Kh6XKZhWypf8UTstrYyQHEVxRgooHhNJf4JzhJCk+RolbQWM0GqvVlP7cqo9FRCgByYT
         cicPs9hqUKU5JMunJjBqIreZPYKc7W+SY6ocT9zKMJM2KEtXTzBPQ6Z3Bt2sM18BWMl0
         O9Q4Oi+RGOS1oMRXNGT/64kqDs4svOkabuS+2wplqYaG2iDoj4nY5WopAQctmI9hwwf3
         A2L9AIZoH7WuE0YEW1bYmt2OailixZyTeKLo2tN50rwzgKoGiNqKyDl5IxH7zqmxwO0l
         5ECQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921414; x=1797526214;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=g4gTaB1O0jitlpJR7rnbXJx2buUw9jOqvkzecQL1sYs=;
        b=nYUb3F16JqIyOQbmu02whzPnVdwW48Dac1BOdbzq17LErguly1jyIi9JKO8UI8E8k3
         tDr+YYYKZKWXbF2Ooh00QBqBXMg4s6/PTTLQWo1vJAwdcJewy608hJNYa7XCgB8vuBf/
         1Wo6Qc85A3lu/R4MXXZnLJeLNgdwDy1lfbhO0mPcogkwitrjMrpho+VQ8LF2yYO1NXIj
         HEC8A5Yqra3XsDeTF9R+rF9yKdFJaPhsoAysQWasJytWZIEsUvJxroze626NjmWxTdwL
         MT4ZE6F6P6//vnlyX1rrY1tyUSSfJtpCwsF0HTDk9ICxFsLefn2NTmwQ5JwIrMbXzSPP
         aCpQ==
X-Gm-Message-State: AB4q+uEEwiZvq6BfR2cASCDEv+VAJRaKE8UcFsz/OnYJwIVtaQCZRAlw
	vuLZ6f4oPy61wvVgoOHsg9RbPv8XZTSznpT+wcuqBkTHs0K/uktxr5dh34HHwHL6
X-Gm-Gg: AZFdTZd4XuKQxnNVUSxIqBIUeKkLT/go50iTnhKJQLirhUjLMOKqdQaJ/7j5h5Z8STm
	YHT6MFYbgd+ezntV2ETdIskWsS9IerOZmSoPkBqxWMDdjN++2SJWX2e+kth0LvVQhEGgBACMVeR
	voXFn4OnD5o5NJrWnsDbiIUj8rtJnkxKqxC3x8rkSwotKeqQCWnqWhnzj0cieODYNuGr5ESQXfe
	okUXpkjCf2k8GVu4ICnUVrGPpdVgx0RvNze7OMasFtxBwnN9kjgC02ThQP8hc1TRQ8aV+Uvtaps
	AB3oV1HTH24N7PlYeyx5ce0SB/9T8ljmXlmncFhCBNpT2oYe/nL8FAPXyBkpBNaFQzrhwnmAfYJ
	owgPtfMIJj8a3OfN8jeFz63Yl+PorY/oRqe+hD3vgw3r3HbyDVi/dBEc7K1sTXUFkFdJ6ITqk2L
	zoWXNN9EO0At3wovNl2Dk/q2B9p2ZZqRUouMWpWQwbm7tYSazLN7rcQEpAGtze8Lh9aKVvQScTO
	1XZtx4IdfWaidLMSwQ+oqju/L3Cr/Pfjn69a2TVblYW0kqmy1jO8VIL/3Yz/rGFPROb/2w1B6Ea
	UDU2ZMoDbJTwoiBrD22YZPzjtaqtTnYLW+ULDJ0zqJPuOtSCdgQyk5r4AdQQ/3bLfWnBRhmoYJr
	S/kB/VP3CLNfkF16Ivsy5HjmXFNB94EB4qqAFCox1zNGj13n8Y42e6g+y1efnFYA346lxd/TSnI
	kI
X-Received: by 2002:a05:6102:149a:b0:7d2:d194:3dd7 with SMTP id ada2fe7eead31-7db49013c3emr3909897137.36.1796921413183;
        Thu, 10 Dec 2026 08:50:13 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2cba58sm21141241.7.2026.12.10.08.50.11
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:50:12 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 00/39] test: functional: Add GAP, OPP, HoG and LE Audio tests
Date: Thu, 10 Dec 2026 11:49:24 -0500
Message-ID: <20261210165003.3579200-1-luiz.dentz@gmail.com>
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

Dependencies, kernel ("[PATCH v3 0/3] Bluetooth: Fix discoverable
timeout and broadcast sink QoS"):

 - "Bluetooth: MGMT: Fix discoverable timeout not disabling Inquiry
   Scan": without it test_gap_discoverable_timeout is reported as
   expected to fail.
 - "Bluetooth: ISO: Fix BIS receive QoS overwritten by the listener's"
   and "Bluetooth: ISO: Report the QoS of a broadcast from its BIGInfo":
   without them test_bap_broadcast_ac13_transport_acquire fails.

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
 doc/functional-bap.rst                     | 409 ++++++++++++-
 doc/functional-gap.rst                     | 276 +++++++++
 doc/functional-hog.rst                     | 111 ++++
 doc/functional-obex.rst                    |  68 +++
 doc/functional-testing.rst                 |   1 +
 doc/test-functional.rst                    | 226 ++++++++
 emulator/btdev.c                           | 117 +++-
 gobex/gobex.c                              |  16 +-
 monitor/bt.h                               |   1 +
 profiles/audio/bap.c                       |  38 ++
 src/adapter.c                              |  33 ++
 src/device.c                               |  25 +-
 src/shared/bap.c                           |   3 +-
 test/functional/conftest.py                |  91 ++-
 test/functional/test_a2dp.py               | 168 ++++++
 test/functional/test_bap.py                | 633 +++++++++++++++++++--
 test/functional/test_gap.py                | 395 +++++++++++++
 test/functional/test_hog.py                | 136 +++++
 test/functional/test_obex.py               | 128 +++++
 31 files changed, 3157 insertions(+), 77 deletions(-)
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

