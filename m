Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821007;
	b=huQ9C7TOTOX/Fz6eyDA7rTtBXXYBlDrETFnDRIi5pcG/pRj+IDLORaiOfmxphYuiTyfL
	 9JCjX0pEDudBzfohKkgcTCK2ubQMi6rqDtE25d3ikL1E0JHRPehD4Fz4rLwvzthiFSf3J
	 ZP7cUldAMLhky3c/pym9NeCxl1v/h2YYlEPHwQq8a8g54XCqlW6Rah9xVrNedHgLi5bsa
	 hYFGYt3qAbATPMf8voLf6CsIj46FdYA+5wUpYjBUjB4g33Bbi/bdBj+At/Ka5fl74fsx0
	 UYnDHoHSU/vCsx5M0Z/BItOYSnJCAwyjMAxEmso7d1LQ2LVoCn9eY/5rn1Np34bidRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=L4huiKsS6GXob4/QZVZ0hYrzUljrAO7NGjbPo46A2IM=;
	b=JBKHVUEIODD5WL/OWpRbHZom338tvDmhlF8LwIZQenv+gv9x83q5Au65Hqq4nXpRv5cB
	 UuxK5GAnAbZ1bTtZQQZB7Cdj/hORbtAjT/vHRj9sjjU43sl3qxaczteaq68BIfNu+YW+4
	 dMHCbKTw3Hffv0rS+CF02xYty5jpkKie5YhawrO20dQOlpp7uuMbs1fNvL4LJ1vDdp/yx
	 YDChxsom5w9pB5C/MJT89mBGk2qBKrFWRzcjjpWQKms3qlPrBqsV+LCZb6RQQiSdQf2JA
	 cR/ZW/uQsGVgz1QbhgtAaGIWhzO9noP1qJtaNRfB2XdKgvkPY0NsFYfQJQ1BJ8vaBLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H8WJrLtd;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63AE7606A335
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 12:56:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63AE7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H8WJrLtd
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bbe5374f4fso983415e9.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 04:56:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796821006; x=1797425806; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L4huiKsS6GXob4/QZVZ0hYrzUljrAO7NGjbPo46A2IM=;
        b=H8WJrLtdCnqRngLqTdw/e4iqEZnjPd8ykLltLvbaOfqz6zyaxu9knhauhU2scNB3wi
         tBFgwVB1yC6vac5g6MtizzaqqTSV7zVxrlB3aLC6WkSUA1fPDCB+Ow3l91QFzW5gb/6X
         3d2Ne5k3uerINB3aBWmQso2dZAAOs1QqlYKJhcfsg9QMZJEhr4f8Sr/Lb98Yo9mACmA4
         jKqDS7HOPIomlS5Q1ZP4vJam5x9qx571NeDVJV8DMM89E3ujlqszqLwpm16VCDyuWXIc
         vcgrtvi8NOTeOJ4pmoBYWvdcky6lsgn2+JzAcDLOMtYSCPaljz1/CNsSG38UoEYeQrlZ
         1lpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821006; x=1797425806;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L4huiKsS6GXob4/QZVZ0hYrzUljrAO7NGjbPo46A2IM=;
        b=v6FegFc9UoxNh6hlj6RdxRDibpFGfEQo+x82dWt0kid6Jxxkoswa3D//vGfwJVZrMa
         BbeI11CzQWCZlO+oZcXPcL5myPyo8gzzaEsz/4/SFw8uQwJ4T24SofXExGXbtqnk7SNT
         BoAKCGPKJcshDeEC/jWA+6b31tMTQib6/JqE3IOVgIv58x6Rh9J2GyRkhlB2PKOHzZKm
         09ZUla4Xh3OeVJBbKQ+exg/urOus+ryoWI7P8fwt5wcYB6t6QgjlCk5vut9dqG/ieHF0
         qb4xaY8AXxhEhVIEFBQKCcHrk2QjXGd+FVWpIQmsA3skx5yti1Ehn0/XoFOLvkkXkyL0
         KaGA==
X-Gm-Message-State: APuU4Z/FwfzBoTmetJlSbeZbJj//D9yzGWrMb+Y3htl0fJKiP0+I7VnS
	xmXb97prmZ4XoEQL+FGq2AOKVPzaAyzghLNZPfXZaSkf+V67eD7Ps6xQA8D5e3SzNb5KuA==
X-Gm-Gg: AZFdTZdOgeXq6U4D3mQJqE5qKXwAzsuyZqayTsch8TOavOc0KRh7d/dFUsiq8rtpiEO
	eQxt3X0iqNOFWPJFBfBf9kwF1FeWc0OzcxYOMJBnYqThg+OMXqRJyMcDCLxAUwZ3jn6kaNPMnee
	gQgJ1aufgmXspMpV8MiX3Jmbp4Av4rCCeb3MQFLbYVhxq8Teb02XLpAAE5WSaegaq225avI4OOi
	3/EJnzhKCj6YyXVwhjtDTMxIrK10R0W8BVfU/xZNq2bdUFfqwO1oZhwV/YZGCfAIgzo24hBFGzm
	sH+G6ZdLhhPy7YRWxx6KixXyA4kexp8ZJWPRTaRgImPGtx0GWSt9XttvvDUkNP+4GxnE95zIVvz
	KZS+m2pAEXesf3Iw0yMob5oQr86mV/hMx0JApm8ins+fCQy1SFoZ8D5HmegZf/e0ot70656czwr
	jx3DaLbf96iqNJuEjynbGCjmr42cBOmVsQJjoSP/+iI7aFfFerc5P9Oyo5naI+FWwxKyH50Qo6c
	/jOm70pK0sAHL7wHx05N2jwzX1ia2ylFVNZt6GxGHtNj1G7pYbqhleD5sMModHZ1/bteFnzAMZq
	5UEswbauIi3Uffn0S+sRwSN7wcrKufJjCNiHsYwoC7fftv69VQFtVRrzV4bf0NWs1MQbqMnDfg=
	=
X-Received: by 2002:a05:600c:a012:b0:4bb:a9f6:8bbe with SMTP id 5b1f17b1804b1-4bc11e2c181mr24027755e9.0.1796821005028;
        Wed, 09 Dec 2026 04:56:45 -0800 (PST)
Received: from localhost.localdomain ([2a01:599:c22:9fef:ea71:3360:4de9:2d77])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a0584cfsm6575952f8f.54.2026.12.09.04.56.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:56:44 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v8 00/14] Periodic advertising and PAwR over MGMT
Date: Wed,  9 Dec 2026 13:56:17 +0100
Message-ID: <20261209125631.602766-1-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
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

This is the user space side of the kernel RFC
"[RFC PATCH v7 0/6] Bluetooth: Periodic advertising and PAwR over
MGMT": a MGMT interface for periodic advertising and for the
advertiser side of Periodic Advertising with Responses (PAwR), with
emulator support and tests.

v8 follows v7 of the kernel series, which answers the findings of
Sashiko on its v6. The commands, the events and their parameters are
those of v7; patches 13 and 14 get new cases, patches 1 to 12 are the
same. What is different for user space:

 - Set Powered off with a broadcast (BIG) terminates the BIG before
   its periodic advertising is disabled.
 - On a controller with a single advertising set, Set Connectable no
   longer makes Add Extended Advertising Data fail for a periodic
   instance which waits for its data.
 - A BIG is kept off a periodic instance of MGMT also when the kernel
   chooses its advertising SID, and on instance 0x00 of a controller
   with a single advertising set.
 - Add Advertising and Add Extended Advertising Parameters are Busy
   for an instance whose BIG is queued and not created yet.

Patch 1 documents the three commands and two events in
doc/mgmt-protocol.rst; it is the place to comment on the interface.
Patch 2 adds the definitions, patch 3 the btmon decoding.

Patches 4 and 5 fix how btmgmt reads a byte array, which the new
commands use: the length with empty entries, and negative values.
Patch 6 adds three btmgmt commands: pa-params sends Add Periodic
Advertising Parameters, pa-data sends Add Periodic Advertising Data,
pawr-serve answers the subevent data requests and prints the response
reports.

Plain periodic advertising:

  btmgmt add-ext-adv-params -P 1M 1
  btmgmt pa-params 1 0x50 0x50
  btmgmt pa-data 1 0x05 0xff 0x59 0x00 0x01 0x02
  btmgmt add-ext-adv-data 1

A PAwR train with 5 subevents of 5 response slots:

  btmgmt add-ext-adv-params -P 1M 1
  btmgmt pa-params 1 0xff 0xff 5 0x30 8 0x50 5
  btmgmt pawr-serve 1 5 5 &
  btmgmt add-ext-adv-data 1

Patches 7 to 12 are the emulator:

 - Patch 7 adds the PAwR HCI definitions to bt.h. They are the ones of
   my btmon series "monitor: Decode Periodic Advertising with
   Responses", which is not applied yet; the patch is dropped here
   when that series is in.
 - Patch 8 gives the handlers which patches 10 to 12 extend a check
   of the command length.
 - Patch 9 keeps the advertising set when the duration of its
   advertising ends. The emulator freed it, also with periodic
   advertising enabled on it.
 - Patch 10 makes the emulator refuse to remove an advertising set
   while periodic advertising is enabled on it, as a controller does.
   The kernel needs "Bluetooth: hci_sync: Disable PA before power off
   clears the sets" for this, which is patch 2 of the kernel RFC.
   Without it the broadcast cases of test/functional/test_bap.py
   fail.
 - Patch 11 adds the PAwR advertiser to controllers of version 6.0 and
   later: the parameters [v2], the subevent data requests once per
   periodic advertising interval, and the subevent data command, which
   refuses data that was not asked for. Nothing is transmitted: the
   responder side and the response reports are not emulated yet.
 - Patch 12 makes the emulator refuse LE Set Extended Advertising
   Parameters which would make a set with periodic advertising
   enabled connectable, scannable, legacy or anonymous (Core Vol 4
   Part E 7.8.53). The Set Advertising cases need it.

Patch 13 adds 78 mgmt-tester cases. They need v7 of the kernel series;
on a kernel without it they fail. Patch 14 adds eight iso-tester
cases: Remove Advertising with a BIG, for its instance and for all
instances, a BIG on the instance of a train which MGMT set up, the
same with an advertising SID chosen by the kernel and on instance
0x00 of a controller with one advertising set, a BIG without a BIS
number while instance 1 is periodic, a BIG on an instance which
waits for its data, and Set Powered off with a BIG. The first needs
patch 10 only, the others need the kernel series. The emulator has a
single train, so no case runs a train of MGMT next to a BIG.

Also tested with the kernel RFC in QEMU against the Nordic SoftDevice
Controller on a simulated nRF52 (BabbleSim), with Zephyr's
periodic_sync_rsp sample as the responder. That run covers what the
emulator does not: a synchronised responder and its response reports.

The D-Bus API is not part of this RFC; it follows when the MGMT
interface is agreed. For PAwR I expect bluetoothd to keep the data of
each subevent and to answer the data requests itself, since a D-Bus
round trip per request does not fit the controller's lead time.

v8:
 - mgmt-tester: 78 cases, 77 before. New case: Set Connectable on a
   controller with one advertising set while a periodic instance
   waits for its data.
 - iso-tester: eight cases, five before. New cases: a BIG with an
   advertising SID chosen by the kernel on the instance of a MGMT
   train, a BIG on instance 0x00 of a controller with one advertising
   set whose instance 1 has a MGMT train, and Set Powered off with a
   BIG, which checks that LE Terminate BIG comes before the periodic
   advertising is disabled and the advertising sets are cleared. The
   cases with a refused BIG also check that no command for the
   advertising set of the train is sent.
 - Patches 1 to 12: no change.

v7:
 - doc/mgmt-protocol.rst: Busy while an earlier Add Periodic
   Advertising Parameters has not completed; a periodic instance is
   removed when the controller is reset; a BIG cannot use it; Remove
   Advertising for the instance of a BIG is refused by the
   controller.
 - mgmt-tester: 77 cases, 73 before. New cases: Add Extended
   Advertising Parameters with a timeout right behind Add Periodic
   Advertising Parameters, Add Extended Advertising Data which fails
   in the controller, a reset with a train, and a PAwR train after a
   power off while suspended. The cases which queue commands on a
   second MGMT socket wait for all replies before they go on.
 - iso-tester: three new cases: a BIG on the instance of a MGMT
   train, a BIG without a BIS number while instance 1 is periodic,
   and a BIG on an instance which waits for its data, whose Add
   Extended Advertising Data then fails. Remove Advertising for all
   instances also checks that no advertising is disabled. The
   two Remove Advertising cases keep the ISO socket open until the
   reply: they closed it before, so the BIG was already going when
   the command ran, which the check in the kernel had hidden.
 - Patches 2 to 12: no change.

v6:
 - doc/mgmt-protocol.rst: a timeout is refused for a periodic
   instance; Remove Advertising and the instance of a BIG.
 - mgmt-tester: 73 cases, 77 before. The 8 cases for an instance
   whose advertising has timed out are gone. New cases: the timeout
   is refused, Add Extended Advertising Parameters and Add
   Advertising sent before the reply to Add Periodic Advertising
   Parameters, and a PAwR train set up while suspended. The case
   "Add Ext Adv Params - Queued behind periodic" no longer holds the
   command queue by dropping an HCI command: after the command
   timeout the kernel cancels whichever request is pending, which
   made the case depend on timing. It now sends the second command
   on a second MGMT socket while the first is in the queue.
 - iso-tester: two cases for Remove Advertising with a BIG (new
   patch 14).
 - Patches 2 to 12: no change.

v5:
 - doc/mgmt-protocol.rst: Set Advertising is Busy on a controller
   with one advertising set and a train; Busy for Add Periodic
   Advertising Parameters unless the instance waits for its data; an
   instance which waits for its data is not advertised; no PAwR
   events while suspended.
 - Emulator: refuse legacy parameters for a set with a train (new
   patch 12).
 - mgmt-tester: 77 cases, 61 before. New cases for an instance which
   waits for its data (Set Advertising off, resume, a command for
   another instance, commands queued behind its parameters, a longer
   command which is not 0, advertising paused), for an instance whose
   advertising has timed out (Set Advertising off, Set Connectable
   with and without Set Advertising, a failed restart, Set Powered
   off), for Set Advertising on a controller with one advertising
   set, and for suspend and resume with a PAwR train.
 - Patches 2 to 11: no change.

v4:
 - doc/mgmt-protocol.rst: the changes listed above. Also: Add Extended
   Advertising Data takes no scan response for a periodic instance and
   keeps such an instance when it is refused; Add Periodic Advertising
   Parameters can be sent again before Add Extended Advertising Data,
   may be longer than its parameters, wants 0 for the PAwR values of a
   train without subevents, and fails with Busy for the instance of a
   broadcast (BIG); Busy while Global Advertising uses the advertising
   set of the instance; Not Supported for Add Periodic Advertising
   Data and Set Periodic Advertising Subevent Data; Add Periodic
   Advertising Data refuses an AD structure which does not end within
   the data.
 - mgmt-tester: 61 cases, 33 before. The expected HCI commands follow
   the new order: Add Periodic Advertising Parameters sends the
   extended and the periodic advertising parameters, Add Extended
   Advertising Data enables the set and then the train. New cases for
   each new check, for the second instance with a SID of its own, for
   the timeout (the instance stays, the requests go on, the
   advertising is started again, Remove Advertising ends the train),
   for Set Powered off and Set Low Energy off with a train, for
   Remove Advertising and Set Powered off after a refused command,
   and for periodic advertising data with a broken AD structure.
 - Patches 2 to 11: no change.
 - Rebased.

v3:
 - Emulator: check the length of LE Set Periodic Advertising
   Parameters [v2] (Copilot), and of the commands whose handlers the
   series extends (new patch 8). The handlers were then fed truncated,
   extended and random commands under AddressSanitizer.
 - btmgmt pawr-serve: tell the shell that the command stays running,
   so that the lines of a script after it are run (Copilot). Print a
   response report which has no responses.
 - btmgmt: refuse negative values in a byte array (new patch 5).
 - Emulator: LE Set Periodic Advertising Enable checks its handle. It
   is refused for a set which does not exist, and for a set other than
   the one with the parameters.
 - Emulator: keep the advertising set when the duration of its
   advertising ends (new patch 9). With the check above, a train on a
   set which was freed that way could not be disabled any more.
 - doc/mgmt-protocol.rst: subevent data which was not requested fails
   with Busy.
 - mgmt-tester: new case for an instance with a timeout and a train.
 - mgmt-tester: the "Sent twice" case uses an interval of 2 s, so the
   second answer is out before the next request. The "too many
   subevents" case breaks no other rule than the number.
 - Rebased.

v2:
 - btmgmt pawr-serve: do not write beyond the command buffer, send
   data which does not fit one command in several, check the arguments
   before the running configuration is changed, and replace an earlier
   pawr-serve instead of answering twice. Copilot found these four.
 - btmgmt: refuse numbers out of range, take the data from all
   remaining arguments, size the buffer which prints a response for
   the largest data length. Add patch 4 and the commands to
   doc/bluetoothctl-mgmt.rst.
 - Emulator: a refused LE Set Periodic Advertising Enable leaves the
   train as it is (Copilot). Check the response slot spacing against
   the subevent interval, refuse a command which names a subevent
   twice, and forget the subevents of a set which is removed.
 - Emulator: answer Command Disallowed for subevent data before the
   first request, for a second command for one subevent and for a
   subevent the train does not have, as the Core Specification lists
   it. v1 answered Too Early and Too Late, which are for data that
   misses its subevent in time; the patch with their definitions is
   dropped.
 - mgmt-tester: send the two commands of the "two commands" test
   without waiting for the first reply (Copilot), use a periodic
   advertising interval of 400 ms, which leaves time to answer, and
   add a case for a subevent the train does not have.
 - doc/mgmt-protocol.rst: a command takes the data of up to 15
   subevents.
 - The trace in the commit message of patch 3 is a complete excerpt.
 - Shorter subjects for patches 1, 3, 7 and 8 (now 1, 3, 10 and 11).
 - Rebased.

Roland Schober (14):
  doc/mgmt: Add PA and PAwR commands and events
  lib/mgmt: Add periodic advertising and PAwR definitions
  monitor: Decode PA and PAwR MGMT commands and events
  client/mgmt: Fix length of byte arrays with empty entries
  client/mgmt: Refuse negative values in byte arrays
  client/mgmt: Add pa-params, pa-data and pawr-serve commands
  monitor: Add PAwR HCI definitions
  emulator/btdev: Check the length of PA commands
  emulator/btdev: Keep the advertising set after a timeout
  emulator/btdev: Keep advertising sets with PA enabled
  emulator/btdev: Add PAwR advertiser
  emulator/btdev: Keep the set of a train non-legacy
  mgmt-tester: Add periodic advertising and PAwR tests
  iso-tester: Add BIG tests with MGMT advertising

 client/mgmt.c             |  384 ++++-
 doc/bluetoothctl-mgmt.rst |   51 +
 doc/mgmt-protocol.rst     |  283 ++++
 emulator/btdev.c          |  348 ++++-
 lib/bluetooth/mgmt.h      |   74 +
 monitor/bt.h              |  174 +++
 monitor/packet.c          |  204 +++
 tools/iso-tester.c        |  522 ++++++-
 tools/mgmt-tester.c       | 2832 +++++++++++++++++++++++++++++++++++++
 9 files changed, 4861 insertions(+), 11 deletions(-)

-- 
2.47.3

