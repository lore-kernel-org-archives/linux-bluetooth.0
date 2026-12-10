Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902922;
	b=ktYq6gByqOR6xYTLWUVgy9RWvR0fDASvP7GnlUP+TXze3x8nscfpSysMGwAsBWd7qHIG
	 6d+nt03lgdOQaJONqZOExDFp1NOe2OpsqHiVMFBUWrgW8+2cMa2eq0dgzyGJOVLrK+H7X
	 Yq1fwK/mcS4pMFZ3s6kRQ3NiWvoI69uKt+nTiHL76kFGxmYpf0tIFJ/2+A559BSvjWfZW
	 aDFzjG0nOw2zwWND1ZZ9Yftgr5FkdnRdxD5LEjTVKunayKLOFoXYze3dmDPpk2qP6i143
	 tskg39rtREBjeDpL25dehwrkx7tx3sQNl3UMvQJv6l4lkWde7Y7Y1wv+waa5qL2YaWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=FmXvyCTPeq8GwcZn1jIs8G6mQU3Vz4A1UzGxWkHJyeA=;
	b=W7EMwqjY/8FXO8ur+V2EBQs7/CicRyzAeEcwWTnz99TSpie4qQHeOhe6PyIwvv3LT5mX
	 mIOMj5bHr40dA3FLJV6R5/wAcWAflC80WgIXK1/5YeLnca4Kwe30UYTHCjDdFbjAT1Ggq
	 YLaj1kicZuIwOq3nCpZpecRUpWbhqbjMt2QcdBThzS5Q/lBA/m3mGTJA0G/MaK4zIBSwi
	 8Yy4HmPVIEMWVNXy9aFlI9sxTALSRpMJkGV7NXEkaow+f1X74WdtW88oe2LVIKPO1QDnP
	 EyS53gi75d5QmsYdrAE+21W+7Hbu/RTk+lfOiosHDurFbjSnBPoVdEJMsOhahJL/CEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HU5PKhbS;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EE08606A33E
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 11:42:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EE08606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HU5PKhbS
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb6756bb1cso1721075e9.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 03:42:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796902919; x=1797507719; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FmXvyCTPeq8GwcZn1jIs8G6mQU3Vz4A1UzGxWkHJyeA=;
        b=HU5PKhbSI0B0jh+ltWAmS9JY8K9BEbFDc1nPWiRf5SFG9KfvaWMjYUeMwja4AH5HhJ
         RYQkwqTu7z0fiYFYq6pB2J/3OeCSIO++E2C+EPl7VDdaJRdPV/ZrY4HxtAgyyw3kBfTD
         mzMmZAImtKcZHRvYu3wQ64uuJXtmdwoy4szldLoE8ytFtH6nkkWTqwWwGKY4097WfSrM
         KP3A3Y0/25wN6AXnHyVOzEnRod9jkuF4NkuG2VJ6tUdG32CZuTRoh0dCAPXTRZZtoLrP
         mAzxp7i+Q09XxWwKrrpizvroZP3wDjaIgKpUlyDLq8cPJZoqlnS6TskgNle4crLs2wAo
         Kq0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796902919; x=1797507719;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FmXvyCTPeq8GwcZn1jIs8G6mQU3Vz4A1UzGxWkHJyeA=;
        b=anY7pzB12OtBwIvzVcqYaq/8QrAtfKPLR0pe/Vh8b0zQWnlPSQ1if6kDs9j6IX4E2v
         MVAfgTQL9t8bOvoj1nkhKBongUM4k28Wb0mXurry2Dglmu1mxtrFhUD6LuWJ0CvFy4jv
         58wQezVl8VGUPtPkdHU5SfqcJau8b5ZFxmTSb4Fair5x6Hbdma2TqzVQWJw7u685maGX
         q5ivrz8XJKZAkxcOQ0NEKnsbBeAmmkx9oSgbMPFy8lKWcLX0AjP1PtpsShINocWBCc3J
         qYrtTgCDwGv0OUSGiABs6I2UhbD/ZgIKn4vEGuWA9NAOowZxrpQuAHHaOEvvnMf6dhQ+
         2JCA==
X-Gm-Message-State: APuU4Z8i4vwsm5tHZCfQ2zgGv25hmeEPVQvT+ZQ2WRT0RzqnWRH5P3jj
	NRNsGAVVH7r/JiJPfowNVesiinbDLRvhMn+Q8Mw3428HUjk7bWgnkZbOETnAfTd6iS16fA==
X-Gm-Gg: AZFdTZdp3wnHi4qPH2DBPwVjOqTMUMpEvKabz26cPY2ErxLAcekYjISObt7bbAfzwxX
	58JriDH9US8+YXeuRanuduWzwk6QCa4SdBIAqv8Hw1Nwm0LLo6Ny/8xTF4s9l8kzX7jughQa6eE
	PMHY0moKbhf017PrBm2tBXVi/I3Mdo/BaddmbBS38/y+ZXAQgYKIRDSapz0EXAaKrz0KrcqqgJk
	q+NHQsRF/6LrksE+jecPsrdFIpenQBe4r9utOQyMlwfqDFQai81HgNJN2hgyVqHlBo9HYN4hgxn
	oSIByWOd29Twc1LKn3n00OZNCSFQt/WoJe62TZrUC6nkfczIxu+Tk9OHmDUxwQnPqz6x5reZ+r3
	g4LF7NUUmNtiNti3mDUHCtSOXjk1ZVYniPtZ9KK4wlfMPbfP/J2ffuvtlBKgb4tJRRgS7qdQ154
	zNwm3GBYk/CQUr4yCubm4an7kJO29ZsUQSoiIqtd5E04Kc6ukVqqzuoPYZl11/+zIU3TVCjhVGQ
	lQF3zgrSWL33vqS9KmYmkkMPwszVPfaPCNtpUnVqNmyQLJVtbBprmsc0n8eDugHqfYkm0xKnh73
	qZL8A7R+dQ2rimhXvEDc0+CCNkZHqQU8dGA=
X-Received: by 2002:a05:600c:870b:b0:4bb:6c01:de9c with SMTP id 5b1f17b1804b1-4bc11eec37dmr67084915e9.2.1796902918599;
        Thu, 10 Dec 2026 03:41:58 -0800 (PST)
Received: from schinder.corp.hoffmann-group.com ([2003:8:2:4::5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4b6dcbsm53899135e9.6.2026.12.10.03.41.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:41:58 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v15 0/5] Bluetooth: Periodic advertising and PAwR over MGMT
Date: Thu, 10 Dec 2026 12:41:40 +0100
Message-ID: <20261210114145.656249-1-rolandschober1968@gmail.com>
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

v15 of the RFC for periodic advertising and the advertiser side of
Periodic Advertising with Responses (PAwR) over MGMT.

The design is that of v9 to v14. v15 answers the review of v14; only
patch 3 is changed.

Sashiko on v14: 3 findings, on patches 3 and 4 (all Medium); none on
patches 1, 2 and 5.

 - "The check of Add Extended Advertising Data behind a failed Add
   Periodic Advertising Parameters passes if that command is sent
   again": right. The queue takes the entry off its list before the
   entry takes hdev->lock, and in between a second Add Periodic
   Advertising Parameters is accepted and marks the instance, which the
   check counted as periodic. The check now looks at the parameters
   only. From reading: the window is too short for a test.
 - "Add Periodic Advertising Data on an instance which waits for its
   data, then a failed Add Extended Advertising Data, leaves the
   periodic advertising data in the controller" (patch 4): right, and
   it was among the known limits of v14. Add Extended Advertising Data
   which cannot start a periodic instance now removes its advertising
   set with it, as Set Low Energy off does since v14. A new
   mgmt-tester case, in which the emulator refuses LE Set Periodic
   Advertising Enable, showed no LE Remove Advertising Set before the
   fix.
 - "Add Extended Advertising Data copies its data into the instance
   before it is queued": it does, as on master. Behind a queued Add
   Periodic Advertising Parameters that command then sets up the set
   with that data, and if the controller refuses the data, that
   command fails with the error of the controller and the data command
   with Invalid Parameters. If the data command cannot be queued (no
   memory), a periodic instance keeps the data until the next Add
   Extended Advertising Data. Busy would break sending the two back to
   back, and copying the data only at its turn changes the path of
   every instance. Not changed.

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
 - "After a failed enable of a train, the disable is sent also when
   the enable timed out": on purpose, the controller may have enabled
   the train all the same.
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

With the BlueZ emulator: the BlueZ series has 87 mgmt-tester and 2
iso-tester cases for the series. mgmt-tester passes 617 of 617. The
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
v14 and v15, which will be in its next version. Its document
and its iso-tester cases still describe a BIG next to a periodic
instance; v9 of it, with the limits of v9 and v10 in the document and
two iso-tester cases for the exclusion, follows when the review of
this version is in.

v15:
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
 include/net/bluetooth/hci_sync.h |   17 +
 include/net/bluetooth/mgmt.h     |   92 +++
 net/bluetooth/hci_conn.c         |   25 +
 net/bluetooth/hci_event.c        |   98 +++
 net/bluetooth/hci_sync.c         |  372 ++++++++++-
 net/bluetooth/mgmt.c             | 1003 +++++++++++++++++++++++++++++-
 8 files changed, 1684 insertions(+), 37 deletions(-)

-- 
2.47.3

