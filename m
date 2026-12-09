Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796845168;
	b=Zb8GFuRyOAjRGnfHcctqAys/zi6NMq6jEgFVm059GM12+QS/bo/8DY9Red7n64d2MYUB
	 5/ZUwL6RJxth4+2mfmSXQE6OdvtWsWtYekgwsKwYpNG81Tqo4h1ZSyjpipDMXHOYOoVJr
	 MrEzaNzLNoAwJp/cqJ+uWn+J4kn0Z4mOEmkfTh9aXxQu/3sMNh9jfsLnYC8p3RInNY6sJ
	 i8ywR2EVgud5QdOp6ds7/otBXTYF3OBy1xeEIrfoI31rGJQyCsGop8ECscMaCccJM2fa5
	 bEXFTbyBQR6fE4uQvxIQU+gFWTRzDY9rapim+ONjRG89rg40nqdcY9cGenECSHZH5rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796845168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2caKCRVU7M40GuWOYJnP7zrsM6AQg5pnVnBzgeU0zg0=;
	b=tQJkqKY6UbUoVTAdHnPJkwpcFunH+G314BQoJPc5cnMicA95QhDeo1WH/nOYPLB14DVe
	 TcWSHoXUwtwfpO/7Vmr1Na/lhoM5VT1YwFk9LSSwsFIwBnhP5RYPks95GZPL/MLnJn6yb
	 gH3RuD9YOaoA8qwzNR8mivkvZDbPQDpS5a87tnEvMCTD7HThwoGiBD6A0PVzDWaGTgWaY
	 KlUDP0LbRNMsq6y0abuIoi/wHoWaDRUc1e52fJpljzrOV7sIKIZTY2JCgFV274gRgqz65
	 tI5wT11fLvlJJAFecBcm+5OjAEb+4OMBeL5MOpSAC4BMwQqLYWZsl3dXxYuDoE2H8yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ixfHNkoz;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9CEF606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 19:39:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9CEF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ixfHNkoz
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4af52002471so1274865e9.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 11:39:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796845166; x=1797449966; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2caKCRVU7M40GuWOYJnP7zrsM6AQg5pnVnBzgeU0zg0=;
        b=ixfHNkozrE534LEF6yi1EWPO2tvQbPN30+jKnz6omrupE9lAMlAoW+tWEFvlspMiva
         yXwgck3nlTuvvu8/js0f9/8e0XG+Lv5yd/zHHU94sgJJF5RFdKXV0d20F89tBiCLd2iZ
         ZiPrTbX06uaL0SXZby7Pyv9/lQ6HhIDYo+0EJLqHRdPvNPszPoIsqn2X2W0ckwXpubZ5
         EA2EbsoXBM21W+6EpU/HGuoHWtDiW6s22WrCkxrg104umHlPRMm/f+s/2QfbqxGh/awf
         BDBhvorSFebk7ZwSqMTVpcDmD4/C8vD1jJEVavXOvZJ1deSD+tWn7vg3P931RF/ECTmn
         aVzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796845166; x=1797449966;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2caKCRVU7M40GuWOYJnP7zrsM6AQg5pnVnBzgeU0zg0=;
        b=CQf9Xvt4fqPE2Ov0uY/KU5urTs6BjVOdcfOcJzP0izs36nvcLH5yFUBfaqmjjk4bCh
         GjFejotQfW0bAPWEmbX6q+iQgEW3zzG292bEjqozKnN0ilZqTX2+TuvBHvHhrQkSm4XS
         98LeK2LCNLj0CUPvFlnnKKV3a2YOt/fgK9FkpkhwXQcz6xryO+ZdfhtZuqE8I/oRftjx
         oBcYzyhrEf6850X3Oh2UaL9rdoUGx2zUIkE6M/J3G+bIFOQjFtZYJn48eNc/JicXWBkk
         2UM0O/tYfjQQnTvjQo/lTpqfTVFKA777s9P8+AbN/yKXLuW3pS3BF1cZJBzqrXYmGaFI
         uUqw==
X-Gm-Message-State: APuU4Z+trhZTOOSfpmrWmgcu+Hm3jjE5EeB2/2O3xIfG9G0Ighsb5G0W
	4jR55e3h87N2G1ouDrVfgH8CH8uf0zTZrhQWnCsmbum39NOg8+4fkVO64+k0EDGkCqU=
X-Gm-Gg: AZFdTZdzf3XEOx+jm7gT3vZg7AFzcWLiS5n8ZveDaVYVdxf7R9dAKzKkAu2MOp/fIVh
	86ARwcZ8Nc0dPnOmTpvKRoQRUyIWSxUKk+KwbpgvBJIJKztYqH1vKQ93AydropeOq5lsx0dg1lO
	KWUjxeYD+LYBLI8Z57tKbgRE+y9Kt0jNjx+octAx4R5kZwFHr/oBQZIS1h/xawODPBjZLJreHWg
	JnfaSeB9gX3uV3XAItjljAmsRVcLuBd/aXTdj9jWIEegTd94U3DGVOTkXjXHQvg/ycRwseMpSpc
	VX0QXiVaQMUYzoKN23/RZri7hlrNz2MJIOcvYjqq7ztNSK+ZpTs36YihDpWCb/P4FV3FsGup9sB
	7RMjKlBufE9WFbrlnlL+rAOB0usct3xe4+MKpSSW0r9fuUg5rGRDjuL0aMEafCnNjl1olSUux+s
	MdxdMVFuIoO5HNBby3TwQBxj0TX8LRNlmTxmspRIoG+IPstHFqqiUAUtP5VXv/9J/eD9Pk7wXmJ
	NRMfKZbFbqJVjWBgy4h2ZUqzL5OWrlBnunIJEL91hxX6RB6DWeybdAXeVBVmtASXfJhFYrJEgYU
	EafrqWfBfPGl14Mm+s1m3j0ZF4X7Qe4Bq7hfvJGGZi7Akh9ONzfCYa1hTXuW21ysHSg/YSgRUA=
	=
X-Received: by 2002:a05:600c:6a9a:b0:4bb:7ad9:301f with SMTP id 5b1f17b1804b1-4bc0ef1e240mr48612615e9.2.1796845165929;
        Wed, 09 Dec 2026 11:39:25 -0800 (PST)
Received: from localhost.localdomain (mail.stadtwerke-dachau.de. [37.156.81.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc19ff53e7sm9740255e9.14.2026.12.09.11.39.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:39:25 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v9 0/5] Bluetooth: Periodic advertising and PAwR over MGMT
Date: Wed,  9 Dec 2026 20:39:03 +0100
Message-ID: <20261209193908.90002-1-rolandschober1968@gmail.com>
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

Hi Luiz,

v9 of the RFC for periodic advertising and the advertiser side of
Periodic Advertising with Responses (PAwR) over MGMT.

This version is smaller than v8, on purpose. Sashiko had 12 findings
on v8 (2 High, 9 Medium, 1 Low), after 16, 8, 10, 13, 14 and 23 on
the versions before. Nearly all of them since v5 are about two things
the series does not need: a BIG next to a periodic instance of MGMT,
and the order in which power off ends a BIG. Each round closed the
cases which were found and opened new ones, because the series
changed code of the BIG to make room for the two side by side. v9
takes that out:

 - The power off patch (v8 2/6) is not part of the series any more. I
   will send it on its own, with the three findings on it answered
   there. The series does not depend on it.
 - A BIG and a periodic instance of MGMT do not exist on one
   controller at the same time. Add Periodic Advertising Parameters is
   Busy while the controller has a BIS of a BIG, in any state; an ISO
   broadcast socket gets -EBUSY from hci_bind_bis() while an instance
   is periodic over MGMT or waits for its command. Both are checked
   under hdev->lock when the request comes in. Nothing in how a BIG
   picks, takes over and removes its advertising set is changed any
   more: hci_start_per_adv_sync(), terminate_big_sync(), qos_set_bis()
   and the power off are those of master.
 - On a controller with a single advertising set, where instance 1
   shares the set with handle 0x00 with Set Advertising, the one
   which comes first keeps the set and the other is Busy, also
   checked when the request comes in. Instance 0x00 is not set up,
   given data or enabled on that set while it is that of a periodic
   instance; that is checked in the four functions which do it, and
   not in each of their callers as in v8.

The limit on a BIG can be lifted later without a change to the
interface, in a series of its own which then only deals with the BIG.

Against master the series is 1436 lines in 8 files; v8 was 1713.

What user space can notice, compared with v8:

 - A broadcast source cannot be created while an instance is periodic
   over MGMT (EBUSY), and the command is Busy while the controller
   has a broadcast source, whatever advertising set it uses.
 - On a controller with a single advertising set, Add Periodic
   Advertising Parameters is Busy while Set Advertising is on or is
   being switched.
 - Power off sends Advertising Removed for every periodic instance
   again, as v7 did.

Sashiko on v8:

Patch 2, three findings (the loops stop at a status of the
controller, which comes back as a negative error; a BIG whose
terminate_big_sync() is queued; an LE Create BIG which has not
completed): the patch is not in this series. The first one is right
and was new in v8; I will answer the three where the patch is sent.
What v9 keeps of it, hci_disable_per_adv_instances_sync() for the
trains of MGMT, goes on after a status of the controller and stops
only at -ENODEV, -EINTR and -ETIMEDOUT.

Patch 4, nine findings:

 - "hci_start_per_adv_sync() falls back to another instance by SID
   and makes it periodic" (High): the function is that of master
   again. With a periodic instance of MGMT there is no BIG which
   could take an instance.
 - "terminate_big_sync() does not remove the set of the BIG when a
   command for instance 1 is queued on the shared handle 0x00", and
   "terminate_big_sync() removes a set which a new instance took
   meanwhile": the function is that of master again.
 - "hci_big_per_adv_enabled() takes the lock twice" (Low): the
   function is gone.
 - "hci_adv_waits_for_data() tests the wrong fields for instance
   0x00": it only looks at instances now. Instance 0x00 is kept off
   the set of a periodic instance in the functions which set up and
   enable it.
 - "set_adv_sync() drops hdev->lock between the check and
   hci_start_ext_adv_sync()": the check is in the handler of Set
   Advertising, and Add Periodic Advertising Parameters is refused
   while Set Advertising is pending. The four functions named above
   are the second line: they look at the instance when they run.
 - "hci_enable_advertising_sync() reads cur_adv_instance twice": it
   reads it once.
 - "hci_remove_per_adv_instances() sends no Advertising Removed for a
   pending instance": it sends it for every instance it removes.
   v8 followed the Low finding on v7 which asked for the opposite;
   user space which has the instance from Add Extended Advertising
   Parameters has to learn that it is gone.
 - "per_adv_params_valid() should multiply by Num_Response_Slots -
   1": not changed, for the third time. Core 6.3 Vol 4 Part E 7.8.61:
   "The Response_Slot_Spacing shall be less than or equal to 10 x
   (Subevent_Interval - Response_Slot_Delay) / Num_Response_Slots."
   The check is that sentence, and the controller applies the same.

What a review may raise again, and why it is not changed:

 - "The subevents should be checked against the maximum interval":
   Core Vol 4 Part E 7.8.61 asks for the minimum: "Num_Subevents x
   Subevent_Interval shall be less than or equal to
   Periodic_Advertising_Interval_Min". The comment quotes it.
 - "With one subevent, or one response slot, the range checks of the
   subevent interval and the slot spacing refuse valid values": the
   controller ignores those two values then (7.8.61), but nothing
   says the host may send values outside their range.
 - "A periodic instance is advertised without its train after power
   off and on": with extended advertising, power off removes every
   instance (LE Clear Advertising Sets) and sends Advertising
   Removed. A case shows it.
 - "A BIG whose last BIS is closed, with terminate_big_sync() still
   queued, is not seen by the check of the command": right. The
   command is then accepted, and the queued work ends the BIG and
   removes the set of the BIG before the command has its turn, so
   the two do not exist side by side. If both name the same instance
   number, the command finds no instance at its turn and fails with
   Invalid Parameters. From reading, not tested.
 - pawr_scan_capable() in patch 1 has no user yet; it is for the
   scanner side.

The interface (patches 3 to 5):

  Add Periodic Advertising Parameters (0x005d)
      Makes an instance created with Add Extended Advertising Parameters
      periodic, before Add Extended Advertising Data enables it and
      starts the train. With a number of subevents it is PAwR, without
      it is plain periodic advertising.
  Add Periodic Advertising Data (0x005e)
      The data of a plain periodic advertising train.
  Periodic Advertising Subevent Data Request event (0x0035)
      The controller asks for the data of a range of subevents.
  Set Periodic Advertising Subevent Data (0x005f)
      The answer: the data of one or more subevents, in one HCI command.
  Periodic Advertising Response Report event (0x0036)
      The responses received in the response slots of a subevent.

The parameters and the entries are those of the HCI commands and
events, in their units; the advertising handle is replaced by the
instance. The layout is that of v8.

Not in this series:

 - a BIG next to a periodic instance of MGMT, see above;
 - a bit which tells user space that the controller supports
   periodic advertising and the PAwR advertiser, a properties field
   (TxPower in the train), a MGMT status for Too Late;
 - splitting an answer over several HCI commands, and tracking which
   subevents the controller asked for: the controller refuses data
   for a subevent it has not requested;
 - periodic advertising data of more than one HCI command (252 octets);
 - a timeout for a periodic instance;
 - setting a periodic instance up again after a reset of the
   controller: it is removed, with Advertising Removed;
 - Periodic Advertising Sync Transfer over MGMT (the tests send
   LE Periodic Advertising Set Info Transfer with HCI Cmd Sync);
 - connecting to a synchronised device through a subevent
   (LE Extended Create Connection [v2]);
 - the scanner side.

Known limits, not solved here:

 - On a controller with a single set, directed advertising fails
   with -EBUSY while instance 1 is periodic: it uses the set with
   handle 0x00 as well. From reading, not tested.
 - hci_disable_per_adv_instances_sync() cannot tell a status of the
   controller which maps to -ETIMEDOUT from a command which timed
   out, and stops at both. LE Clear Advertising Sets, which follows,
   decides in either case.
 - A periodic instance gets an advertising SID which no other
   instance has when the command runs. An instance which is added
   later has the SID 0, as every instance of MGMT on master; if the
   periodic one kept 0, the two share it. A scanner still tells the
   train by its SyncInfo.
 - If Add Extended Advertising Data fails in the controller, the
   instance is dropped in the host only, as on master, and the
   controller keeps the set with its periodic advertising
   parameters, without a train. From reading, not tested.
 - Set Periodic Advertising Subevent Data waits in the queue like any
   command, also behind an entry which waits for an event (connection
   setup). The answers are then all sent when the queue is free, too
   late for their subevents, and each one the controller refuses logs
   an error. I found no way to send a command past such an entry.
 - Old gaps which Sashiko touched and which are not changed:
   add_ext_adv_params_complete() sends no reply when the instance is
   gone, and set_adv_sync() ignores the result of enabling global
   advertising.
 - MGMT_REVISION is not changed.

Patch 2 changes add_adv_complete() for every instance, not only for
periodic ones; it has no Fixes tag and can be sent on its own if you
prefer that. The fix I sent on its own after v1 ("Bluetooth:
hci_sync: Disable PA before removing an advertising set") can still
be dropped: patch 3 disables a train of MGMT before its set is
removed, and the power off with a BIG is what the separate patch
will be about.

Tested in two ways.

With the BlueZ emulator: the BlueZ series has 78 mgmt-tester and 2
iso-tester cases for the series. mgmt-tester passes 608 of 608. The
other testers pass: iso 215, l2cap 154, sco 30, ioctl 28, rfcomm 13,
mesh 10, 6lowpan 9, smp 8, userchan 4, bnep 1. No KASAN or lockdep
reports.

With a real controller, in QEMU: the Nordic SoftDevice Controller on a
simulated nRF52 (BabbleSim), with Zephyr's periodic_sync_rsp sample as
the responder. This controller has a single advertising set, so the
runs use the set with handle 0x00. Plain periodic advertising: the
train starts, its data is set and changed while it runs, the instance
is removed. PAwR: the train starts, the responder is connected and
synchronised by PAST, and the responses arrive; of 95 data requests
in 8 s, 92 are answered in time and 3 are late, behind the commands
which set up and close the connection. Suspend and the reset are
tested with the emulator only.

The Bluetooth code builds with W=1 without warnings, every patch
builds on its own. I could not run sparse, a 32-bit build or an LLVM
build here.

The BlueZ side (doc/mgmt-protocol.rst, btmon decoding, btmgmt
commands, emulator and tests) is posted as
"[RFC PATCH BlueZ v8 00/14] Periodic advertising and PAwR over MGMT".
Its mgmt-tester cases are the ones run here, unchanged. Its document
and its iso-tester cases still describe a BIG next to a periodic
instance; v9 of it, with the two limits in the document and two
iso-tester cases for the exclusion, follows when the review of this
version is in.

v9:
 - Smaller: "Bluetooth: hci_sync: Terminate BIGs before disabling
   their PA" is not in the series; a BIG and a periodic instance of
   MGMT exclude each other on a controller, and the code of the BIG
   is not changed; on a single advertising set, Set Advertising and
   the instance exclude each other when the request comes in (patch
   3).
 - hci_set_per_adv_data_sync() returns 0 for an instance which is
   not periodic, as on master (patch 4).
   Patches 1 and 2 are those of v8 (1/6 and 3/6).

v8: "[RFC PATCH v8 0/6] Bluetooth: Periodic advertising and PAwR over
MGMT"
 - The 16 findings of Sashiko on v7. Power off deletes the BISes of
   a terminated BIG (patch 2); a BIG removes only an advertising set
   it made its own; instance 0x00 is never advertised on the set of
   a periodic instance (patch 4).

v7: "[RFC PATCH v7 0/6] Bluetooth: Periodic advertising and PAwR over
MGMT"
 - The 8 findings of Sashiko on v6. Power off terminates the BIGs
   before their periodic advertising (patch 2). A BIG is kept off a
   periodic instance of MGMT also with another SID and on handle
   0x00; the mark of a queued command is its pointer (patch 4).

v6: "[RFC PATCH v6 0/6] Bluetooth: Periodic advertising and PAwR over
MGMT"
 - The 10 findings of Sashiko on v5. Patch 2 only changes the power
   off; the trains of MGMT and those of a BIG are kept apart (patch
   4); the PAwR events are masked at every suspend (patch 6).

v5: "[RFC PATCH v5 0/6] Bluetooth: Periodic advertising and PAwR over
MGMT"
 - The 13 findings of Sashiko on v4. An instance with a timeout
   cannot be made periodic; "Bluetooth: hci_event: Keep a periodic
   instance after its timeout" is dropped.

v4: "[RFC PATCH v4 0/7] Bluetooth: Periodic advertising and PAwR over
MGMT"
 - The 14 findings of Sashiko on v3; Set Advertising is Busy on a
   single set with a train; the PAwR events are masked while
   suspended; new patch 4.

v3: "[RFC PATCH v3 0/6] Bluetooth: Periodic advertising and PAwR over
MGMT"
 - Periodic advertising is enabled by Add Extended Advertising Data;
   an instance with a train is kept when its timeout ends; Set
   Periodic Advertising Subevent Data is queued; checks in the
   kernel; the 23 findings of Sashiko on v2.

v2: "[RFC PATCH v2 0/6] Bluetooth: Periodic advertising and PAwR over
MGMT"
 - New patch 3 for an instance with a timeout and a train (replaced
   in v3), patch 2 with the message of the fix sent on its own,
   rebased.

v1: "[RFC PATCH 0/5] Bluetooth: Periodic advertising and PAwR over
MGMT"

Roland Schober (5):
  Bluetooth: hci: Add Periodic Advertising with Responses definitions
  Bluetooth: MGMT: End an advertising command for its instance only
  Bluetooth: MGMT: Add Add Periodic Advertising Parameters command
  Bluetooth: MGMT: Add Add Periodic Advertising Data command
  Bluetooth: MGMT: Add PAwR subevent data and response reports

 include/net/bluetooth/hci.h      |  59 +++
 include/net/bluetooth/hci_core.h |  54 +++
 include/net/bluetooth/hci_sync.h |   7 +
 include/net/bluetooth/mgmt.h     |  92 ++++
 net/bluetooth/hci_conn.c         |  25 +
 net/bluetooth/hci_event.c        |  98 ++++
 net/bluetooth/hci_sync.c         | 320 +++++++++++-
 net/bluetooth/mgmt.c             | 809 ++++++++++++++++++++++++++++++-
 8 files changed, 1436 insertions(+), 28 deletions(-)

-- 
2.47.3

