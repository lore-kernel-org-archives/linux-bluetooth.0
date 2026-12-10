Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912090;
	b=EZkc9azif25/h2x6tbvvnPy1PWXBRSL+fh4V0O3rM1N0yocs6JVdoQzvf7BJw39K7WRu
	 APCxxY2TxjYV2WeTeFNKku8TMgQrrbpSpn5Hlrbcqsdvndd2xkiaL1/5m6it7aaKMyTc2
	 f+jqTFrRZPCnxdKFMUu+e+MumZDOhPyUB2lzYNdheJ6/AD6bGqDTtyEjSXroV2TzwIFnr
	 4Qobs0lQ2JWZ6i5zjYIZAHlrxnQK/ASkhSffHqBI8C6ArnqdQJSlGj2DopvMj7HUoa4I4
	 1O6eS4ksgM2ZhuZxWr6K8yRN4P+K67fp7hoLTYsQhRUy8A8tN8/stwZTHJESE+DXOfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912090;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Sd1UffGkZ7TAPkR0ZFaQimT/fP+0gceVLbTlZEyXTDY=;
	b=CMuo/NzYRsHttBfGUAQavRX9vcdxsc3EPtEqojkCF/5/qLEeG4Nf+RDXyQXjWO+EASBo
	 xxvkzl2sjs6HS1nN5+6B9rf3leS8fHq48Xud43pvR73toJV5dD2ZUR7sy4lvwnK5jaHPv
	 FTROAooa/y8oJk7/y9AziYLAX38NXD9/L8VN6KDVCnoTIvS3gXEgd8Vuh330bMJP4CXDM
	 sOZJM6l44Moqf8njA3RMcbAFsuGCDOKDx2PyZGHrfa5d+1WOUYW30f8tDMAPoTXc3Mzcd
	 3DSxDQQBvBo5CdcYv/bz7sYc7JcDotYrVeiErUZP5TpLrrQR98P3BLP6sJRg5Y/qmaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PEZPfLkB;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86FBF606A32D
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 14:14:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86FBF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PEZPfLkB
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb67b3a18aso2692215e9.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 06:14:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912088; x=1797516888; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sd1UffGkZ7TAPkR0ZFaQimT/fP+0gceVLbTlZEyXTDY=;
        b=PEZPfLkBYjO5+/LYlOnL6XRrmyg4L7aFwHHpAGTT1LcjgdNMm3PpU5QXSlBdXnbvuB
         wvfAdZ9xLpp0g+/Z1d2t9aAjUAYGedNkdNOZIGCYmX86AN5Qh6FgSjy4I+KyXfWXrDq3
         5gQC8heF8VI9GBJ501ZLzcLqsmF5ZPi2+bbYACKr3/831iO8pLZWqpgJDbJU5/so/rhY
         uTcaFa4ohtTyYqUMedjW2DL1Nw+XbpQbmXqEHK7NiImxbVrFGjDe/Ea0eWQA46OpXHBB
         cmjJi8tW/3j6jWSxi9LsPAZEZ686F4YzLJwo6cRybV8md5ZdiM0nMQml5+DCJZAhA2lq
         6/PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912088; x=1797516888;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sd1UffGkZ7TAPkR0ZFaQimT/fP+0gceVLbTlZEyXTDY=;
        b=ofKcDpTFOYszFwHnju5tM+pWCML+mPIXKvV3J3PjsoKmYb8il0SrKA1HzcFu5DzM9q
         c7m1SCi0qcQ20zE2wirPr3Aa+IW4Oe/ikB/R7tKbIT7BBA0PuG+eWhyuQIU6Astj9sGu
         XlBTeq2lXyWU2qH++kJ/dsf4ZJ5Zyu+mAgVNtMMVcTqcA2YXTHYBgCyTxm7TLYW1PQV/
         ngKuhjatIsACTokXuEsB+ktWuB1QaP5gd9mrpLIsMvXk7ddbO5byeozJ7I3lzqjL3D6z
         W7xoGg3cR9rvfeswbhedrSNqKX+dmTfgX9kF8wG4yhMOZtJGoauliqxrSibAGW/YICNv
         XlCw==
X-Gm-Message-State: APuU4Z8Gia5oSzQiqV9ggnnjbEBJZsHrjfaAaXQQp9dI1ItgxUM6Kj5/
	QEL+UX2OklsPndotfc/Nf0zFsjlO970rxsLLx0JXlHe5GQ6H8Tk6hkQ06WurhBCuKn0=
X-Gm-Gg: AZFdTZft+sf7UnnnIMyPg1KAhOgI/8JATr6oskH99xMnFYSOi+cmVpZOH916UmCn7bY
	MgEIan5TImxL3WQE60ghLEJH5CWSBLE/QhCWBXyncBRbq4vw6mgRCZDgPqOHNp3HJQDWBG5AWb5
	YYSRNdaONQ+/0nWu0qa6JScU0rWWfuii7I0Hw1f7UUAbA16vx9UclWnWx0oCvDMasTlfv5oaEzm
	bc4GTF9Qhy4RHzv9hRoiWd31eMCkTk5KIfn0R78LtoHlUMhlINu+07od7Blf39H8NSbx2Ha07kr
	Xi4YQDDARvWNqrgDwDppIw9jQhOJcyP2vFOdbOK+8+7R8WZ1VL7iu4WIGUeUg98AfImRIpnXW/l
	j3Ms8fkYNi5ef987H2t6BLyD5MFWYz26cN2JCtloY11hgJVhzd4WuWVfbF86Lu9HVH1e7qNKg3Y
	K00eDpq4E+bxkOY2Dfmjp6CZA0mnSf0LA8F9m6YCR13tjIX74nQKN1xUugUrIVw2pY0FvQm9Agj
	yxgoJj93I+EARLqrsZ9HmfvuQrT20Ke3BzwIsvaGUHFZq7zLCQA0KJCA2gay7JQJgorvS/VfbnQ
	/jfyh/f9H6wB/anaCc2Hf4Cy6ynJ1xigUWifFbTkC4D/RewZRqEGA+7v
X-Received: by 2002:a05:600c:a211:b0:4bb:b39d:d447 with SMTP id 5b1f17b1804b1-4bc11ef00camr56831685e9.1.1796912087414;
        Thu, 10 Dec 2026 06:14:47 -0800 (PST)
Received: from schinder.corp.hoffmann-group.com ([2003:8:2:4::5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a02567esm63033165e9.9.2026.12.10.06.14.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:14:46 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v16 0/5] Bluetooth: Periodic advertising and PAwR over MGMT
Date: Thu, 10 Dec 2026 15:14:22 +0100
Message-ID: <20261210141427.878046-1-rolandschober1968@gmail.com>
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

v16 of the RFC for periodic advertising and the advertiser side of
Periodic Advertising with Responses (PAwR) over MGMT.

The design is that of v9 to v15. v16 answers the review of v15;
patches 3 and 5 are changed.

Sashiko on v15: 3 findings, on patches 3 and 5 (2 Medium, 1 Low); none
on patches 1, 2 and 4.

 - "hci_resume_advertising_sync() restores HCI_ADVERTISING from a stale
   advertising_old_state": right, and it is older than this series.
   set_advertising() refuses the command with Busy while advertising
   is paused, but one accepted right before the pause has its turn
   while it is. After Set Advertising off, resuming set HCI_ADVERTISING
   again and enabled instance 0x00 again, as HCI_LE_ADV_0 had kept its
   state for the resume. On a controller with a single set this also
   takes the set with handle 0x00 from a periodic instance. While
   advertising is paused, the completion of Set Advertising now takes
   the setting from the command, saves it for the resume, and clears
   HCI_LE_ADV_0 for off. A new mgmt-tester case, which sends Set
   Advertising off from a hook on the disable of a suspend, showed the
   setting on and global advertising enabled again after the resume
   before the fix.
 - "Add Extended Advertising Data copies its data into the instance
   before it is queued": the same finding as on v14, answered there:
   it does, as on master; Busy would break sending Add Periodic
   Advertising Parameters and the data back to back, and copying the
   data only at its turn changes the path of every instance. Not
   changed.
 - "The length check of the response report compares with
   HCI_MAX_EVENT_SIZE" (patch 5): right, it now drops what does not fit
   into the parameters of an LE Meta event after the fields of the
   report. From reading.

A local Sashiko run on patches 3 and 5 of v16 before sending found two
more, both fixed here, each with a new mgmt-tester case which failed
before the fix:

 - "add_ext_adv_data_failed() skips the removal of the set after a
   timeout, while hci_enable_per_adv_instance_sync() goes on with the
   disable" (patch 3): the two handled a timeout in opposite ways. The
   test showed which way is right: when the controller does not answer
   the enable, the command timer of the enable cancels the disable sent
   after it, and the late answer of the disable is taken for that of
   the set disable after it. Both now send nothing more after a timeout
   or for a closed device, also when it is the disable after a refused
   enable which times out (found by a review of the fix, with its own
   test); after a cancelled command both clean up.
 - "Closing the controller while suspended unmasks the PAwR events, and
   the controller can be opened again before the resume" (patch 5):
   close now keeps the events masked while the host is suspended, and a
   resume which does not reach the controller, as it is not powered,
   ends the masking: it unmasks the events if the controller is up
   (HCI_AUTO_OFF, or opened right before the resume ran; from reading,
   found by a review of the fix), and they are set up unmasked when it
   is opened otherwise, also if that unmask fails (from reading, found
   by a second review). hdev->suspended stays set over such a resume
   on master, so the mask is not taken from it.

What a review may raise again, and why it is not changed:

 - "A timeout in the cleanup after a refused enable is reported
   instead of the reason of the controller, as Authentication Failed":
   the command did fail with a timeout as well, and -ETIMEDOUT maps to
   that status on master for every MGMT command.
 - "per_adv_params_valid() refuses PAwR without response slots": in
   Core 6.3 Vol 4 Part E 7.8.61, Num_Response_Slots,
   Response_Slot_Delay and Response_Slot_Spacing have no value 0x00;
   "Periodic Advertising without responses" for 0x00 is only in the LE
   Periodic Advertising Sync Established event (7.7.65.14), on the side
   of a scanner. A comment in the code says so.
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
 - "After a failed enable of a train, nothing is sent when the enable
   timed out, and the controller may run the train": see the finding
   of the local run above; after a cancelled enable the disable is
   sent, as the controller may have enabled the train all the same.
 - pawr_scan_capable() in patch 1 has no user yet; it is for the
   scanner side.
 - "adv_cmd_pending() walks the private cmd_sync_work_list": it does,
   under cmd_sync_work_lock and in the lock order of the queue
   functions; hci_cmd_sync_lookup_entry() matches one data pointer, not
   the instance in it. A lookup helper in hci_sync.c is easy to add if
   you prefer it there.
 - "Why a new command, and not optional fields of Add Extended
   Advertising Parameters": that command creates the instance and is
   answered at once in some states; the periodic parameters have
   their own checks, Busy rules and controller command, and an
   instance is made periodic only before its data enables it. A
   separate command keeps Add Extended Advertising Parameters as it
   is for its users. I can fold it into optional fields if you prefer.
 - "The special cases of the set with handle 0x00 are spread over many
   paths": they are, for controllers with a single advertising set,
   where instance 1 has that set. The controller I test with is such
   one. Supporting periodic instances only on other sets would remove
   most of these checks and the use on such controllers.
 - "hdev->adv_cmd_queued is a MGMT counter in struct hci_dev": it is
   kept there because the instance can go away while the command runs.
 - Patch 3 is large and changes existing paths (ISO bind, directed
   advertising, Set Advertising) next to the new command. I kept one
   patch so that every patch is complete on its own; I can split it
   into the train helpers, the exclusions and the command if you
   prefer.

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

 - If enabling a train times out, or the disable after a cancelled
   enable does not get through, the controller may run the train while
   the instance is dropped, and Remove Advertising cannot reach it. A
   driver with a reset callback resets the controller on the command
   timeout, and one which is closed or removed loses its trains; I
   kept the instance lifecycle as it is rather than keep a failed
   instance.
 - On master, a resume which finds the controller not powered leaves
   hdev->suspended set, so the next suspend pauses nothing, the PAwR
   events included. A user channel opened and closed while the host is
   suspended can leave the events masked until the next suspend and
   resume. From reading.
 - Add Advertising is answered before it is counted down, so an Add
   Periodic Advertising Parameters sent right on that answer may get
   Busy; the count is down once add_adv_complete() has left the
   instance as it stays. Busy can be retried.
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

With the BlueZ emulator: the BlueZ series has 91 mgmt-tester and 2
iso-tester cases for the series. mgmt-tester passes 621 of 621. The
other testers pass: iso 215, l2cap 154, sco 30, ioctl 28, rfcomm 13,
mesh 10, 6lowpan 9, smp 8, userchan 4, bnep 1. No KASAN or lockdep
reports.

With a real controller, in QEMU: the Nordic SoftDevice Controller on a
simulated nRF52 (BabbleSim), with Zephyr's periodic_sync_rsp sample as
the responder. This controller has a single advertising set, so the
runs use the set with handle 0x00. Plain periodic advertising: the
train starts, its data is set and changed while it runs, the instance
is removed. PAwR: the train starts, the responder is connected and
synchronised by PAST, and the responses arrive; of 90 data requests
in 8 s, 86 are answered in time and 4 are late, behind the commands
which set up and close the connection. Suspend and the reset are
tested with the emulator only.

The Bluetooth code builds with W=1 without warnings, every patch
builds on its own. I could not run sparse, a 32-bit build or an LLVM
build here.

The BlueZ side (doc/mgmt-protocol.rst, btmon decoding, btmgmt
commands, emulator and tests) is posted as
"[RFC PATCH BlueZ v8 00/14] Periodic advertising and PAwR over MGMT".
Its mgmt-tester cases are the ones run here, with the new cases of
v14 to v16, which will be in its next version. Its document
and its iso-tester cases still describe a BIG next to a periodic
instance; v9 of it, with the limits of v9 and v10 in the document and
two iso-tester cases for the exclusion, follows when the review of
this version is in.

v16:
 - The findings of Sashiko on v15: Set Advertising which has its turn
   while advertising is paused sets what it asked for, also for the
   resume (patch 3); the length check of the response report
   (patch 5). Patches 1, 2 and 4 are those of v15.
 - The findings of a local Sashiko run: nothing more is sent after a
   timeout of the enable of a train (patch 3); the PAwR events stay
   masked when the controller is closed and opened again while the
   host is suspended (patch 5).

v15: "[RFC PATCH v15 0/5] Bluetooth: Periodic advertising and PAwR over
MGMT"
 - The findings of Sashiko on v14: the check of Add Extended
   Advertising Data behind a failed Add Periodic Advertising Parameters
   looks at the parameters only, and a failed Add Extended Advertising
   Data removes the set of a periodic instance (patch 3). Patches 1, 2,
   4 and 5 are those of v14.

v14: "[RFC PATCH v14 0/5] Bluetooth: Periodic advertising and PAwR over
MGMT"
 - The findings of Sashiko on v13: Set Low Energy off removes the sets
   of periodic instances, Add Extended Advertising Data behind a failed
   Add Periodic Advertising Parameters fails, WRITE_ONCE() for the
   state of a connection as peripheral (patch 3). Patches 1, 2, 4 and
   5 are those of v13.

v13: "[RFC PATCH v13 0/5] Bluetooth: Periodic advertising and PAwR over
MGMT"
 - The 3 findings of Sashiko on v12: Add Advertising is counted on the
   controller, not on its instance; Busy also while a connection as
   peripheral is queued (patch 3). Patches 1, 2, 4 and 5 are those of
   v12.

v12: "[RFC PATCH v12 0/5] Bluetooth: Periodic advertising and PAwR over
MGMT"
 - The 3 findings of Sashiko on v11: Add Advertising is counted on
   its instance until it is answered, no set disable after a lost PA
   disable in the cleanup, a comment on the response slot values (patch
   3). Patches 1, 2, 4 and 5 are those of v11. Rebased on
   bluetooth-next 683a8aa7362c.

v11: "[RFC PATCH v11 0/5] Bluetooth: Periodic advertising and PAwR over
MGMT"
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

 include/net/bluetooth/hci.h      |   59 ++
 include/net/bluetooth/hci_core.h |   55 ++
 include/net/bluetooth/hci_sync.h |   18 +
 include/net/bluetooth/mgmt.h     |   92 +++
 net/bluetooth/hci_conn.c         |   25 +
 net/bluetooth/hci_core.c         |   16 +-
 net/bluetooth/hci_event.c        |   98 +++
 net/bluetooth/hci_sync.c         |  394 ++++++++++-
 net/bluetooth/mgmt.c             | 1100 ++++++++++++++++++++++++++++--
 9 files changed, 1778 insertions(+), 79 deletions(-)

-- 
2.47.3

