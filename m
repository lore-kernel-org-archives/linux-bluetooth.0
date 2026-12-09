Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848456;
	b=BSGODtQ8SKfTfLr/DQC4aYStiwCCPvRD3zRxxYjZ3tM7DEvM3NDDrZUOXbwp00rMmavW
	 xiGH6O2PhplhWlQR3yrXvp925F/diU+JOkBEO8gzh603yHiV5RkgIUzQq9DvJhEhBtDmd
	 hg0joscSLsQnSCrXc7rMJKEHkRDoOYBm5ryfMHEvdKxYfKsEXsvyabnAfQap5dZGUvacS
	 p5z74YFks9MmNhyO1zwJolJ27/Y46Echyvyx+D+r15ke8dYqLrDr5g7kKhm+73QlemCng
	 VtzT+xjwRRsd6XUASBnkAZ6xUIn3YKTohgPG2xGajukliFzcOdIWg7/XAM3ksU9UBig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=lDuL/uRnuY0pz8jPE4HJIsUMWghOXdiEU209Wv+GR2A=;
	b=Xoo0ip7k/4mw2lcIz5Zca1ZgZFzqEAn6Oni2MFxkG/NDoGzL1GVq9Synkin9nQEUkE/x
	 QXbKmEuGl1Pod15VpFtCU103zHnR3xklSvyN2TvMkPb0+oe+ISGMH4uwrPF4+DC76kigG
	 IQuFWD00XJEfXaTCkiI902qzMvRM6BkyYEKS8DY1mVkV/5zqEVIfXyvzw5OqyNRxUpLmg
	 QYMBPEsPgwtxOJWpIHfct02eA992hS4DzFF/f3ajlXtPoUCG15AVMcv/wAUsgzJU3QIYI
	 7txkX8QDHUuP4O8rbiQPAThuZkCvFUHdnkQPULiuG5gRSEKG1YOpq1vLQ7zBGKWur8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Or3wis7F;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4246F606A32A
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 20:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4246F606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Or3wis7F
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4dd794ecbbbso115662f8f.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 12:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796848454; x=1797453254; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lDuL/uRnuY0pz8jPE4HJIsUMWghOXdiEU209Wv+GR2A=;
        b=Or3wis7FW4CBhqc82X2GAYTf7hE4rONW1sIU3A1J6TuKu2lfQpOqdhLp814q930QoL
         gy2Sxg21syjdu6LcZJ8Zb1M+hU1L+OIDXxIk6qEd0Lt0VjOagBH8H/+HL4jgEp5q65SZ
         OJxiw5hUyjcixFLAj1eVgdQag7eU7og4KEC95swAis3pp6Odq5hV02HOU9FcOno8zCzu
         X6lqR7A+70/3I3oqB8ZoZnSI2rkmt1TC9QVZkimOuzt6hR7K0vjLau8qZrA+C1OncZsW
         fEC0RE2fi8TmPHwm+hGVZPBbQczyVm1yec0aOQBxssJKnQS5oBcRDaW8SZkL/+LQQGh1
         ylkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796848454; x=1797453254;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lDuL/uRnuY0pz8jPE4HJIsUMWghOXdiEU209Wv+GR2A=;
        b=zKbNQIp5ccKKZ19O1wxQzfiItQbvoYfz3cjElaCsY4R+RZQRfVqBb3NIDzBQkxF5T+
         pEIt8wwsMQJdx6I8DSF9GhRcyMqqA17hHEmoVIDoucl9YMqBVFjmSIXeP0En+LJIjkIy
         ZCw9cXAZk7ek0LHsOODYRJ5VUL/0/tEVU9M1MbRwLbX4CoxlzDf+dg5dmOD9AVTqSO3Z
         NmRCYpxKes0o67VqeL/2oTdJwHGfchrgBYwWuDH+qDquH75v+j0lR0ppjcPLi0MKOIH7
         o5AlTnr15QWnT2FGGEtjGBIDEo583yv4JwrchFZ39XCdxsNNq/8p9v8y3AHL+oD74Jau
         1h3w==
X-Gm-Message-State: APuU4Z+lyf+mC605tOBOh/+ZQ/Aar+7dHT6MmGhuD9hOE7aI59eo/mF+
	LItjfn2lk1Hn4LDS/goR+adjYnIwkmDj5AM3EpCKJpZJC/bEVakCv1zXP1BhZrNbQ/c=
X-Gm-Gg: AZFdTZfRG1JClg7xcoj6JRXvBih0tvnz99L5wtU20hyEqfPidmH/S/e2EA7LvcvEQg5
	dwLY5ONr4l1SKHksLBOJozXqkF9+hf8jH8R/dZEVazQdRSshDtpTWGaSUdiygNPHB+yYKim8fGH
	mmPTXZI3oUd/Q0oMtKiJ4DRb55xHTB3Yx38LPwsIGkX4RBvypKR8+Evg3+e7BVNln5e2mHaRHom
	cq+mfxZgV7+B9M0pRVvWNdQF+oRB20CeI3q9P5cRdkU9i550vM5D+FaQBrnMgOHCrYs3iXb2gLP
	NsceG95hZuHzVsg92JFPiqdyEyCqvMihmum6ABjdsGD64Rco3E+pDV2wLw4K1dLW3ge5Z+Fbzj8
	bVk7KeleNGjV/oml0Qj6JfQgTZfcHE33WLRpqfI5zTFhRBgo6xfq11lHTB7mfdMnyiHoUSk77jS
	9SGwnCQK9E89DRmXMF4z+ntzzvMyU0435UxWOtidbPTJJW1NgHK/xXwuqB58I80gSjsO5oWQvWO
	4ebo4ITHlxwXQlTQOJYaWl4h8gL4vKNEWaptCkkkAyufuKm5PgilU2m+6YeqDvlmkSWCXQyuDCQ
	2Lq12l8xn4MZdew7icFg95GV324O0IaeFXgHMBVSlRHPiqMyYervRmJ3xguJ9gUO+WKlVWd3KzH
	yUWgrXv9lXswqCDcUqAA=
X-Received: by 2002:a05:600c:870b:b0:4bb:6c01:de9c with SMTP id 5b1f17b1804b1-4bc11eec37dmr39241995e9.2.1796848454280;
        Wed, 09 Dec 2026 12:34:14 -0800 (PST)
Received: from localhost.localdomain (mail.stadtwerke-dachau.de. [37.156.81.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aaf2cbasm3446715e9.4.2026.12.09.12.34.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:34:13 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v10 0/5] Bluetooth: Periodic advertising and PAwR over MGMT
Date: Wed,  9 Dec 2026 21:33:47 +0100
Message-ID: <20261209203352.199162-1-rolandschober1968@gmail.com>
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

v10 of the RFC for periodic advertising and the advertiser side of
Periodic Advertising with Responses (PAwR) over MGMT.

The design is that of v9: no BIG next to a periodic instance of MGMT,
the code of the BIG as on master, and on a single advertising set the
first of Set Advertising and the instance keeps the set. v10 only
answers the review of v9.

Sashiko on v9: 6 findings (4 Medium, 2 Low), none High, none on
patches 1, 2 and 5.

Patch 3, five findings:

 - "hci_adv_waits_for_data() and hci_schedule_adv_instance_sync() do
   not test per_adv_cmd": right. An instance marked by a queued Add
   Periodic Advertising Parameters could be enabled by a resume or by
   Set Advertising off before the command ran. Both test the mark now,
   as the other checks of the patch do.
 - "Set Advertising off disables the set with handle 0x00 of a
   periodic instance" (after a failed Set Advertising 0x02 left
   HCI_ADVERTISING_CONNECTABLE set): right.
   hci_disable_ext_adv_legacy_instance_sync() leaves that set alone
   now, as the four functions which set up and enable instance 0x00
   do.
 - "Directed advertising and Add Periodic Advertising Parameters race
   on a single set": right. A connection as peripheral which had
   passed its check could find the set taken before it enabled it,
   and stayed in BT_CONNECT. The command is Busy now on the set with
   handle 0x00 while an LE connection as peripheral is in BT_CONNECT,
   checked under hdev->lock when the request comes in and again when
   it runs. The other order fails the connection with -EBUSY, as in
   v9.
 - "Removing an instance ignores a lost PA disable, and the loop for
   power off does not stop at -EHOSTDOWN" (Low): right; power off and
   suspend cancel with -EHOSTDOWN. Both stop now at -ENODEV,
   -EHOSTDOWN, -EINTR and -ETIMEDOUT, in one helper.
 - "per_adv_params_valid() should multiply by Num_Response_Slots -
   1": not changed, for the fourth time. Core 6.3 Vol 4 Part E 7.8.61:
   "The Response_Slot_Spacing shall be less than or equal to 10 x
   (Subevent_Interval - Response_Slot_Delay) / Num_Response_Slots."
   The check is that sentence, and the controller applies the same.

Patch 4, one finding (Low):

 - "hci_set_per_adv_data_sync() returns 0 when the instance is gone",
   so Add Periodic Advertising Data could answer Success for data
   that was never sent: right. It returns -EINVAL again, as in v4 to
   v8. The BIG uses the function as well; for it this only matters
   when its instance is removed while the BIG is set up, which then
   fails instead of going on without the data, and in the old case
   where hci_start_per_adv_sync() finds the instance by its SID and
   then sends the commands for the instance it was asked for: if that
   one is not periodic, the BIG fails with -EINVAL instead of starting
   its train without the BASE.

All six from reading; none of the races could be staged with the
emulator.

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

 - On a controller with a single set, a connection as peripheral
   fails with -EBUSY while instance 1 is periodic or marked: directed
   advertising uses the set with handle 0x00 as well. From reading,
   not tested.
 - A status of the controller which maps to -ETIMEDOUT cannot be told
   from a command which timed out; disabling the trains at power off
   and at removal stops at both. The command which follows decides.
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
synchronised by PAST, and the responses arrive; of 93 data requests
in 8 s, 90 are answered in time and 3 are late, behind the commands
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
instance; v9 of it, with the limits of v9 and v10 in the document and
two iso-tester cases for the exclusion, follows when the review of
this version is in.

v10:
 - The 6 findings of Sashiko on v9: the mark of a queued command
   holds back a resume, Set Advertising off leaves the set of a
   periodic instance, Busy during a connection as peripheral on a
   single set, -EHOSTDOWN stops the PA disable (patch 3);
   hci_set_per_adv_data_sync() returns -EINVAL again (patch 4).
   Patches 1, 2 and 5 are those of v9.

v9: "[RFC PATCH v9 0/5] Bluetooth: Periodic advertising and PAwR over
MGMT"
 - Smaller: "Bluetooth: hci_sync: Terminate BIGs before disabling
   their PA" is not in the series; a BIG and a periodic instance of
   MGMT exclude each other on a controller, and the code of the BIG
   is not changed; on a single advertising set, Set Advertising and
   the instance exclude each other (patch 3).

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
 include/net/bluetooth/hci_core.h |  54 ++
 include/net/bluetooth/hci_sync.h |   7 +
 include/net/bluetooth/mgmt.h     |  92 ++++
 net/bluetooth/hci_conn.c         |  25 +
 net/bluetooth/hci_event.c        |  98 ++++
 net/bluetooth/hci_sync.c         | 341 ++++++++++++-
 net/bluetooth/mgmt.c             | 845 ++++++++++++++++++++++++++++++-
 8 files changed, 1491 insertions(+), 30 deletions(-)

-- 
2.47.3

