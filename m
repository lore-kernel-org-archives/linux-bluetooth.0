Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937478;
	b=lHQMj/E1YX2ooZuEB0cBt1xWOq9DVsH5zOKJdKc5lvIESiUlr/l1zRUqHMif7NYDYiYx
	 WOVBVOKXpuwkBxOUOMUKce85iiqdPczfs3F1I6nXEAEB5CGEdc8/bkMWmJPmQRiBi/OAq
	 8bgIHrvbOGqSSXUiLoCDyEHofTwvUFR+IeOcQuo3qySKgck9whMvRm8mstZtsVJcBTIQD
	 AGLlgGT9wOGWcqMHQzVyV9uSlzrB6sqWWogln8MwjMa9T/BPb0O/WSDyjOZln9XjbhldK
	 9sOV/NfWGeum1Z2ieG5rA4MuLqOk7mQOQaIXqpLuGydgTT/X2YGPllTVGbJvdq7/Sww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2LUru71FlkZnUgVzuPgSCM8kd77pjcehE0IGfYx14WM=;
	b=ZhsYM0Lf8nTuhbfC8J/2x3s+CVtJWYXRhvvDmB5vNI7oe8W3jxlunJlu2X4NbJPDdJJg
	 KsDPmtq1QtDDKJIFsRinj7bRGMsV8IU4Z0Pz8D9+YIztECuQNxXab4WjrJ1qi51MRxtBv
	 a3fVlDfs+AOJr6ixdnZsqv09QWedBVM3tm1XUFcHaXviEtBGtKkR9cYxUPJvkXok3ltGZ
	 P9GCO35WqXCqc5efiSq7NO5Wkaggdn6Jk/esFjkVAAanvlecu4lpbpkGzfqI5RJEbeBaZ
	 9djIEtkQZU55+GSRrS/tJFrVOP8FbJkAD6zXjVC047jvMmqSBRqcPwrQd4EW3F2SRCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ltzcHl5L;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BBD5606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:17:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BBD5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ltzcHl5L
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a56e05568aso148865e9.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:17:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937476; x=1797542276; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2LUru71FlkZnUgVzuPgSCM8kd77pjcehE0IGfYx14WM=;
        b=ltzcHl5LdzMtRPi9Qg8bZoFXFwEvv3k72hDLIDN4HDXyOywu+8kCSd0Hf9GoEq7Uop
         /yeof7c1ZpE+SYVavZLlX6jXon7SFVoZ2G5oUjYXHcNNKlIB0F4l077Fr+f98vD5yreU
         QD5fGF4JQqWYWzpV8XcNp8nlhbXUzXPzsEDaA4zJmoSr+XXKIuH2EQrfGKHgmMWP7qQJ
         9RPV7OUCa5WhcqPfPkNMtJoI/dA5j23nLdxt1cdsQd9JSbsSp5eMhHL/5Br/c5uSNE9/
         wMeawcWVTnPR1AdqgEsCulxRwP0KlLLRqrWalFEW20S8UZ4cplES0U0MWH+V7VfztpY0
         P13g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937476; x=1797542276;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2LUru71FlkZnUgVzuPgSCM8kd77pjcehE0IGfYx14WM=;
        b=oE8DyNDqWj51AQSzj3zsl5Gqk8iekdmrlO9UFCXjx4Z7cPfeNqdM77MRoTexOIXBZv
         TOGycWnDVZKTgLM6ZMYqdhq2fs7LgYFKbb3ZuECVBXzxMjGIOhU+IDMUP/rOMHq8PC/7
         CcyioA10yaM1bviLW0SNd2+nFBMRg3OwlvdweeFhfm3NPPaUjiOe+wEbYYB4tYtwHcIj
         TvN3jwgU5s+5+9wI+u0521bgQtAfrrmWt1kRRSwCwK4Y1OJgWqd0sI1moVXEKygiTLk5
         KAcaK01IhQgR8E75jgUR5NzdPFhHMfKuYQOihufE1TEycBLaVyfYcYq40e3xyGnU4sV6
         VAhQ==
X-Gm-Message-State: APuU4Z+XrTtqFHUnwuJP5Sz3prJ0R7L3wuH0QLD1SvmBHlWUzF1gb794
	7+N56eiH9XFsUsIa/UWbkQQ/K2bGZ1RCotL7OnF1Wqy5T/Yz6d7Nj4HnOmPtTvFC
X-Gm-Gg: AZFdTZeE+dxPMZnPEUk7Y/3nRm2r5MoicfNtFwPz3rVAMSsHzCmV8KBTn8WPqecnSJo
	4w3BqU4N/uI0BomVBq8oKIPyXtSGnh2wHh/bc7j9OzIwKJ+1WFA0XEWM7ykTzXe+W9qPG1xJnDH
	g7NroLQuwp46R+6hheee8ogKNmDFx2dpgc+DqjE2E6re0Em+RHickkSIj6ATAqq7V2+znVWHQxh
	Z4srfzHdO2mBMZhNZ45ER6IA8/hLj8voLG7ZpIhjebwc0YqtN1KiCq+a64oKf1ZqcrwtSqp/wGu
	4p/DLfKcW76AYTCjou5PuEeiedrYRIbXZmpzZxGDIkjYcMlb7FiKm2KO8ACaZ686s9/mji/n/0E
	uqVtc1ItZ87PD4NnXFLPuuUc5H6xMI19A1pOcCDd+rlwJx1v+zZUrXkmuL95xFvWa1BF5f3lMw2
	to9wNrPDqxm+UsFnXORjVuuFIj4HHLwOLrBc3zMwLxWr+O9J++kWhU2PdgJ9wStD4660d7uogi6
	inhruDWJd7t72cFeFaK2/3cW0VT3wrVw7UX3oRfz/ps7FksxRVtrbTeSl7ZzhIEO7/UW0dALRyB
	LNFSau+prFCV+N4QR5SA85yAbw+oxuoCkoIXQgobjmMWGlmeTA==
X-Received: by 2002:a05:600c:c10f:b0:4bb:bf7e:e264 with SMTP id 5b1f17b1804b1-4bc279e907dmr7017585e9.2.1796937475937;
        Thu, 10 Dec 2026 13:17:55 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b3a6:8700:5cbd:d9e7:e8c3:398d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27f4a35fsm15826335e9.12.2026.12.10.13.17.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:17:55 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v18 0/5] Bluetooth: Periodic advertising and PAwR over MGMT
Date: Thu, 10 Dec 2026 22:17:27 +0100
Message-ID: <20261210211733.1095214-1-rolandschober1968@gmail.com>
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

v18 of the RFC for periodic advertising and the advertiser side of
Periodic Advertising with Responses (PAwR) over MGMT.

v18 answers the review of v17. Patches 3 and 4 are changed, patch 5
in its commit message only; patches 1 and 2 are those of v17.

What I propose for the host suspend, the last open design point:

 - A suspend of the host stops every train set up over MGMT and
   removes its instance, with Advertising Removed (patch 3). Nothing
   sets it up again at resume; user space does, if it still wants the
   train. This is what happens to a BIG on master: the suspend
   disconnects it, and its periodic advertising ends with it.
 - It is the simplest of the three ways the series has tried. v16
   masked the PAwR events while suspended, which needed state kept
   over close, open and resume, and that is where its findings were.
   v17 let the train and its events go on, which Sashiko flagged
   twice (power, and the PAwR events waking the host). Stopping the
   train and keeping the instance would need a restart at resume, and
   the devices synchronised to the train lose it either way, as a new
   train has new timing. Removing the instance keeps no state over the
   suspend and needs nothing at resume.
 - The suspend uses the helper Set Low Energy off already uses
   (hci_remove_per_adv_instances_sync()), right after advertising is
   paused. If a command does not get through, the suspend stops there,
   as the other paths do.

If this is acceptable to you, I would keep the interface and the rules
of the series as they are now and only fix what review finds.

Sashiko on v17: patches 1 and 2 without findings.

 - Patch 3, Medium, "the trains go on during suspend" and patch 5,
   Medium, "the PAwR events can wake the host": changed as above.
 - Patch 3, Medium, "Set Low Energy off ignores a lost disable of a
   train and forgets the instances": right. It now stops and fails
   there, as the other paths do. A new mgmt-tester case drops the
   answer to the disable and counted the commands sent after it
   before.
 - Patch 4, Low, "Add Periodic Advertising Data is not Not Supported
   on a single advertising set": changed, with a case.
 - Patch 3, Low, "HCI_LE_PER_ADV is cleared while another train
   runs": hci_cc_le_set_per_adv_enable() counts enabled instances, as
   on master. Nothing reads HCI_LE_PER_ADV, so it is not changed.
 - Patch 3, Low, "advertising_paused is read without req_lock in the
   handlers": as Set Advertising and Add Advertising read it on master.
   The queued work checks it again under req_lock; a command which
   comes in during a short pause gets Busy and can be retried.

Each change has a mgmt-tester case which failed before it.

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
 - "hdev->adv_cmd_queued is a MGMT counter in struct hci_dev": it is
   kept there because the instance can go away while the command runs.
 - Patch 3 is large. I kept one patch so that every patch is complete
   on its own; I can split it into the train helpers, the exclusions
   and the command if you prefer.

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
 - a controller with a single advertising set (since v17);
 - setting a periodic instance up again after a suspend of the host:
   it is removed, with Advertising Removed, see above;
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

 - Set Connectable, and an expired resolvable private address, set up
   the set of cur_adv_instance again (hci_start_ext_adv_sync()), which
   can be a periodic instance whose train runs: the set is disabled
   and set up again under the train. If the controller refuses a step,
   the train runs without its set being advertised, and new devices
   cannot find it. From reading, not tested.
 - After an enable of a train which did not get through, the instance
   stays with its train counted as running; Add Extended Advertising
   Data does not enable it again. Remove Advertising and adding it
   again does.
 - Add Extended Advertising Data for a periodic instance sets its data
   when its turn comes. If the controller is closed and opened, and the
   instance added again, before that turn, the data goes to the new
   instance. From reading.
 - Add Advertising is answered before it is counted down, so an Add
   Periodic Advertising Parameters sent right on that answer may get
   Busy; the count is down once add_adv_complete() has left the
   instance as it stays. Busy can be retried.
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
 - A train is set up only while advertising is not paused. If nothing
   is advertised, a suspend does not pause advertising, so a train set
   up after the suspend has begun (by a process which is not frozen
   yet) runs until the resume and is not removed. hdev->suspended
   cannot guard it: it stays set when the controller is powered off
   while suspended and on after the resume, as hci_resume_dev() skips
   a controller which is off. From reading; the case I tried for it
   showed that flag instead.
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
the responder. The controller is built with two advertising sets, so
the periodic instance has a set of its own. Plain periodic
advertising: the train starts, its data is set and changed while it
runs, the instance is removed. PAwR: the train starts, the responder
is connected and synchronised by PAST, and the responses arrive; of 90
data requests in 8 s, 84 are answered in time and 6 are late, behind
the commands which set up and close the connection. Suspend and the
reset are tested with the emulator only.

The Bluetooth code builds with W=1 and with sparse without new
warnings, every patch builds on its own. I could not run a 32-bit
build or an LLVM build here.

The BlueZ side (doc/mgmt-protocol.rst, btmon decoding, btmgmt
commands, emulator and tests) is posted as
"[RFC PATCH BlueZ v8 00/14] Periodic advertising and PAwR over MGMT".
Its mgmt-tester cases are the ones run here, with the new cases of
v14 to v18, which will be in its next version. Its document
and its iso-tester cases still describe a BIG next to a periodic
instance; v9 of it follows when the review of this version is in.

v18:
 - A suspend of the host removes the periodic instances and their
   trains (patch 3); Set Low Energy off stops after a lost command
   (patch 3); Add Periodic Advertising Data is Not Supported on a
   single advertising set (patch 4); patch 5 says what the suspend
   does. The findings of Sashiko on v17.

v17: "[RFC PATCH v17 0/5] Bluetooth: Periodic advertising and PAwR over
MGMT"
 - Smaller: no controller with a single advertising set; no masking of
   the PAwR events while suspended (patch 5); Busy while advertising
   is paused for a suspend (patch 3).
 - The findings of Sashiko on v16 which hold: nothing more is sent
   after a command which did not get through, and an instance whose
   enable was lost stays; the data of a periodic instance is set when
   its command has its turn; Add Periodic Advertising Parameters is
   rejected on a controller powered off meanwhile (patch 3).

v16: "[RFC PATCH v16 0/5] Bluetooth: Periodic advertising and PAwR over
MGMT"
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
 include/net/bluetooth/hci_core.h |   36 +
 include/net/bluetooth/hci_sync.h |   17 +
 include/net/bluetooth/mgmt.h     |   92 +++
 net/bluetooth/hci_conn.c         |   25 +
 net/bluetooth/hci_event.c        |   98 +++
 net/bluetooth/hci_sync.c         |  284 +++++++-
 net/bluetooth/mgmt.c             | 1084 ++++++++++++++++++++++++++++--
 8 files changed, 1621 insertions(+), 74 deletions(-)

-- 
2.47.3

