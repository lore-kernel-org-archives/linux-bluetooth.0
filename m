Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269587;
	b=RZr6QUdccruR/lksPKvzD6GB787o7YCXwWmn0fh+UCUy3js+ZV5wS31yrIF73YRl67J1
	 Azm45zADOuMp9qlRwxy4j9/QIIDGaI06wC17w2Pm9uRKMMTXHNRFZfZtnLFN9F582Q4Vq
	 ACZGdo7N/HusRjB6vlVoqRLEO5av2mszED00LULv8abMcvD6EMfwqQZGhEWkmacUq9vVT
	 pJ4RmQ2a/JU1WSVIbwWNghBalhSjGQw6EILbldKhHkeoiqktMs0Hza5OXnd8kg3I76UtV
	 sSOxsmtk6Pku4QMPfvA/0uAHcMPXY7fngpfk4SDd2id0DDU8inZBr6qOpcuIZO3lkEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=zEAUayNYdps1OrEikTa4htIXjPnWPBDfqf6BtrFxvRY=;
	b=V5lkCgP0o81UtEjstC1iYOkakQr20T6E6cu7tRVrag03mN7efn3bn9/Mp4hKpPjOy3rU
	 Q4UyOEvC+6B/pZfoxtesQfyJfzW+yh/NZLU7d5eg3a6TTHbTX54LI9LY4jSrKenbODK/z
	 NrYA6vQrmFUnEXwsowgK2fbZi82CGlW6Kzm4ph5hkcYKmgizclE3Ewfay+zoC9ZFaYvD5
	 50Ix9rRPFauMZ1Vk9vqck3k1lTCbts91762szNLwYWAW/D5+PnIAFER5/jVruDmVqSdcD
	 AjRuTz7qt/YMTUeSj2OL1oTBaUhcTKh9DmvIMTg0qJnYacPOLmzeZJL4TusWWIiZEDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u9R+c6DY;
	arc=none smtp.remote-ip=209.85.222.47
Received: from mail-ua1-f47.google.com (mail-ua1-f47.google.com [209.85.222.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 737DD606A69A
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 737DD606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u9R+c6DY
Received: by mail-ua1-f47.google.com with SMTP id a1e0cc1a2514c-97ca72f2cd9so1785625241.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:33:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269585; x=1797874385; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zEAUayNYdps1OrEikTa4htIXjPnWPBDfqf6BtrFxvRY=;
        b=u9R+c6DYomtGSzjUqHRPpN8vOxojmrYxVOiGi4YwMGpdpcBO5rS9ytspWJixNFMq2l
         yKf6R80WD2j0aydNlOszndoCIIDzF2HcFus7EQ+JC+3FRaR2ub3KKvpLSrpsBrvzr5aK
         ToMd0+5axgqF6feFTwllCBz0JonXFDNS5wsRDNw3Pl93/gdyXi906qWPZKjsk/EKTv37
         HOQQTshHlqMqbgBLq7KQqgsYNxVf6klFYZDejRoXCmA2E7j9ImAfC9Fu4XTvhgxqxwlr
         Z6RmSiBgjxx0qlg/PgjlSBhldbKaxR/ruU9AMdJCS1eqMi5dr3FlZg3+bz9tQOz0pcYP
         NqjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269585; x=1797874385;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zEAUayNYdps1OrEikTa4htIXjPnWPBDfqf6BtrFxvRY=;
        b=f1PFEgNj8SKneeIshjqRx1qnQHlX4YG5dZKFH0BWeHfjRRYKUvvV439CLgM6OBUm4p
         kEdNBbAe5vVCWuKtOdgBWr4RKn86kRWadi7CQDBGl0I14y3eeXTrsZ6uByIdBDtuvkFq
         uL/QxQ222XfJaR6FGsC+yMBE3ommZOmI5Zf1oWoCQ2S1tpMGwuALaTz1whEm7v1s8jam
         hSSanCRdvC5o4MfyGFFuS9FhfDdiGVCwntlir8t8LtDXM3s3Hb35zbBRaGerw9T/346Y
         vjdZBV0DgRgdBca+nkga8YIHF3v6KvkNRRTV1q2af4An8P5uOQhzs7Xh5BVKeai0uQhJ
         aDGA==
X-Gm-Message-State: AB4q+uHCan2fchMaDy3M8iZg+/ouLsKxdbRdrD+BK93LWb/H5m7YHNdA
	8l3eIfXpE4g1//flM98Jj6ZEk359dHnpEcXTFHJHWX5dfJOwS7UXDn8U/3/ir4Iz
X-Gm-Gg: AZFdTZfadn3SG4dskmm0z40QzPrOuPKHw9y2wHznvHUc4CUhVB9qiE8eR2pxkOWeOnc
	Yr7C4Ks7/90n5YVULB/lxUF0PgS3GFd1ZVSmLGNL/8EF3AoNWW1zmG/gV7O22oqw21gmUv3kMnt
	dQPA87ePCZcTfbuG1N9XctbTQkjSuxv3t7AsKIRStKcg3xfrdsxiJwGZ213Hm6FSArcfvO3E0nr
	o+2sch3JKIHI863wLe4C35e4gkG65Br3C0ObD1IejCFt3NyGxE4OqljcLx2GD3h8uWhdEfMss4V
	HL3uu8YsIR3dV9qxQ103mPNSWZTTD28R3B6osP8OzsQ9lasaaaRKG93h7Hr5ZSbciLMcydbdC76
	YnkQ0yyd4WZTwn1qybhHxBFEU5ZAIeDeVN5C/6N4IIoMhU9l0TI93Gz+Bp/M4UZPKUMP/Cx/uBi
	x/UhCaklFNeBs6fjyCQrFUFWOwj1Qx6UItsM1WMLZDSuSu1bY+U4GjBm5R7MWxrPhVFc9GUaZpq
	js35eLgaKu8XUdSut7LTkgykAIVwK9u0/YJ+8Qp5yhYD+EDVdaRqwy9OxkqH+Lbvatagp0g8cyL
	kH4Tb5t1zzBEOKa0vKKUE0O76MgLkHgimmwAbQkGr3AglxPGunXTM808IvK0QeHFnzneR/Meg9K
	yZz4WVwynFvbbdZUF1xSGfI1I2Uq8qHdZErSWM5lDzfHqs3JJKYrNPFg=
X-Received: by 2002:a05:6102:6b09:b0:7db:20dd:9331 with SMTP id ada2fe7eead31-7db88b23b65mr4729050137.1.1797269585184;
        Mon, 14 Dec 2026 09:33:05 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479d7b00sm2152637241.9.2026.12.14.09.33.03
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:33:04 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v5 00/39] test: functional: Add GAP, OPP, HoG and LE Audio tests
Date: Mon, 14 Dec 2026 12:32:15 -0500
Message-ID: <20261214173255.1070867-1-luiz.dentz@gmail.com>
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

Dependencies, BlueZ ("[PATCH BlueZ v1 0/3] Broadcast Sink QoS fixes
and tests"): without it
test_bap_broadcast_ac13_transport_acquire fails, as it checks the sink
reports no QoS.Latency or QoS.Retransmissions.

Dependencies, kernel ("[PATCH v12 0/3] Bluetooth: Fix discoverable
timeout and broadcast sink QoS"):

 - "Bluetooth: MGMT: Fix discoverable timeout not disabling Inquiry
   Scan": without it test_gap_discoverable_timeout is reported as
   expected to fail.
 - "Bluetooth: ISO: Fix BIS receive QoS overwritten by the listener's"
   and "Bluetooth: ISO: Report the QoS of a broadcast from its BIGInfo":
   without them test_bap_broadcast_ac13_transport_acquire fails.

Changes since v4:
 - emulator: report the loss of a BIG to every receiver synchronized to
   its BIS, not only the first one.
 - test_bap_broadcast_restart_two_sinks: new, two sinks synchronized to
   the same BIS when the source restarts.
 - test_gap_controller_mode: wait for the end of the settings line.
 - test_bap_broadcast_ac13_transport_acquire: check the sink reports no
   QoS.Latency or QoS.Retransmissions.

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
 doc/functional-bap.rst                     | 427 ++++++++++++-
 doc/functional-gap.rst                     | 276 +++++++++
 doc/functional-hog.rst                     | 111 ++++
 doc/functional-obex.rst                    |  68 +++
 doc/functional-testing.rst                 |   1 +
 doc/test-functional.rst                    | 227 +++++++
 emulator/btdev.c                           | 167 ++++--
 gobex/gobex.c                              |  16 +-
 monitor/bt.h                               |   1 +
 profiles/audio/bap.c                       |  52 ++
 src/adapter.c                              |  33 +
 src/device.c                               |  25 +-
 src/shared/bap.c                           |   3 +-
 test/functional/conftest.py                |  91 ++-
 test/functional/test_a2dp.py               | 168 ++++++
 test/functional/test_bap.py                | 666 +++++++++++++++++++--
 test/functional/test_gap.py                | 399 ++++++++++++
 test/functional/test_hog.py                | 136 +++++
 test/functional/test_obex.py               | 128 ++++
 31 files changed, 3257 insertions(+), 97 deletions(-)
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

