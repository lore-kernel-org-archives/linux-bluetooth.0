Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894241;
	b=IWL99nWB2C4pmM1BxETJ1ZDdEh4ToWaYzPfWKVj7glhNKxOPE5o10KGEOG0iJEdxKrlr
	 D0JXcSJTDRjxFnW1QrStGeUiaLbTgnvvms0v/7IQaQhZswGQYfBkGmGmiCskzJ72mw26r
	 gLQcGIIujJOS3dSueyVu4aZivDVnWkXDuH5xIAphAUwRFOr7MaRM1zM0Nbm0StQ7TdkiN
	 mqAP+ZNAQ1r/vDBDXES8hLxxlEgrwRWHpwwIzbTjND4sLRP1I5wOL5FZ5I4wU3LRnbXvi
	 l+4xmUlAU92F16VbS2zAjpZfaNL/nzLYBrm/nMyd2Yrxr23BNouMGeUZYpIaZl78kCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=9bJ6GkHcjXuQPkZT9h8onmsI2HGzMqgRyAA+Xg3pyAk=;
	b=XFNXxS8j76ms8Sze/YGFRVx69tP2xd3GqT5G1hTFAgS53pO5En8siuN//GMPB41hZcUk
	 HdCG6K56itUVTGCZbNfsOmirUt6hCGBJPX2LajecUxs9CgbkWoSgopR0j87ymuaZGDybu
	 oE6dvGRw888nHPhELED81bEet3C33at12pLvV3N+ez7NWk6wWBELg+/Qyp26CPsZYIgsG
	 9RE51Z0s3A/lV5vCaMPHjlw3yvyVzsYIrl65mPU13gAlBpEJzPq9UHj3pEtcPFNZ0vgXq
	 0B7oLWCR2x9elOH98EpfLJjpdcqhOGp0MOk+kGdusctaoHQAt0UFUEjtCFu74PKTfbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hiEykCm7;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD5AB606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 09:17:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD5AB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hiEykCm7
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a68f888a41so2192525e9.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 01:17:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894239; x=1797499039; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9bJ6GkHcjXuQPkZT9h8onmsI2HGzMqgRyAA+Xg3pyAk=;
        b=hiEykCm7S7Ky2lZr32Ymt2Mx90WQnQbWUWOXaPFsDHyGrbepS6uGC1/5Q9aKCO+UnE
         U8pRq9WK9HgscW3Dzrcj5564s5A8M9Ld2WL7wksVYLHdQSr/BWlYxM7sMLY701LToTw3
         KUQFQ5Wnqx6U3YDCkpvt4dbjwdhJUt30nIlrDoIm06kCxKSIv7Ipd/AeK8EcExylSFXu
         PXp+sn2UJxR9x9Rp5H/wT4yHf7wy2PQ+fYspLdJ+SwoSfEMv4GSEOLNwU2xTYpTREPgl
         t8T2UGWcZsXIe+g/FQezbrxzs1zFkjsRk1pZcBE9L7IC1qfTiIo2Lxbwbv20gl40zWcn
         efjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894239; x=1797499039;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9bJ6GkHcjXuQPkZT9h8onmsI2HGzMqgRyAA+Xg3pyAk=;
        b=K+4kxCX+3L79QMjWfSJABv3OEQi34345zbccgHTXO5NrlXOTTcVodvA7Bv2Fte75n8
         vmY5UiKPE3iJ9P3Xlj1ArB+2BcUEH0+RUSfQBwSjzK6gpZWfJo+iqh21Z49cXAkzjkL/
         h746nORtJGoOaVTJltBgUrgRzXD5RF0Axp941uJEN/eXsDlbKhTKI5M5BDArpDcY4XSw
         Vd0XYk2KrfAHQdjsTIVtyB5OW6lOyq4hUTvDPu4lpxJvU+syZ4WRr37HR2PguMU+Nft7
         r5if9AlK7GV0qXlU9chBcEa91ZtVKsaYaONq9BrJgxn3QROT5tY3pOm2QlCYcQar8hbt
         lS1g==
X-Gm-Message-State: APuU4Z9H8hiFrG+Gt6CxhoyVuYB9LWTxK/fC/DfSvqtwgc12Z4e9jsW2
	bQ2fYu/ZChsThgAFjZm45XLaVwYZPr9WFjgJwLy0QO4xrI8Itlzi4IvXuhN29Jp9GS3c/w==
X-Gm-Gg: AZFdTZdSP2jtUQxAOs4bsUZzLgY0Jx7cyTR1rNTEOVc9K3W5G9HhWfDmzdZ7bS8znpa
	9wbaXZJSwGr+Hrumcs8eCMTuYtgMW9sGrELRDi5mN0Vy4QCw1w0pqi+rnGoHIYTTtRLZLC9AzwL
	yzRd2RyvwL66kQRqPxUm7MuW06QWQfcLlAVPthH0vceX8Z4dBijRaN39QxdFyBaIQUzbUOm0IC3
	EaCcCGkEUqKBZwSlejq5MZ//onNUxrQDIHIr3/VQyxdITDXCgEzRp02+tOgGP/GyPyktdMjT8AA
	7L8eaAAtebR6PXFUmrazBAvQBcyfEthxnCKTMBmf7vDhIP0BlB7nYuQ+8xqNxU9qySE3Ei4U1SC
	DozTZMVv+fFQGPkOH4YjBrTYpWaE4Ek3J1FyohXNPV7yJM7TTMWdhqxbeNnDMb1Kl/jk01JsMY5
	XCrZ1EZaNV5CtI19PXryvUOi1e8TubkrW0sQkm7c+oj6qv+4wIvCvFXl+IXzURp640rgUu9r8Y2
	QK+HdRa4i9u9equBDYMse7kgF9rxoYvdSyOfMnB7ieHFYIFKpYkAMx9CH863675h5HrmTOjbB/t
	L+mtUDlO227fntW5vs+OyKOnTRKgc8yv+SY=
X-Received: by 2002:a05:600c:5343:b0:4bb:7ad8:99f2 with SMTP id 5b1f17b1804b1-4bc11e2c971mr47336245e9.0.1796894238640;
        Thu, 10 Dec 2026 01:17:18 -0800 (PST)
Received: from schinder.corp.hoffmann-group.com ([2003:8:2:4::5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a02585dsm47966735e9.11.2026.12.10.01.17.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:17:18 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v13 0/5] Bluetooth: Periodic advertising and PAwR over MGMT
Date: Thu, 10 Dec 2026 10:16:58 +0100
Message-ID: <20261210091703.531253-1-rolandschober1968@gmail.com>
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

v13 of the RFC for periodic advertising and the advertiser side of
Periodic Advertising with Responses (PAwR) over MGMT.

The design is that of v9 to v12. v13 answers the review of v12; only
patch 3 is changed.

Sashiko on v12: 3 findings on patch 3 (2 Medium, 1 Low); none on
patches 1, 2, 4 and 5.

 - "add_advertising_complete() counts down after add_adv_complete()
   has dropped hdev->lock, and may hit an instance of the same number
   added meanwhile": right.
 - "The count is lost when the instance is removed and added again
   while its Add Advertising runs": right; v12 named one way to get
   there as a known limit, Sashiko found another (Add Extended
   Advertising Data refusing invalid data).

Both come from keeping the count on the instance. It is now kept on the
controller (hdev->adv_cmd_queued, under hdev->lock): Add Periodic
Advertising Parameters is Busy while an Add Advertising for any instance
is queued or runs, and the count goes down without a lookup of the
instance. The queue is no longer searched for Add Advertising. The price
is a Busy for another instance during that time, which user space can
retry.

 - "le_peripheral_connecting() misses a connection as peripheral which
   is queued": right; hci_connect_le() leaves it in BT_OPEN until
   hci_le_create_conn_sync() runs. The handler now also refuses while
   one is queued: BT_OPEN without a handle, since an incoming
   connection from a peer on the reject list stays in BT_OPEN with its
   handle. The state is read once, as hci_le_create_conn_sync() sets
   BT_CONNECT without hdev->lock. The check which runs again at the
   turn of the command keeps BT_CONNECT only: a BT_OPEN attempt then
   was queued after the command and fails on the kept set, as one
   which follows should.

All three are races between two commands which I found no way to
stage in mgmt-tester, so the fixes are from reading. A review of the
change by a second agent found the reject-list case and the read of
the state, both fixed in the same patch.

Before sending, I ran Sashiko locally on patch 3 of v13 (with another
model than sashiko.dev). Besides the missing sign-off, added before
sending, the train without data (patches 4 and 5 add it; the run saw
patch 3 only) and points answered below (MGMT_REVISION, the walk of
the queue), it raised two design points, answered below as well: why
a new command, and the special cases for the set with handle 0x00.

What a review may raise again, and why it is not changed:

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

 - If enabling a train and the disable after it both do not get
   through, the controller may run the train while the instance is
   dropped, and Remove Advertising cannot reach it. A controller which
   answers no command is reset by the ncmd timeout, and one which is
   closed or removed loses its trains; I kept the instance lifecycle
   as it is rather than keep a failed instance. From reading.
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
Its mgmt-tester cases are the ones run here, unchanged. Its document
and its iso-tester cases still describe a BIG next to a periodic
instance; v9 of it, with the limits of v9 and v10 in the document and
two iso-tester cases for the exclusion, follows when the review of
this version is in.

v13:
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

 include/net/bluetooth/hci.h      |  59 ++
 include/net/bluetooth/hci_core.h |  55 ++
 include/net/bluetooth/hci_sync.h |  17 +
 include/net/bluetooth/mgmt.h     |  92 +++
 net/bluetooth/hci_conn.c         |  25 +
 net/bluetooth/hci_event.c        |  98 ++++
 net/bluetooth/hci_sync.c         | 339 ++++++++++-
 net/bluetooth/mgmt.c             | 940 ++++++++++++++++++++++++++++++-
 8 files changed, 1595 insertions(+), 30 deletions(-)

-- 
2.47.3

