Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922985;
	b=zm30p8PSski4YuaJHBExXckqfMoA+JqR25tA8WJOpB8hIk3dj1LcZD+NyyaZoJ3W02XL
	 y0S4BZtFLFbH9CqqxpgUJE+6QW8H2CkcryUcCvqPwrZlEoaJAjyogMoUBUHH4qMx6QuEu
	 U+Eydqlm9xO6iRaqKCOPXmxonG3A53WeVzuoJbRIoznOzQnmu2UMdOtjzkTP7d/tmbI7l
	 9l1wAK9ie8KOggnf1275uy0Mng22Yb4ekUo8XGdi9RLHNDQwcK9+PBYXJ7ptXeAzajZm+
	 NOsqPF7F5WB76v/PvXq9aXivSAlcAMTILct5CVLfJGEkXk1aIzM8RweXZIncE3DolPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=3IxMSee8r1CyxBxER/H/UmQTFGvynaI89S8EL4urZCA=;
	b=NiaCocsF/Vo9l3goTxMTVJzck5Tg/RtXmAgdvq6X4zDXn6GDL+ci5qOBOqqXipyzefnC
	 oz6u2f3NS3L5maliORnS73FbLnj2rZ5C78foce1MG4lSZh9YPIOU3+SxY8O9qkem69PnS
	 0Kl3OSskEs9/D8SdyjGMoCVtxju4P8uq2sJ34tua7oldnXoUCwP5xM306uVUJup7FOiSF
	 7naTesid1O9PMO3f+qJ6V8dom+pDerq0FQtv+ta9GZl7I5ZNPOxJTqSdOm5OXAY6CuCZe
	 ZdlSiIFTl0L+PzhT0Dut7LvCbGYdd8d+xgdlw20Lv/jrddT3ukTkWp8Z1EM9c+MgYMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E91ho8re;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71F99606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 17:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71F99606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E91ho8re
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48df4f7ccf4so142905f8f.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 09:16:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796922983; x=1797527783; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3IxMSee8r1CyxBxER/H/UmQTFGvynaI89S8EL4urZCA=;
        b=E91ho8reWXbKuK9JfWt3gRgSN4zge0m0yVt4BOWFN7l3Z5iPmsvlSYUlv8a79GRZ5a
         mjhXEdZgXrsjSmwe2mJXmE1nRJhFg8gyxfqt4uoogNc+Gf8N0kCT/Fm1zxI8Ln8v0eOO
         fhDVurns087FaO12gNV92Wvmii5yYCRN2CWkUwh/BBqDj95z47HU/zmUuPOj6U8tFjvD
         j+bzOJdFwrvrC/mo7StT7XSYoQT5l5PIGLEb5eU0b2eXI1jcKq/90DcKYQP4A3bWK4GK
         HwYi21uiT+liZZweN/gylW9Ok2ZQCmSMXKfxbsVRynzlvEuqIoEO3pbE3LJDh2kO+E9p
         SjPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922983; x=1797527783;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3IxMSee8r1CyxBxER/H/UmQTFGvynaI89S8EL4urZCA=;
        b=jXx/iZ2gmLI1KULzejSWr7OqVCana/45qDpmlOWbH/JAi741YDSXae/+V1suzpE5Ih
         9pQ0FHizCrEZAKhLH/UmFHQwMm7dv2uoj0FQTbdKQIFUmsxO1hR2T+yRsjJRiJydwvnH
         RqxmWF2M3NKG99Sh+zGuFPbhTMLbC5LfAHKHHnlodsxufOqYY1fcQHmvFFHxn1AM7vvp
         MajIG9JLJCzAWVhw527qnBOGrf1h2AscMfx9WK0FcNyqLyXDo+evvoaviPsIibx10otB
         5imEqFEdDXS86qbkhXZYXMhkHDuj+6M3nKUEqumo7/7mV0QTHxOufnGidJcvTa5r0Y9d
         Y9Jw==
X-Gm-Message-State: AB4q+uE1SuDRYUdDEobzvYgRRLnfi5jR0MXhSUVyRb+dlYftjgo5ASJ0
	OkzMMLfSLfSXJ/LS/TQMnwcAhiIWHe+GexoHYcv4eoRwY6FexrlfH9oKK1B/Br9S
X-Gm-Gg: AZFdTZcqXxorkd54TT0+pptVNTKWfshVeLfYb8S8F1KEJGxF0hou8nQIQDcXA0LJL5s
	2+J9gUsoxGyqxCcBZ2VBOt0lO6KOhmr31cegf1J5QnUbWWSgT17b1ul0vnH2bGA4E1szIRZ48Ez
	hQjAK3GwAA1uqJ1M2I7gdxXICRFxqxfWmH327RfRdYRzygUIX6rG4LnY8Z8aO+acewVdLbixVYC
	CtntXlhz0sYPgRW0LQlAI+mOJGaCh0Tl6DvxYdz/T/saWebqxYg+KJ30RvKhwkaetHoBmglgAoP
	D34HmeSq4YIHd52NgZ0SY21Xn/s3IoCe+2IDQ8GyLt9rUGDq/bes4CLroR4Fgr332HRGh4enH5P
	v4+lnC1l4xXjCGKCIpk4PPmifZxc8Fs6sMxeQPh21YnMCwBOoyqQjyLgSj7iDIJ6DT/ApzVNDz9
	aKVDRGWcdmcl3+tNOz/2PgbKH33beuWsAPv6mSIbMB2rQDPXYv3BK2/EhPXhTJf+FQolS3oP1ws
	JOJ65/81BZeB3FCtqaHJu1dAmckrYrckdEKVFN3HwIqVzzMXKn1lNLSAMbQe8ORHsoygPRcJcI/
	3ssqRlDa1P0oZtL5rkX7w46Z1QXFdMItRQfxdkaVWNYn8zJNOFf9pj3LUMkVKXXoDzI9lMQp
X-Received: by 2002:a05:6000:2513:b0:4dc:87ee:3565 with SMTP id ffacd0b85a97d-4e0f84239a5mr9768268f8f.6.1796922982329;
        Thu, 10 Dec 2026 09:16:22 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b3a6:8700:5cbd:d9e7:e8c3:398d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029006aa2sm14561382f8f.37.2026.12.10.09.16.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:16:21 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v17 0/5] Bluetooth: Periodic advertising and PAwR over MGMT
Date: Thu, 10 Dec 2026 18:15:49 +0100
Message-ID: <20261210171554.995660-1-rolandschober1968@gmail.com>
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

v17 of the RFC for periodic advertising and the advertiser side of
Periodic Advertising with Responses (PAwR) over MGMT.

v17 answers the review of v16 by making the series smaller. Patches 3
and 5 are changed; patches 1, 2 and 4 are those of v16.

 - A controller with a single advertising set is not supported: Add
   Periodic Advertising Parameters is refused with Not Supported.
   There, instance 1 shares the set with handle 0x00 with global and
   directed advertising, which set it up for themselves whenever they
   need it. Each guard against that opened a new window, and most
   findings of the last rounds were there. The guards are removed;
   Set Advertising, Set Connectable, directed advertising and
   set_advertising_complete() are as on master.
 - The PAwR events are no longer masked while the host is suspended
   (patch 5). The train goes on, as periodic advertising does on
   master, and so do its events; subevents which get no data in time
   are sent without data. Masking them, or stopping the train, would
   be a follow-up if you want one; the masking was where the findings
   on patch 5 were, all about close, open and resume around it.
 - Add Periodic Advertising Parameters, and Add Extended Advertising
   Data for a periodic instance, are Busy while advertising is paused
   for a suspend, so a train is not set up or started in that window.

Sashiko on v16: patches 1, 2 and 4 without findings; patch 5 three
Medium, all on the suspend masking, which is gone; patch 3 eight
Medium:

 - "Set Advertising on, or off, while advertising is paused leaves
   HCI_ADVERTISING and the paused instances wrong" (two findings):
   they were about the change of v16 to set_advertising_complete(),
   which is reverted; it is as on master again.
 - "Set Low Energy off and on while paused lets global advertising
   take the set of a periodic instance" and "a race between Set
   Advertising and Add Periodic Advertising Parameters on handle
   0x00": single set only, not supported any more.
 - "Cleanup commands after a cancelled enable may get the answers of
   the cancelled command": right; hci_cmd_sync_complete() completes
   whatever request is pending. Nothing more is sent after a command
   which did not get through, for a timeout, power off, suspend or a
   controller which goes away. If that command was the enable of the
   train, the train may run: it is counted as running, Add Extended
   Advertising Data fails, and the instance stays, so that Remove
   Advertising, power off or Set Low Energy off disable the train
   (power off fails while a set has a train, as the controller
   refuses LE Clear Advertising Sets). A new mgmt-tester case sends
   Set Powered off while the kernel waits for the enable.
 - "Add Extended Advertising Data behind Add Periodic Advertising
   Parameters has its data uploaded by the parameters command": right,
   hci_setup_ext_adv_instance_sync() sends the data of the instance.
   For a periodic instance the data is now set in the instance when
   the command has its turn. A new case, where the controller refuses
   the data, showed the parameters command failing with No Resources
   and the data command with Invalid Parameters before.
 - "Add Periodic Advertising Parameters runs on a controller powered
   off meanwhile": right, closing does not clear the queue. It is now
   rejected then and sends nothing; a new case queues it behind Set
   Powered off and got Invalid Parameters before.
 - "Set Connectable or an expired RPA restarts cur_adv_instance, which
   can be the periodic instance, and sets its set up again while the
   train runs": not changed in v17, see the known limits.

Each fix above has a mgmt-tester case which failed before it, as do
the Not Supported and Busy rules. A review of the v17 changes found
two more, fixed from reading: Add Extended Advertising Data which is
Busy because advertising was paused after it was queued now also
removes the set of the instance, and a kept instance does not send
Advertising Added a second time.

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
 - a controller with a single advertising set, and masking the PAwR
   events or stopping the train while the host is suspended, see
   above;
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
 - MGMT_REVISION is not changed.

Patch 2 changes add_adv_complete() for every instance, not only for
periodic ones; it has no Fixes tag and can be sent on its own if you
prefer that. The fix I sent on its own after v1 ("Bluetooth:
hci_sync: Disable PA before removing an advertising set") can still
be dropped: patch 3 disables a train of MGMT before its set is
removed, and the power off with a BIG is what the separate patch
will be about.

Tested in two ways.

With the BlueZ emulator: the BlueZ series has 89 mgmt-tester and 2
iso-tester cases for the series. mgmt-tester passes 619 of 619. The
other testers pass: iso 215, l2cap 154, sco 30, ioctl 28, rfcomm 13,
mesh 10, 6lowpan 9, smp 8, userchan 4, bnep 1. No KASAN or lockdep
reports.

With a real controller, in QEMU: the Nordic SoftDevice Controller on a
simulated nRF52 (BabbleSim), with Zephyr's periodic_sync_rsp sample as
the responder. The controller is built with two advertising sets, so
the periodic instance has a set of its own. Plain periodic
advertising: the train starts, its data is set and changed while it
runs, the instance is removed. PAwR: the train starts, the responder
is connected and synchronised by PAST, and the responses arrive; of 89
data requests in 8 s, 84 are answered in time and 5 are late, behind
the commands which set up and close the connection. Suspend and the
reset are tested with the emulator only.

The Bluetooth code builds with W=1 and with sparse without new
warnings, every patch builds on its own. I could not run a 32-bit
build or an LLVM build here.

The BlueZ side (doc/mgmt-protocol.rst, btmon decoding, btmgmt
commands, emulator and tests) is posted as
"[RFC PATCH BlueZ v8 00/14] Periodic advertising and PAwR over MGMT".
Its mgmt-tester cases are the ones run here, with the new cases of
v14 to v17, which will be in its next version. Its document
and its iso-tester cases still describe a BIG next to a periodic
instance; v9 of it follows when the review of this version is in.

v17:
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
 net/bluetooth/hci_sync.c         |  275 +++++++-
 net/bluetooth/mgmt.c             | 1083 ++++++++++++++++++++++++++++--
 8 files changed, 1610 insertions(+), 75 deletions(-)

-- 
2.47.3

