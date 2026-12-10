Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890350;
	b=ZVnUfP78Zq8lr/rEgUtIvN1dbpKMg4IzOXtk6UWKJBHKSUv9LKwvlzSabcRfM3pQI40e
	 vXRBBgk9Nq00/r8z/q9/yJ9OqZbdFwhAALVurFPkQ0GTgn7jRXfT4BjCvfQgVDMz0BZYq
	 zED5c/5QG3MOTF1AV1JMM7Vru4iVkFLR1qrM6TMaZ/A23A8gC3mni0CyT3jNOczJwYD9f
	 mI80Hi+Kik9tWnCf38BTnNMnZZH3ris/emHnTTP28GlyGuaiOBJI+JOIQc8il/745EGxc
	 qNOxwcfessavaUnXL3ajyw7acY1cSuNXsTDVeRG2BI49q5l/+SnoBAZIfoNwbk0TwEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890350;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=8M7plmFzrXqCl8WCMVG14wozViFNsEEPNndqaocvfdw=;
	b=Xk2ccIMtScNOU6ZmHvI9uY/MzphCLtsVxo3T+KwpTabCg81JjkPN93RTEU2LHSE6D1kb
	 VGyjYiIFqkN4RXOKbNE4GXV3a0QDH0gVoTOXVmSElUEosQjToJ+nLjr/FSf9/YOMjKdhZ
	 w0mLjZOt9rTskf2kFVMsYVWiSJYibZ6sQ0fCsZ012aCrRBBFfXwV1z+D5sZ+RGfB2KwnG
	 ZHNJeSZrAqFShfseM+2ll6C9s3hYzRpBf/iUfB2X/wxyPCHHpiRlBWcFit8az1JPnVc6X
	 N+JvVcNHogk6mMDZBLjgIn0xQxYIH8G5AVqiAu9SJO8wMaIAUq8GOY5GbXaLH8RbDkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A2qGybO1;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60B95606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:12:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60B95606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A2qGybO1
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb995ade6cso1925435e9.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 00:12:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796890349; x=1797495149; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8M7plmFzrXqCl8WCMVG14wozViFNsEEPNndqaocvfdw=;
        b=A2qGybO1VsXFviYg0p9hb7ukN7nKJKvsvLbBXCSsQ+g+JvJKX/o/7QM5SLLqfe95Ad
         dNhGz/34mk+oEeUOYk7BcRkc2MXOb71GytkqUT+CfdaH/YSBXYHbuz9c5SrRV0YBF9Iw
         X2Bvl1dK2hbTiREsL4x4FHR1c5ZcAzi/j1Up+FDNy/hnwY6R33ZXRDleoNUAA8bp7NLx
         nSiIi0aYCs503s/M82EhwEYR7h7Rqy7bIZDidwQUp5ZBccPaWYWro4ppGpB1IhM8yPTQ
         tLtCqfsgvMwlqKpUp7hS/MW1XN09UMkFmWq+Hn1Nlry5KVOgkEPNaYKX1OC5G4XW1Qku
         j7Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890349; x=1797495149;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8M7plmFzrXqCl8WCMVG14wozViFNsEEPNndqaocvfdw=;
        b=pnkqgSRWZFcoMOfu3WR/8kSdIZ06NK5Qb0v+Clny9hDc4c1YYVVeh2DT5rqio55UDW
         NfnfF5Zm4bw94Gk5lbDkb9RfilrpGJ59DchB4eXHXzAkK6oFSB2ZljJFoJdK4UcFdhtk
         aOEx+tC6UsR23J3iYYRmTO3dB+e0PZgh6KEezWjrNmiMDKkvUaqE1TiWiBV/k36gHvdb
         RPJJqikZ3xkDZUTcyFeyf9g+AuVgiCCqU64Zo/fYpQx2DlcF8r8w1ywL1Pyn/M3hOsGf
         LmNPDQAqGiq4HxHNXZhmob6xDSlCSw+SdHUBWcT3mR6plsf0z9WhAkRJkb2zbR7+rsn/
         zSAg==
X-Gm-Message-State: APuU4Z8v4S/jVsQXcEMUmnZKvC7298Yx6SeOVCDoHdhXEDPWgYutZ6hh
	yXQKeb6P6Kd+gRgUIcZhbgielBdrZW/cBqYsy1gRB+ol0ZIaH56bCEBxveNElJQu+Aakbg==
X-Gm-Gg: AZFdTZfnyIhddY7WVySnsCENEU0XMZRzPRy8cYkXW6F2BbnBJj5LgZm6MFLSdp7rT6C
	05zqBgNHvqY7lRLXyA7ywzOSAu7Qeu6jzTRby81chanQt4ZClOvdGZyppqJdLhxfhRHkbx9LN3y
	2/ea2RO46L8zuJaZy2xz4QUx2VHY+fQSQiCivPBxx91nFaE1qnVq0eGV4bQmn6MMDMNOUe6eG/T
	HszOnvG8FsXrXVMS8mhBAzZzYtD4h62XN78hQOtnPrR/wSSwIUvpTej+db/1zy25BhX2jrKTm+t
	MZKVMJ0ZjS/Ien1vjrTLdgw0+mmy6fBHlwbY1vElIeI/UUHo4ICvtj8pYX1mdlGiCfiVYVvpuY3
	KbVc6Iz5n4EHHVZOm8qheHjnTIvIULVduZ3psn0GrD/KWJIzqs48Htev4C286u42Cp3B1p1vHru
	WUjnzX4drQ3VR5mMcD+G9PnCdMpeGJgCVPjhnrqqEObEQNRCP34DLiPBGfsCZH1HFlyJ6Tjx+pu
	p2JtK9t1xGjcWaIUh+hpqOmJwldTIzi6o/RHwndX3ill5Y5Qr0R3+kzJlqSLzMKKUVo24k2qpAQ
	bGFncrXa3dGOuqWzbLVYhhN6/EjXqgTqO43C
X-Received: by 2002:a05:600c:a211:b0:4bb:b39d:d447 with SMTP id 5b1f17b1804b1-4bc11ef00camr42700895e9.1.1796890348292;
        Thu, 10 Dec 2026 00:12:28 -0800 (PST)
Received: from schinder.corp.hoffmann-group.com ([2003:8:2:4::5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aaf2cbasm30023215e9.4.2026.12.10.00.12.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:12:27 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v12 0/5] Bluetooth: Periodic advertising and PAwR over MGMT
Date: Thu, 10 Dec 2026 09:12:10 +0100
Message-ID: <20261210081215.472994-1-rolandschober1968@gmail.com>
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

v12 of the RFC for periodic advertising and the advertiser side of
Periodic Advertising with Responses (PAwR) over MGMT.

The design is that of v9 to v11. v12 answers the review of v11, and is
rebased on the current bluetooth-next.

Sashiko on v11: 3 findings (Medium), all on patch 3; none on patches 1,
2, 4 and 5.

 - "Add Advertising refuses an instance marked after it left the queue,
   and add_adv_complete() then removes the instance under the queued
   Add Periodic Advertising Parameters": right, and caused by my v11
   change for the same window. The window is closed instead: Add
   Advertising is counted on its instance from the moment it is queued
   until it is answered or cancelled and add_adv_complete() has left
   the instance as it stays (adv_info.adv_cmd_queued, under
   hdev->lock), and Add Periodic Advertising Parameters is Busy while
   the count is not 0. add_advertising_sync() is that of master again.
   The queue is still searched, for Add Extended Advertising Parameters
   and Data, and for an Add Advertising queued for an instance of the
   same number which was removed since. The window lies between the
   dequeue and the lock in the worker of the queue; I found no way to
   stage it in mgmt-tester, so this is from reading. The three cases
   with a command queued ahead pass.
 - "The cleanup after a failed enable of the train sends a second
   command after a lost one": right; if the PA disable does not get
   through, the set is not disabled either, as the rollback of the
   command does. After a single lost command on a controller which is
   only slow, the set then stays enabled without an instance. From
   reading.
 - "per_adv_params_valid() refuses PAwR without response slots": not
   changed. In Core 6.3 Vol 4 Part E 7.8.61, Num_Response_Slots,
   Response_Slot_Delay and Response_Slot_Spacing have no value 0x00;
   "Periodic Advertising without responses" for 0x00 is only in the LE
   Periodic Advertising Sync Established event (7.7.65.14), on the side
   of a scanner. A comment in the code says so.

Before sending, I ran Sashiko locally on patch 3 of v12, the only one
changed (with another model than sashiko.dev). Besides the missing
sign-off, added before sending, and points answered below
(MGMT_REVISION, the walk of the queue), it found:

 - "The train has no data, and nothing sends subevent data": patches 4
   and 5 do; the run saw patch 3 only.
 - "The commit message is long and hard to parse": three paragraphs of
   patch 3 are rewrapped; the content is the same.
 - "A train may go on after its instance is dropped, if the enable
   and the disable of the train are both lost": right, and so in v11
   already; see the known limits.

What a review may raise again, and why it is not changed:

 - "PAwR without response slots is valid": see above.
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
 - The count of Add Advertising goes with its instance. If the
   controller ends the instance by itself (Advertising Set Terminated
   with an error) while the command has left the queue, and an
   instance of the same number is added again before it runs, Add
   Periodic Advertising Parameters is not refused for the new one. The
   periodic command then finds its mark gone and fails with Invalid
   Parameters. From reading.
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
synchronised by PAST, and the responses arrive; of 92 data requests
in 8 s, 87 are answered in time and 5 are late, behind the commands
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

v12:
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
 net/bluetooth/mgmt.c             | 925 ++++++++++++++++++++++++++++++-
 8 files changed, 1580 insertions(+), 30 deletions(-)

-- 
2.47.3

