Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898124;
	b=bmFDyqObgaNbWlpr20wZAmFZ0ml7p5rUBtFcxTneNRq/Cx8JU1oRcknLEXXQCzJvvFNB
	 ENQGDcCXUN5apvT3J7v6TtDf+YV2QkkVZUMm+Jc3oX5VRryqXl6Rn4X+/HGdocQgxt3I/
	 Pamv+GSINAe4TYUNypn5FnVMXt4t67J69B+mlNOnivw/d6IxPt0KAkGLqvE3P+yhu34nZ
	 ydUcdmuOZCqpdr/l23dvOH4br+NkbCKevxA/PxPVwRWjgKg7qfA4UHgpwMl3r1WE1H249
	 sRVJSYKfQvbra8yusnizcllNOF9epykAK9Gi7kpjqyMoFCTnqCrpdYoroUVihFCTVsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=P0E6lhwfIGztd3CWnszOk2FzLcVMyey3+xuW5mlaLno=;
	b=vilOGVM4bHpaRn6NTrt+v+Nef2tznoP7Q0BCCA2K6MzRRjrZZ05Q5sLo4R77rjvQpaGR
	 5MJXfyJsKLfydAqnTLlsXnCHeeO0G0zRAJzFGOcjn+GbHTsq2IPg5rlGVQ3ehDiWDSpe1
	 VKKLPWjxN5GwaSw6pN9O8rWXVRGnfJ6y8OQoqlECg0W6rynGCp3FHXJa+IBzB38VaIYms
	 O0xq/VmeQtUbZYjFAw+l2KVndQAMq7KI760dC/bIchIAQfzCCGZcNPQdXnOwXAOh03cMQ
	 y9o/8B37zv9ZDedx5m2L2BEE0Cfp/EsFBGaf1HazlYspmbrcOp483Guzlhfq467u/AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pXXm/rce";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE550606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 10:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE550606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pXXm/rce
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-490b7266f7bso213862f8f.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 02:22:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796898122; x=1797502922; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=P0E6lhwfIGztd3CWnszOk2FzLcVMyey3+xuW5mlaLno=;
        b=pXXm/rceFtzWiBW1n66eATFR3MwJGWCefo7jgEChXBmXfcmar1JUX6B79Yn451/B2x
         Dlo34k1VTFY8b+Ttw3cAKK2kpYDoOA3Wp1ndY94oaXcwDKK+jTgNQ4VMysNtxjoZ8z1C
         AK5cv75Y/DckSnLEsAKQzJw1QSHK9weaHm2XbYl/81esSCR/ZyNZfIa8Fk+wbx0n5bzm
         3dpaCwnzydZaYKLueYauAg5Zlyp788erHUxovy7iD9+JX214x7ZLoEvW49L3WFS3vcvq
         HsmHjVgLhGZHq286yr5VvPRpwiSBBXkiyvcURHTYMfGz14mc1CtpJE/cJZZHo2iQkY21
         evWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898122; x=1797502922;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P0E6lhwfIGztd3CWnszOk2FzLcVMyey3+xuW5mlaLno=;
        b=Vfpuoe8ASBXfIIkLG0TzzmtjNhBu3kaRRoslxuDVZhdSP7z9CjTnr1Ex0BzRMv55il
         Pi8s9azuzyY2YsVXGMQUWjUINSQ8cnVVSqeKYg52Thv6GebTnF6JSu9AEbE+89+aoULs
         CIpi0WvG9+oWt7MCh/2gD00axApymKYP8oju3qebZE/MKg7/ojUExUzC6UAV5lz7Pf+V
         Fr5EGnE8PrByoqlmt5iZfKXL7CVjE/OsP5SDHDarlcrMRCqgqTBtHB/JA7nDHFkeCBtJ
         yTGl7eKZbCSoAyZ8kivtNQg/Rs4mFsd96QHa0/nFQ90uBLnxIRf0qrKkwF8l12hOfcMN
         7hIg==
X-Gm-Message-State: AB4q+uE8u9/fHrOT8Mr8NabHWuOUAqEy7E+TjLp0QG2QniUxzOfMcXpG
	6IcgZ+MKdQ6vN0RcG0tgDbphkX+ZT2jgINr/bGzK4IHjMY9L+b1/PbA7nzMavgc7FyBnzQ==
X-Gm-Gg: AZFdTZeLbV1WYuen8XgqAr06Y6SxhPIDylQq4W6VGrlM3a6U6tWoTJCYXK2wxBhiPwF
	GI8WrHvKWN7mrxyRSTs49Jvj6eQ+N4dN0XUfqbgBI8OvJYoBnIy/PWZjmEIMlIdiwjArGgaT8dw
	CHyKxVFOh5doOJMOM2lroSr9B4eO9f8tXveIPkbFs2okHUSXDTceyTDHRbXZCPAPwFcIzp9FgC0
	KPdqCvi9h2aob+0XJn5PMe7nMlMODb44AJTBH9V+psoHKOnYLfC1Ced96STz7zUXwhYr9fbyTL9
	uI2uWjCYGT2Z91R3FcayIrFBBLF8wsi+SlGS9Xpc+k+t5L6HCtjqI9D0tel8prwxiGpAEkyU6id
	YcRACryNTcS8sI98SSrPG75JCDwAMU39FW/4X31/bCUV0lSg10xgv8FPCSaKMVbiuCVbbGno29o
	gS24LikwwdtpdZYmvCYAboKl1PE/q6UwuTpblIJM/OpTkY+58w7TFxqrb83tqKUjuYurMggeTzp
	yYY92JjeRHxTpiZGFyS0nyjnimlUReKkO+BFFmdynnm6PiFk5R/Y82bLomUswOcrXHn87Mbnwpn
	mpGwq+DWxQ/FH7LyrrbJxlOJG296rRs/Jv4=
X-Received: by 2002:a05:6000:200c:b0:48f:bb47:3d68 with SMTP id ffacd0b85a97d-4e18ab2b79emr4935478f8f.1.1796898121740;
        Thu, 10 Dec 2026 02:22:01 -0800 (PST)
Received: from schinder.corp.hoffmann-group.com ([2003:8:2:4::5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca6c20sm13264360f8f.6.2026.12.10.02.22.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:22:01 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v14 0/5] Bluetooth: Periodic advertising and PAwR over MGMT
Date: Thu, 10 Dec 2026 11:21:45 +0100
Message-ID: <20261210102150.609893-1-rolandschober1968@gmail.com>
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

v14 of the RFC for periodic advertising and the advertiser side of
Periodic Advertising with Responses (PAwR) over MGMT.

The design is that of v9 to v13. v14 answers the review of v13; only
patch 3 is changed.

Sashiko on v13: 4 findings, on patches 3 and 4 (2 Medium, 2 Low); none
on patches 1, 2 and 5.

 - "Set Low Energy off leaves the periodic advertising data in the
   controller": right. It forgets the instances but removes only the
   set with handle 0x00, and a new periodic instance on the same set,
   started without Add Periodic Advertising Data, sends the old data.
   Set Low Energy off now removes the instances made periodic over
   MGMT with their sets (LE Remove Advertising Set), after disabling
   their trains. A new mgmt-tester case showed only handle 0x00 being
   removed before the fix.
 - "Add Extended Advertising Data queued behind Add Periodic
   Advertising Parameters starts plain advertising if that command
   fails": right. It is now refused with Invalid Parameters at its
   turn in that case, and the instance which waited for its data is
   removed. Busy for it, as Sashiko suggested, would break the
   intended order of sending the two back to back. A new mgmt-tester
   case, in which the emulator does not answer LE Set Periodic
   Advertising Parameters, showed the Success before the fix.
 - "READ_ONCE(conn->state) has no matching WRITE_ONCE()":
   hci_le_create_conn_sync() now sets the state with WRITE_ONCE().
   From reading.
 - "hci_cc_le_set_per_adv_enable() clears HCI_LE_PER_ADV while a
   second train runs", since patch 3 disables a train after its set:
   right, but nothing reads the flag. Not changed.

Before sending, I ran Sashiko locally on patch 3 (with another model
than sashiko.dev). Besides the sign-off, added before sending, and the
train without data (the run saw patch 3 only), it raised points
answered below, and one more: after a failed enable of the train, the
disable is sent also when the enable timed out. That is on purpose:
the controller may have enabled the train all the same.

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
   parameters and data, without a train. A new instance on that set
   which is made periodic gets new parameters, but sends the old data
   until Add Periodic Advertising Data is used. From reading, not
   tested.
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

With the BlueZ emulator: the BlueZ series has 86 mgmt-tester and 2
iso-tester cases for the series. mgmt-tester passes 616 of 616. The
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
Its mgmt-tester cases are the ones run here, with the two new cases
of v14, which will be in its next version. Its document
and its iso-tester cases still describe a BIG next to a periodic
instance; v9 of it, with the limits of v9 and v10 in the document and
two iso-tester cases for the exclusion, follows when the review of
this version is in.

v14:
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

 include/net/bluetooth/hci.h      |  59 ++
 include/net/bluetooth/hci_core.h |  55 ++
 include/net/bluetooth/hci_sync.h |  17 +
 include/net/bluetooth/mgmt.h     |  92 +++
 net/bluetooth/hci_conn.c         |  25 +
 net/bluetooth/hci_event.c        |  98 ++++
 net/bluetooth/hci_sync.c         | 372 +++++++++++-
 net/bluetooth/mgmt.c             | 966 ++++++++++++++++++++++++++++++-
 8 files changed, 1651 insertions(+), 33 deletions(-)

-- 
2.47.3

