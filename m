Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937119;
	b=pSd275e9aldiMagKonKOUXWnNriHoYl/j+oCGy3rWGUEINSeY9jgwZ3XnvkE2sFc+wO+
	 OIdET5dfj9hxPGKtcRrHZak5VftSitmN+AWTXWfdZcR6ctcCPSYq8zjGWJOxXM/bQAut2
	 l8RFCpztPpVgKByEFb+X1XjgnG0FIWObr4NIizKqkpdD2R9c7yrfhxUdXkDGIsTUIPG+R
	 DbuzFXZ6DlWJMaoeTHaAqxmneNel68g+GjAvueSRIvszEtAja7Z3wr9DItwGACmWJecPT
	 lDDjT64uenh/fNaNSx/hob/mxbWy7PeRpzLG+sdkd+ajyydm/g13jiTYFYQyEfEyibg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=kW4Nh9WurQDpBzKxgWDjJwHAysMOK0obqVLcduA69ZA=;
	b=nC/nV5Sy2bymFS0GjQmtFiVYkEiQDfxsowOhV59z+mpmYt7ljUHe/Ae5tN5NNL03arbv
	 nHfNxqrIR4Nqb6UZJw6DdUQmiOgJshTmHgSAzzF6mHlBVkh3inw/TdwT43wGRflT8R1ey
	 Wgrt8TgmwnN4r+jQYrsC0MC0G+0hIujzQKeyH3yQOgP8HV/Bmzzd8rxqLz18MXzYU3tKK
	 RjCj7v3EEKvDDpTUFSkd+IGxF27t+S2MzuKnm3CHnL3JWY5nMfSFCY9aFvYYRBplKzGe8
	 +vl877T33hVAvL63PwMpyfv0xFX3wJylDv+eD2XDYVGcuyp/rSJWqkl0BmN3QHmTdlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JRR5DZlY;
	arc=none smtp.remote-ip=209.85.221.174
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDA46606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:11:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDA46606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JRR5DZlY
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5f038c6f3beso82945e0c.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:11:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937118; x=1797541918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kW4Nh9WurQDpBzKxgWDjJwHAysMOK0obqVLcduA69ZA=;
        b=JRR5DZlYQ6FjhldFer7RrkGfncB9h9HrRTd7vxJHurreajxP8Fh7+1nFKo/aejVDyB
         FkwYPOtOhg5u3tRnCZ5X99JIXvIu2hnSjBthY75dbv6Q3AaUZgxb3gSypse2k8bLJNNx
         H/m7WfnnFj0qtatyhABbG5O+oZ7A6s2w3K4/gJ9Abb1fFutHI9FxKTJ05XyLFde2rWn2
         8xA0/w6zvTli1o+oxATGk/3UnCqIbfW0JaC+OYqo9WJTfBCM2CZGhsTdZK+8Go35k2IL
         YQG1+FC3PiDurNVcZdsp7RKAZFWy4K5B8/xyuT9uf4dyosfrmjxlSVnQE2JVjrqGYJDF
         7l2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937118; x=1797541918;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kW4Nh9WurQDpBzKxgWDjJwHAysMOK0obqVLcduA69ZA=;
        b=gDMr9GfRJlQ3qIuJ5J6sPF9z0mxvPH6d1faV/zc95NByfZlmzzkkh5zxGmqpOzH5Pb
         epUcevc4wiWbZkgTws6nByVslTZ3EumRmhwqY/ba9dC294CYJ8WD8Gl9fT4AFYfO+JCG
         6gNBfPVr0fD9zoPzRilkB8Z1OIFCobAA6g8bYhNSGY6RTQitlkIa0/sAiMnZ65HphxqS
         RhPYkmPxBfwZJZCkr0xa0Kg1oKOH8Qr5ZXcryzo93Wd4WywLCYM3mlZ034Jq7UZkHlIt
         3yyfn+oqJmcadWadSDLU9+f/BAp6h2JSSqKNJwFnXLs2a0LJP3LTCSn+ZsFW19ffsQhW
         lN9w==
X-Gm-Message-State: AB4q+uEX1KgTMcZcuwV51si6Dwj65R7rZ74q/4AjiChffJ2wQmhicyfB
	dgK3I5dL4t9Ey+qqujWIKJb7UjCUoQ71jRkdqEvPIo+6fvh2Q1kjRMBTF/ZEkjmh
X-Gm-Gg: AZFdTZdi3qnwYXO5HqxFxKKAJwfly+nKNfIaVNzvWJPplo9LA4Hnv2/pGAJ09IU0e5Z
	Ym8dvysrsuzubNHDLdro3OQ3Nm7kXt20zfs57RrG18LDtEL0ehgIK3R3xHVzrUYzPM32sePs/Lz
	uja0IGod6/4Cmfspou+7zvIR6qySEprURiNclLOMNzqh/R+5dtS1tJXyzn3ld2JBK6xhx//rDtf
	j8utap+InEevqH7MqG4DyTfl090dorbTmIeRrOzWXbaR+BGVcJNmHB7Uq75jn7HgMALWJ92uy0y
	essmnRQ2kJEnpxhDpJaE/TyjuxL+dvXMZ1fKc20r3PZhSB2WIn4mIbD6LU+XdCBQma6mApNO+gQ
	M1UQZkei3X02YTFZGhEJNSYXHuKq4jhki7wi7b5TEsVFRZnsqi3G6yltrD40MSsmSD3TjDatj6p
	zy00pioix18M8BhoBYT3DNsPt13f2/ULhLppL/GXBJxZ7F0SQczW6gA8x60OlQvhL1YmViGS7Kn
	4gvaYXTNJSliz8bha3Xwsv5auStRYYy7KoiYUmUD0/iAy1EztZDnNoEi1ynPkVzSGOE8rRqU2XT
	A1Ktn8EAeBget8s/RbFh3S93CPUxjCPkqTU1GuOGAeRcn0YTuKWACkFGrZqmIg9UNj6YjdXKVfz
	uj38MB1+xWWfWMJPNxgbou/VoADj0FE8z+JtzVLMtOxYMxVMC1rs5fP4=
X-Received: by 2002:a05:6123:143:b0:5f0:452a:7a14 with SMTP id 71dfb90a1353d-5f0675e9eeamr624453e0c.9.1796937117562;
        Thu, 10 Dec 2026 13:11:57 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f068d5e27csm22509e0c.14.2026.12.10.13.11.56
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:11:57 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 00/39] test: functional: Add GAP, OPP, HoG and LE Audio tests
Date: Thu, 10 Dec 2026 16:11:08 -0500
Message-ID: <20261210211148.3821870-1-luiz.dentz@gmail.com>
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

Dependencies, kernel ("[PATCH v6 0/3] Bluetooth: Fix discoverable
timeout and broadcast sink QoS"):

 - "Bluetooth: MGMT: Fix discoverable timeout not disabling Inquiry
   Scan": without it test_gap_discoverable_timeout is reported as
   expected to fail.
 - "Bluetooth: ISO: Fix BIS receive QoS overwritten by the listener's"
   and "Bluetooth: ISO: Report the QoS of a broadcast from its BIGInfo":
   without them test_bap_broadcast_ac13_transport_acquire fails.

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
 test/functional/test_gap.py                | 399 +++++++++++++
 test/functional/test_hog.py                | 136 +++++
 test/functional/test_obex.py               | 128 +++++
 31 files changed, 3161 insertions(+), 77 deletions(-)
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

