Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820971;
	b=zyG9P7nlr/LZ9HTI5onWxZCxJudba0GwMOJNQzVnqMQhA+3Dmr6+xjjjw9SsdDqlYzca
	 2VcmFlKEw44bTJkbaPw6TejsKzSi6I4lrocRrBGFi74w1H6YbnNN/Ldb20Y4OE023AajJ
	 RXnQNB8aZUBJ100S6SXpW8MNDxqpCvjxg+qmlmHW3gHQ17yI2kPwcusFaDo1NsRtsOIyc
	 fwMSqPwQqMJ/A5pHO9QX7cYz8K9jbH/gVKAqYx7zdEFd4tewkW2Vr1FQAlEbgcn9UO3W4
	 cx+9dUoVxAOmGq1B1mpHby1iaGoAjHbfpouGFbU7iOOQONVPzjhHt2tarMbwm0dYoDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+VemX+cYYUWMWABFK6wUktFebS+YNSV4CRVt21NOuZs=;
	b=r4DcogydSjjt6Y56omzNd8jnTOOGY/Q6wqjgRyXveZ/mjyVIWczwgDrtKv5gMHCD3AsE
	 YdF6fc3XQJ7ZvIEVhKj8VhAQR3zngvt/kXZH1VD0AjsI4bsQQiiiG/YHwL8Agr7ozr6UZ
	 j72T6ai4wEaY7Y3X/01IXPdpAJDT8hO2I7DwPQ8xHjkpbCcFoGYJYIesLKduWQFZT6ve6
	 edxdYWm9B6F76D0iQjqlipup0xvO6J9aGrbzXAJyqRep/RD8u+X5FRDwRZddeonJrntKQ
	 /0BK7fPmpjXzlqvmYubJ6Mm6hQ38M6aD9vWmELrjjTNr9qF00OX+oVYEzsSI8QVtKxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="SRre/FOC";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33385606A330
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 12:56:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33385606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SRre/FOC
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb5e3cbf45so1205605e9.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 04:56:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796820969; x=1797425769; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+VemX+cYYUWMWABFK6wUktFebS+YNSV4CRVt21NOuZs=;
        b=SRre/FOCn1sU1BfEPbngHHjjJM07rs8M35Yzuhv5T+EAFkw76feK7UgxqZNikSbKfu
         9I0+XXUPGU9JDJS1h86TmvGgE+9MSFrae5KjurJ8WH6WxGO2kFgIz2CYpczmke46qjFT
         XxltQ+waJYoXVRXVJms07sry3/cNgFsZVbffDNofSIPuaTao9U2gqkXWPA0oTW/tsF6w
         RU4O0kG4FR+6w1dOSU7vX2dYRtwXEFU75m+mWP46J8iFleRZ1O8/+mDtnKoMfRJ5MxAo
         kzwrnF0uFra/uKbuEqMLJWbua7JlInfdluBobw+YI+nnnSJcSIBxCbSUVpO7AvtaRoXd
         iERQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820969; x=1797425769;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+VemX+cYYUWMWABFK6wUktFebS+YNSV4CRVt21NOuZs=;
        b=kvyE3o9yaphRPpIQqRUynoivD9bPwsDwQ/RzrvNQpA5Wk4CenXJRiGwoJHE4NgjvSM
         nAYzcnflpwWd2ZBeR0A0NPL77PJyciqeyOlQRLiky4MYtcd/OLsfZhi6mojv2ACJqtum
         E2YrOl+2J9f7/rI1KGKb817BRnWx0LItkO1fZevuuL4Xa3htDsntvyQlTo8h3kNPz8qU
         G3aC4bPsFDpbsu9sZ7dnWf78r2F4qd9n9+3n/m7bDWIbLALUNalRhDdiGd/OMLjWJyHg
         dZXSa+xij9lKVjoXaVRnntNHoWqDcI3ZFRWGwXBLWz98lVVwqBZ55VCwC75fdA+DrMRy
         dIvQ==
X-Gm-Message-State: AB4q+uGQIHV7uEI+dckOQC+kfV2mynTrat5Q/dNfj9tlb5qL5i/rH5UA
	hQtxGUHwj+ja6YXLjNbOnIjr5E6YXweESGULBnmtxV8qd3ToTgUY4r2u6Nj9xIDT
X-Gm-Gg: AZFdTZcXTJqF0uhmXNTopg3EYAXdzIUDgP3Mq9msq5XO2PopxtZI+JmA35MJJ/vcixW
	rPqvrkcypIzq+uMCCh89JOiXPoKP/vEazJ74hBn+M8f7OJMoskUPIHk6HbyhRz5OTY26Wr+bh3R
	5zIHl09V/ZMKIcLFevRL6X9Le3+BxH2uJzVAA62msourU10BqjYCJNmj2gjCtIVnpW0uNH9Z0tm
	uscfTk+FbaLJn87o1TrxLMa7Ct/zgHub/IVXG3KyH2cYvED5/X4Z6cv92Fp5356chnzI6WXwEtG
	N83224HKC1L9ecj2OErwWMNsO9d7RKxc8W8bdWOfj7z8d7mtqgMUNMAvKEAQR5UBTze9o/0yGpO
	lj32llmSdIPoZn0FpiVV4fZjN38Dp1Ral++4M0fu5Z3Ts93SeAzXB1v39w3Krn4Ae7FNnCn/Ypg
	SCZdfo3sp/luDUMElipk3F1EQ2Q+Pf6FGADBH9yweAXW1Zsm9yGW3mb9j496wj3IyA7yXPWP7xE
	6hhWWHsnsti/ByU/r5/QOAIbOkx7iRYYZXMD7rZP8nyR4k3NpQd4mYDzgKwf8JGleSEc6tGG9pO
	LJLICZTzXvZJgkRTNd04IHmbANjM1U27FUK5vvv43JBjEjXSG7LAGQ==
X-Received: by 2002:a05:6000:4a0b:b0:48a:f5c5:d077 with SMTP id ffacd0b85a97d-4e15cb0806emr907594f8f.2.1796820969260;
        Wed, 09 Dec 2026 04:56:09 -0800 (PST)
Received: from localhost.localdomain ([2a01:599:c22:9fef:ea71:3360:4de9:2d77])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca733asm6237805f8f.4.2026.12.09.04.56.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:56:08 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v7 0/6] Bluetooth: Periodic advertising and PAwR over MGMT
Date: Wed,  9 Dec 2026 13:55:51 +0100
Message-ID: <20261209125557.602048-1-rolandschober1968@gmail.com>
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

v7 of the RFC for periodic advertising and the advertiser side of
Periodic Advertising with Responses (PAwR) over MGMT. It answers the
8 findings of Sashiko on v6 (7 Medium, 1 Low; none on patches 1, 3
and 5). The commands, the events and their parameters are those of
v6.

What changes, in short:

 - Power off terminates the BIGs which were created before it
   disables their periodic advertising (patch 2). v6 said in its
   cover letter that the order is left as it is; Sashiko is right
   that the patch then disables the train under a running BIG.
 - The check which keeps a BIG off a periodic instance of MGMT also
   holds when the BIG has another advertising SID than the instance,
   and for a BIG on instance 0x00 where the controller has a single
   advertising set (patch 4).
 - The mark of a queued Add Periodic Advertising Parameters names its
   command (patch 4).

What user space can notice, compared with v6:

 - Set Powered off with a BIG sends LE Terminate BIG first.
 - On a controller with a single advertising set, Set Connectable no
   longer makes Add Extended Advertising Data fail for a periodic
   instance which waits for its data.
 - Add Advertising and Add Extended Advertising Parameters are Busy
   for an instance whose BIG is queued and not created yet.

Sashiko:

As before, I first wrote a tester case for each finding which can be
staged, and changed the kernel after the case had failed. Four cases
are new; four findings are races which I could not stage, and are
changed from reading.

Patch 2, two findings:

 - "power off disables periodic advertising and clears the sets
   while a BIG is still active": confirmed by an iso-tester case
   (power off with a BIG: no LE Terminate BIG at all), fixed.
   hci_power_off_sync() terminates the BIGs first, as commit
   8b55108e8ebf does where a BIG is closed, and clears
   HCI_CONN_BIG_CREATED so that the work which is queued when the
   connections go does not terminate them again.
 - "-ENODEV is dropped, hci_unregister_dev() stalls for a timeout per
   command": from reading. The two helpers stop at -ENODEV and the
   power off ends with it. Other errors are still passed over, for
   the reason in the comment.

Patch 4, five findings:

 - "hci_adv_waits_for_data() misses a pending periodic instance which
   shares handle 0x00": confirmed by a mgmt-tester case (one set,
   Set Connectable, then Add Extended Advertising Data: Busy), fixed.
   Instance 0x00 is not advertised on the set of an instance which
   waits for its data.
 - "hci_per_adv_set_over_mgmt() misses a MGMT periodic instance on
   handle 0x00 when a BIG asks for instance 0x00": confirmed by an
   iso-tester case (one set, the BIG changed the set of the train
   before it failed), fixed by the same lookup.
 - "a SID mismatch replaces the instance before it is checked":
   confirmed by an iso-tester case (a BIG without a SID on the
   instance of a MGMT train: the train was disabled), fixed. The
   instance asked for is checked first, then the one with the SID.
 - "Add Advertising or Add Extended Advertising Parameters overwrite
   the adv_info while create_big_sync() is queued": from reading.
   The two commands are Busy for an instance which a bound BIS with
   HCI_CONN_PER_ADV has, the flag hci_connect_bis() sets when it
   queues the work. On master the commands are not refused for the
   instance of a BIG at all; the series refuses them, and this closes
   the time before the BIG has made the instance periodic. A BIG on
   instance 0x00 counts for instance 1 if there is a single set.
 - "a stale queued command configures a recreated adv_info, or clears
   the mark of a newer command": from reading. The mark is the
   pointer of the queued command. A command which finds another mark
   fails with Invalid Parameters and leaves the mark alone.

Patch 6, one finding:

 - "u16 len wraps for an event of more than 64 KiB" (Low): the
   length is an unsigned int. From reading.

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
 - "Set Low Energy off while a BIG runs": as on master. Patch 4 only
   adds that the trains which MGMT started are disabled first.
 - With no current instance and instances in the list,
   hci_update_connectable_sync() and reenable_adv_sync() enable
   handle 0x00 without Set Advertising. That is so on master; the
   series only keeps them off the set of a periodic instance which
   waits for its data.
 - After power off, the work which the closed BIS connections queued
   (terminate_big_sync()) still runs, as on master. It finds no BIG
   to terminate and no instance.
 - pawr_scan_capable() in patch 1 has no user yet; it is for the
   scanner side.

The interface (patches 4 to 6):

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
instance.

Not in this series:

 - a bit which tells user space that the controller supports
   periodic advertising and the PAwR advertiser, a properties field
   (TxPower in the train), a MGMT status for Too Late;
 - splitting an answer over several HCI commands, and tracking which
   subevents the controller asked for: the controller refuses data
   for a subevent it has not requested;
 - periodic advertising data of more than one HCI command (252 octets);
 - a timeout for a periodic instance;
 - setting a periodic instance up again after a reset of the
   controller: it is removed, see above;
 - Periodic Advertising Sync Transfer over MGMT (the tests send
   LE Periodic Advertising Set Info Transfer with HCI Cmd Sync);
 - connecting to a synchronised device through a subevent
   (LE Extended Create Connection [v2]);
 - the scanner side.

Known limits, not solved here:

 - Power off finds a BIG by the connections which have
   HCI_CONN_BIG_CREATED. If the last BIS was closed just before, its
   terminate_big_sync() is queued behind the power off, and the
   periodic advertising is disabled first, as in v6. The flag is
   cleared before the result of LE Terminate BIG is known; if that
   command or a later step of the power off fails, the connections
   stay without the flag. From reading, not tested.
 - On a controller with a single set, directed advertising removes
   the set with handle 0x00. While instance 1 has a train on it, the
   controller refuses that, and the directed advertising fails. From
   reading, not tested.
 - If Add Extended Advertising Data fails in the controller, the
   instance is dropped in the host only, as on master, and the
   controller keeps the set with its periodic advertising
   parameters, without a train. From reading, not tested.
 - Old: when the advertising SID of a BIG is the one of another
   instance, hci_start_per_adv_sync() goes on with that instance but
   keeps the instance number of its caller for the commands. The
   series only refuses the BIG if that instance is a periodic one of
   MGMT.
 - Old: an instance with a timeout which MGMT added and a BIG took
   over is freed under the BIG when the timeout ends.
 - Set Periodic Advertising Subevent Data waits in the queue like any
   command, also behind an entry which waits for an event (connection
   setup). The answers are then all sent when the queue is free, too
   late for their subevents, and each one the controller refuses logs
   an error. I found no way to send a command past such an entry.
 - Old gaps which Sashiko touched and which are not changed:
   add_ext_adv_params_complete() sends no reply when the instance is
   gone, and set_adv_sync() ignores the result of enabling global
   advertising.
 - Seen while writing the cases, old: after an HCI command has timed
   out, the command timer cancels whichever request is pending when
   it fires (hci_cmd_timeout() calls hci_cmd_sync_cancel_sync()).
   The command after the one which timed out can then fail with
   -ETIMEDOUT, or the late answer is taken for the next request
   ("Invalid response length"). I can send a case for it if that is
   of use.
 - MGMT_REVISION is not changed.

Patch 2 replaces the fix I sent on its own after v1 ("Bluetooth:
hci_sync: Disable PA before removing an advertising set"): that one
can be dropped. It has a new subject, as it only changes the power
off now. It stands on its own and has a Fixes tag; a backport needs
adv_instance_list_copy() (d7e77168da34). Patch 3 changes
add_adv_complete() for every instance, not only for periodic ones;
it has no Fixes tag and can be sent on its own if you prefer that.

Tested in two ways.

With the BlueZ emulator: the BlueZ series (v8) has 78 mgmt-tester
cases for the series (77 in v7) and 8 iso-tester cases (5 in v7).
mgmt-tester passes 608 of 608. The other testers pass: iso 221, l2cap
154, sco 30, ioctl 28, rfcomm 13, mesh 10, 6lowpan 9, smp 8, userchan
4, bnep 1. No KASAN or lockdep reports.

With a real controller, in QEMU: the Nordic SoftDevice Controller on a
simulated nRF52 (BabbleSim), with Zephyr's periodic_sync_rsp sample as
the responder. Plain periodic advertising: the train starts, its data
is set and changed while it runs, the instance is removed. PAwR: the
train starts, the responder is connected and synchronised by PAST, and
the responses arrive; of 90 data requests in 8 s, 85 are answered in
time and 5 are late, behind the commands which set up and close the
connection. Suspend and the reset are tested with the emulator only.

The Bluetooth code builds with W=1 without warnings, every patch
builds on its own. I could not run sparse, a 32-bit build or an LLVM
build here.

The BlueZ side (doc/mgmt-protocol.rst, btmon decoding, btmgmt
commands, emulator and tests) is posted as
"[RFC PATCH BlueZ v8 00/14] Periodic advertising and PAwR over MGMT".

v7:
 - The 8 findings of Sashiko on v6. Power off terminates the BIGs
   before their periodic advertising and stops at -ENODEV (patch 2).
   A BIG is kept off a periodic instance of MGMT also with another
   SID and on handle 0x00; instance 0x00 is not advertised on the
   set of an instance which waits for its data; the mark of a queued
   command is its pointer; Add Advertising and Add Extended
   Advertising Parameters are Busy while a BIG is queued for the
   instance (patch 4). The length of a response report is an
   unsigned int (patch 6).
   Patches 1, 3 and 5 are those of v6.

v6: "[RFC PATCH v6 0/6] Bluetooth: Periodic advertising and PAwR over
MGMT"
 - The 10 findings of Sashiko on v5. Patch 2 only changes the power
   off; the trains of MGMT and those of a BIG are kept apart (patch
   4); the PAwR events are masked at every suspend (patch 6).
 - Remove Advertising for all instances is Busy with a BIG before
   anything is disabled; a BIG is not given a periodic instance of
   MGMT by qos_set_bis(); an instance which a BIG took no longer
   waits for its data (patch 4).
   Patches 1 and 3 are those of v5.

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

Roland Schober (6):
  Bluetooth: hci: Add Periodic Advertising with Responses definitions
  Bluetooth: hci_sync: Disable PA before power off clears the sets
  Bluetooth: MGMT: End an advertising command for its instance only
  Bluetooth: MGMT: Add Add Periodic Advertising Parameters command
  Bluetooth: MGMT: Add Add Periodic Advertising Data command
  Bluetooth: MGMT: Add PAwR subevent data and response reports

 include/net/bluetooth/hci.h      |  59 ++
 include/net/bluetooth/hci_core.h |  36 ++
 include/net/bluetooth/hci_sync.h |   8 +
 include/net/bluetooth/mgmt.h     |  92 ++++
 net/bluetooth/hci_conn.c         |  15 +
 net/bluetooth/hci_event.c        | 100 ++++
 net/bluetooth/hci_sync.c         | 457 +++++++++++++++-
 net/bluetooth/mgmt.c             | 887 ++++++++++++++++++++++++++++++-
 8 files changed, 1605 insertions(+), 49 deletions(-)

-- 
2.47.3

