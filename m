Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796882671;
	b=NpxFHsUuLOAXBPx7MRHeDMu79I0b9e1lejYgt5x31FMf8vUXzcbPIo/ropPN00xlQCYw
	 YL6sgmCjsl5HCBbpS/Sz3kvI4LAduBBiMrUd44NGPCr0pI1GhXTh7QfICScKOVrNkv6v9
	 tVtb8gdE5YBRh6SEqim57bPSPO60XNe0HcL95WI7/ofUfaHkn3z4XPmi5qMETwNBSwnAx
	 Ux3Q1+996oaWdxGR6qN3WrP2Jj+kkhMIfD6YTvjk6CbQ4+RqjGjVMEG0m4duyziyHmHES
	 /USKgr3pSK9uALpQ2yuCTjljN1iKv73+8NGVp+uQMTLjBcf4v6vAV3IAoHrInVNh/wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=S8/hXKI4RrEoQ33Vv84EIQgMT/nIZPjYnzxxh5+Qxos=;
	b=ytuy8fjCC8CtmmWITeIuS+QK0eSm+Yw2mPH2LEs428eLxZrIUwIJwcERWeuCC8BppDHa
	 gbmyP8gBeSO5npU0klzQN2vHHDjO9cPVe1gqAb86qpGX2SlBMFpUXdPGL8p5pCgL5O4au
	 sevHik3XdNdUtsfQRtTrwWC5GaAGjbHgKaKMnraiu5NllgSJXgSQuqyVnYpkCZS6iTedS
	 07jw+bLCMfJ93yjE6w4tLwnqiJwGgM4DoUV8BY/WE6OJGBWg0DQtdz6QYGipLfH+pB8Rr
	 xv6qoy+NWXYmSaJjDIkQ5JeU4t1BG1Vg6pewApGhBIAblSqbmHbKJqiFxvE2ocb3vlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cOSDfo9Q;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DFE5606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 06:04:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DFE5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cOSDfo9Q
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb5e3cbf45so2303295e9.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 22:04:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796882669; x=1797487469; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=S8/hXKI4RrEoQ33Vv84EIQgMT/nIZPjYnzxxh5+Qxos=;
        b=cOSDfo9QeTGZtodosk/3JaIC9pxuueeQ4rgNyv/lEmH5L87ny6yy90JzSOeWCow2wv
         MS33y5dcojS9Ym6dqhLRLuu+VYirUUJOi9HLK0HZSQb/hyvP+eOqWIJ/0Edl4dLAGWg1
         EduZd+H7dGPLT76K68rFIJmNp0e5DGgRbvaLEip5Qvrz/DEP4fUlLYNWJ0cve/utcU6A
         gU1yZCfGFcvo2VuaCi60fy7JVovUB4LaHjD4LUYdbyVRANw2+GwGOssjOO+qbzOvim7e
         2q0kAnRomTGzD81bgJaa/XGC4lNGGUKRSzZi1ND9PinQgEloWN2hnwKfvajZCYKVfv0J
         Tvng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882669; x=1797487469;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S8/hXKI4RrEoQ33Vv84EIQgMT/nIZPjYnzxxh5+Qxos=;
        b=PV26+ZncxePHK5SwpS5Uw/Y3UiOyq9vmzHvOPMz0spgcK+S5NQ2QdpEE+/T+TxpE3Q
         BFryvU8QNh+01KsOlZ16Y2VVQD2il6B83dZsHSduD4H/dRCVrBls6C1q9+wgIKHIaCjq
         tpoP4hh3BL0xalW1NY7j1oYYwW0rQZH5X0JgbJnYLU8qkw8UBRaHTNmnidwqpYtDDh0R
         iaEakI+eluLbqKE1xP9837Z440G3P+wcL+YbhWgPBEi5F9N8J/z/vUktGuArjvCjL384
         7XqYzzBrNezH//MbIl2OKVS+dirWrFm2O8Fu9V6/PI66lIWzh6RUL9LPMEcO54d9no73
         kCmA==
X-Gm-Message-State: AB4q+uE92+xZHUTIOnxi6eO5dsflLUbMqJcoyFbvzIbkt417eMbiq5j+
	Tox6IrfdB3ue7JeSvtUa0ma7buoajF170auKke9fVmUUCUGsrSuJTj3hrSH9ENOkrOc=
X-Gm-Gg: AZFdTZepcKJfY201pdx90dEE+W+yYPGwuzP77nMFBLeb+A0+KBe9P25cfnowrnKvf5m
	Wc6ODutiCVUgIbEtuU+GFJFOsGLVPLZzmFiZ2WH+a4UDd0O9QW6KIwMTCe/o2xwjAksc9+z9SGp
	qBlrtlRoBTJRouWL/qkJTrW0ICfwN0JpWjo8y+jvfo4oRC6kZ9bkrNbQt8P220n+Xp9HU3WvEKi
	3gH2ioQBKE/cKD5j/1lSFG3peKQ9ffgh0nOlXRP2F8FRVABquuPckQt5KTv53m/uayCVgXnOsgj
	QZ7tB4/yQQ22uqlllyo3EKLbdFuK7LXz2O6uRoMldgMMJn8GhH36Qv8hgO9Y1j/usdrR64awb6m
	x+tFdYDwZT+UBFBFxOJTU985LCZ6G67OHzRhPqQL2GCqnF3wymm+CXuxpRaDdjtddJ77sZFPO+5
	PI946uZPi6Z3lmzI7YVfo3CGgBbxwFhv8QjHAmgA4VX225XMDYoOJwi7YfEY98rlOaoYa+AEoY7
	Iv22fAE4s7xEepsVuXF/q7aa8dVjUfzFNtOPPTq+bf6eoS7hmaXTmumg771e/YToIBlDzh7JdQi
	LV431rV/+SkZBTzLzfyzI/C1TKvtocx7UIp+RWNvQ9f4csNd
X-Received: by 2002:a5d:5887:0:b0:48e:6675:3a77 with SMTP id ffacd0b85a97d-4e0f71d0cfcmr5815814f8f.3.1796882668331;
        Wed, 09 Dec 2026 22:04:28 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b3a6:8700:5cbd:d9e7:e8c3:398d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b26bsm10490223f8f.28.2026.12.09.22.04.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:04:27 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v11 0/5] Bluetooth: Periodic advertising and PAwR over MGMT
Date: Thu, 10 Dec 2026 07:03:57 +0100
Message-ID: <20261210060402.423651-1-rolandschober1968@gmail.com>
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

v11 of the RFC for periodic advertising and the advertiser side of
Periodic Advertising with Responses (PAwR) over MGMT.

The design is that of v9 and v10. v11 answers the review of v10.

Sashiko on v10: 3 findings (Medium), none on patches 1, 2, 4 and 5.

Patch 3:

 - "Add Advertising followed by Add Periodic Advertising Parameters for
   the same instance answers Success without a set in the controller":
   right, and caused by the v10 fix for the mark of a queued command.
   The step of Add Advertising left the marked instance alone, and
   Remove Advertising then failed with Unknown Advertising Identifier
   from the controller. Instead of one more pair of commands which
   exclude each other, one rule now: Add Periodic Advertising Parameters
   is Busy while another command for the instance is pending, in either
   order. Queued before it, Add Advertising, Add Extended Advertising
   Parameters and Add Extended Advertising Data are found in the queue
   of hdev; the step of Add Advertising which already runs has a flag,
   and refuses with Busy an instance marked between leaving the queue
   and setting the flag. A command which follows is refused by the mark,
   as before. A new mgmt-tester case for each of the three commands
   queued ahead; the one for Add Advertising fails on v10 and passes
   now. A pipelined Add Extended Advertising Parameters and Add Periodic
   Advertising Parameters, which v10 accepted, is Busy now: user space
   waits for the answer to the first, as bluetoothd does.
 - "The rollback of the command sends a command after a lost one":
   right; it restores the instance in the host only then.
 - "The cleanup after a failed enable of the train sends two commands
   after -ENODEV": right; it ends there now. After -ETIMEDOUT or
   -EHOSTDOWN the cleanup stays: the controller may have enabled the
   train.

Findings 2 and 3 were already in v9; the fix of the first one is
tested, the other two are from reading.

Before sending, I ran Sashiko locally on v11 (with another model than
sashiko.dev). Besides the missing sign-off, which was added before
sending:

 - "per_adv_params_valid() accepts out-of-range PAwR values" (Medium):
   right. A single subevent skipped the range check of its subevent
   interval, a single response slot that of its spacing, and
   subevents without response slots were accepted. The controller
   ignores the first two, but the ranges of 7.8.61 still apply to
   them, and Num_Response_Slots starts at 1. All three are refused
   now; three new mgmt-tester cases, which failed before.
 - "Add Periodic Advertising Data restores the old data after a lost
   command" (Low): right, the controller may have taken the new data;
   the host keeps it then, as the rollback of patch 3 does.
 - "adv_cmd_pending() walks the private cmd_sync_work_list" (Low): it
   does, under cmd_sync_work_lock and in the order the queue functions
   use. A per-instance count, as suggested, gets out of step when an
   instance is removed and added again while commands are queued, and
   hci_cmd_sync_lookup_entry() matches one data pointer, not the
   instance in it. A lookup helper in hci_sync.c is easy to add if you
   prefer it there.
 - "per_adv_data_allowed() has an unused hdev, and the BIG exclusion is
   implicit": hdev is dropped, the comment names the test that keeps a
   BIG out.
 - Patch 3 is large and changes existing paths (ISO bind, directed
   advertising, Set Advertising) next to the new command: it could be
   split into the train helpers, the exclusion with BIG and global
   advertising, and the command. I kept one patch so that every patch
   is complete on its own; I can split it if you prefer.

What a review may raise again, and why it is not changed:

 - "per_adv_params_valid() should multiply by Num_Response_Slots -
   1": Core 6.3 Vol 4 Part E 7.8.61: "The Response_Slot_Spacing shall
   be less than or equal to 10 x (Subevent_Interval -
   Response_Slot_Delay) / Num_Response_Slots." The check is that
   sentence, and the controller applies the same; a comment in the
   code quotes it.
 - "The subevents should be checked against the maximum interval":
   Core Vol 4 Part E 7.8.61 asks for the minimum: "Num_Subevents x
   Subevent_Interval shall be less than or equal to
   Periodic_Advertising_Interval_Min". The comment quotes it.
 - "With one subevent, or one response slot, the range checks of the
   subevent interval and the slot spacing refuse valid values": the
   controller ignores those two values then (7.8.61), but the ranges
   of the command still apply, see above.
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
 - If LE Set Periodic Advertising Parameters times out after the set
   was set up again for the command, the instance is restored in the
   host only: the set keeps the new SID and the address of a periodic
   instance until it is set up again. From reading, not tested.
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

With the BlueZ emulator: the BlueZ series has 84 mgmt-tester and 2
iso-tester cases for the series. mgmt-tester passes 614 of 614. The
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
in 8 s, 90 are answered in time and 5 are late, behind the commands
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

v11:
 - The 3 findings of Sashiko on v10: Busy while another command for
   the instance is pending, no command after a lost one in the
   rollback and at -ENODEV in the cleanup (patch 3).
 - From a local Sashiko run: PAwR values in their ranges also where
   the controller ignores them, at least one response slot (patch 3);
   the data is kept after a lost command (patch 4). Patches 1, 2 and
   5 are those of v10.

v10: "[RFC PATCH v10 0/5] Bluetooth: Periodic advertising and PAwR over
MGMT"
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

 include/net/bluetooth/hci.h      |  59 ++
 include/net/bluetooth/hci_core.h |  55 ++
 include/net/bluetooth/hci_sync.h |  17 +
 include/net/bluetooth/mgmt.h     |  92 +++
 net/bluetooth/hci_conn.c         |  25 +
 net/bluetooth/hci_event.c        |  98 ++++
 net/bluetooth/hci_sync.c         | 335 ++++++++++-
 net/bluetooth/mgmt.c             | 937 ++++++++++++++++++++++++++++++-
 8 files changed, 1587 insertions(+), 31 deletions(-)

-- 
2.47.3

