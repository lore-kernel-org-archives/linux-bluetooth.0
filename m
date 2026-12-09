Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816487;
	b=mUd/MtZKysWFxU0SH/O9UCiI0+ID16t9SkuOdkpaHwho6F//KXb9TjPCgA23z5p0Q0af
	 jSmrHtgB12WLG4l4qS3GeA+cGulIQPcNPtlv8FJhqY50aj5wmE64kREzAEW7xiJvxAY/n
	 xOa3336qEVsGGdPvdtGyW7GoKBzbJufB/2Pl7DSgzQqWl7I9y5b3NdQeLt7VdAbImxwMS
	 T977ZGmLewW+Al47AL6d/wtOSkWYtkZl5jhveBBQR6uHTaQt7YtbCiGzMjJ9ahEAAvSJb
	 SQCr2T5uHLzLGlQVF179CbAAf/Kjz7zD/D4Gnn99XdUcd0yC+zb9h+hvpek7RINu4TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=m0oe5lrTsRcJvISR4tk71SjGV4WTk2nZuTB0AKlDfKI=;
	b=pMPgnRL7RCF4RFTcbYan4z6E0KWy7NDKF6CUrYfVyEaKl4XyyDjKRvroLqe9K95lPqL6
	 9qXmyxU3J87ML1ABdSVChN0D3ne0AzXebCUmwJ0dJBAWjZPxbv1E3gDib2CwWJCLx7lcZ
	 OU40rkaMX/aLKTWNMuiZdwaMzNl8TelSvccyPk+ivqvA1Z2AA7NmYB83BPwoVIl1Z5AH8
	 yfUh00oXvgglElGq2M7b6RoSri3O9oRI0aDBQxI1boQu37Tw81joMTNhpREu2x2+VXBEs
	 WtPEhdQu9t/6IEHDrS3Hwi/7kY83YyPRcmaFs1WiGgq37wfgkh5EVK+p7GVtQHHmtyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="cve/MPm3";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61CC7606A32D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 11:41:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61CC7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cve/MPm3
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a68f888a41so918315e9.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 03:41:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796816486; x=1797421286; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=m0oe5lrTsRcJvISR4tk71SjGV4WTk2nZuTB0AKlDfKI=;
        b=cve/MPm30zpWwVGvjEp56Zn/2UiKLhqELOvm+tDbPUe9Wa4FudIzaCJU2pzqAF1OSZ
         hqYqfSPZmyo6JSEjptbWq06+fZDh/6sXlrzUizwHv8onVKNsrQ7dSElrunn55M2BWj6t
         U7rYO5iKNpT5WGxnzWB7iINthIFMWvBFdCIioum7INyYyOEa/9qn/QKzIa6TvxCkDHot
         UiavaQhRZtQab19L/rDKeEZKlzABP+aueUlBCJaxr74XbVLLSywAeAh6V1FfcCaxiRHd
         PCG0pngoh2g/XAY6qRg69LnZfcXRYi/hQTMHlkYrw/4It9JYbuBmJb+UAO7FB1BfNIjS
         fMyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816486; x=1797421286;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m0oe5lrTsRcJvISR4tk71SjGV4WTk2nZuTB0AKlDfKI=;
        b=uYAvg/vWVSv1eP3GuFkJSQFqA0fI6TQx+5GGQwvXEkyJLk8osJeg43ZdBVOkZwHU+K
         pIawt7pHpnPUzDPjO0w7nW+QJ+PizI9X/GzWVFPEZZY8ZzsbDUSfH8jZXO/wi4qSmdbl
         ekB4syjSMjyNITwljd879SJHiITAD3h0YWSTIL3qhj8SwD9oa87r/PNS/4zjazl80Zie
         E+vdQ3WSl9KM5/Vvy5W5FDFvKVaLtYSsmnCkPxqyA9oV0LxEUN42lct7gHML37KjHoo3
         wjcYwshJs08KMaMFCoPg/xPgn5LN8H0mXMRi1EHmrVyk6mR0RE1XAW3kuLRAUpYEvP73
         zVNA==
X-Gm-Message-State: APuU4Z+tjV5jURWeVf5QKySsQcUYdRatLjbgaBSZvIxX/nYqu9H3jqGd
	xsUqhYJL3kvs7nnQGsE9uP36nzlsqlSOqdc9PDPoAbSWvrEIfSHp681ilJiPuAl+
X-Gm-Gg: AZFdTZd7nUhvKW7ga7p/GLtDSlB9q2lbhefGsGa8N8r9mPwN7iO0ghfOHDR87PRvn16
	1cyoSArEG3iX1ss8xjJk1ZrEPEAyNItCEOf764CXqwwMS81JVvR0NoArcmIZHlP1kaFusuFq6hg
	MX4PggjYrR05C8B29UuFB++tuGUKViPfJRy9VAnOsM46F3ptHVGSVRu/5+qUcSUPVWLNC9rANTq
	fOgHcP8KFwSXpvkMYTho47W6JKQthXsW1Qqvc9rQfA5zFyY/G7VEsZ6aN2XC6rgQoBpmGN5rhQ4
	OUyx/ZskLB8llUoE47rhVrFEU0T0WVPR+p0N+QtvMuQyUFFUdhjRKo+55cOw8HjxuhDdSUz+cnE
	FeooXKa6p/FsveAZXoSVBpGf+okIb3cwkR646gIs8CgqEc96VoFePJVMJeAiY33t4v5GibG40+v
	d1oJHTc71NZRPSxxx19gqwoPJjxZujHaE7rlldKOCfjBLUFQNuEOJtYtZf+JJiUZleeEAfggkt7
	soQEdIBY4v0v0Rne/OMOI5oXNsvQIigj1l3kdHrnlimXux0HssA8pA3kqjpQIXUUZAYzfLpewC0
	xkcUWvj+UMviLJZLU3SIqUp5dSLF3ln2Fc/ju6iC+gguX4c3/Nsi9Q==
X-Received: by 2002:a05:600c:6c87:b0:4bb:b631:92e3 with SMTP id 5b1f17b1804b1-4bc11f003dfmr13704785e9.2.1796816485301;
        Wed, 09 Dec 2026 03:41:25 -0800 (PST)
Received: from localhost.localdomain ([2a01:599:c21:9035:1c71:6374:8d37:f532])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0edc1e66sm25383605e9.1.2026.12.09.03.41.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:41:24 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v6 0/6] Bluetooth: Periodic advertising and PAwR over MGMT
Date: Wed,  9 Dec 2026 12:41:13 +0100
Message-ID: <20261209114119.418767-1-rolandschober1968@gmail.com>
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

v6 of the RFC for periodic advertising and the advertiser side of
Periodic Advertising with Responses (PAwR) over MGMT. It answers the
10 findings of Sashiko on v5 (8 Medium, 2 Low). The commands, the
events and their parameters are those of v5.

Most of the findings were about one thing: a train which MGMT started
and the train of a BIG were handled by the same code. v6 keeps the two
apart, which takes code out instead of adding checks:

 - Patch 2 is the power off fix and nothing else. It no longer
   disables periodic advertising where a single advertising set is
   removed, so Remove Advertising and Set Low Energy off treat the
   instance of a BIG as master does, and the Busy check for that
   instance in MGMT is gone.
 - The removal paths disable a train only if Add Periodic Advertising
   Parameters set it up (patch 4).
 - A BIG is refused with -EBUSY on an instance which that command made
   periodic, and does not remove such an instance when it is cleaned
   up. v5 let the BIG take the instance over.

What user space can notice, compared with v5:

 - Add Extended Advertising Parameters and Add Advertising which are
   sent before the reply to Add Periodic Advertising Parameters fail
   with Busy at once and leave the instance as it is. In v5 they
   failed too, but had changed the instance already.
 - If Add Extended Advertising Data fails in the controller for an
   instance which waits for its data, the instance is removed, as one
   which is not periodic. v5 kept it.
 - An instance which was made periodic is removed, with Advertising
   Removed, when the controller is reset or closed without a power
   off. The controller has lost the train then.
 - Remove Advertising for the instance of a BIG is answered by the
   controller again, which refuses it: still Busy. For all instances
   it is refused with Busy while a BIG has its periodic advertising
   enabled, before anything is disabled; on master the advertising
   of all sets was disabled first.
 - A BIG which leaves the choice of its advertising set to the
   kernel is not given an instance which was made periodic over
   MGMT.
 - A controller with the PAwR advertiser feature gets LE Set Event
   Mask at every suspend and resume, whether a train runs or not.

Sashiko:

As before, I first wrote a tester case for each finding and changed
the kernel only where the case failed. Five cases are new.

Patch 2, three findings (directed advertising on a controller with
one set, Set Low Energy off with a BIG, Remove Advertising Busy for
good after a reset): the three pieces of code they are about are no
longer in the patch. I did not stage them.

Patch 4, four findings:

 - "controller reset leaves MGMT periodic instances out of sync":
   confirmed by a case (HCIDEVRESET with a train), fixed.
   hci_dev_close_sync() removes the instances which were made
   periodic over MGMT. That an instance keeps its enabled mark over
   a reset is so on master, for every instance, and not changed.
 - "hci_start_per_adv_sync() mutates the wrong adv_info / stops a
   MGMT train before the SID check": confirmed by an iso-tester case
   (a BIG on the instance of a MGMT train), fixed by the refusal
   above, which comes before anything is changed.
 - "add_adv_complete() skips the cleanup for Add Extended Advertising
   Data": confirmed by a case, fixed. Only Add Advertising keeps the
   instance now.
 - "pipelined MGMT commands clobber adv_info before the periodic
   command runs": confirmed by a case, fixed. The handler of Add
   Periodic Advertising Parameters marks the instance, and the two
   commands which set an instance up again are Busy while it has the
   mark.

Patch 6, three findings:

 - "hdev->suspended stays set over close and reopen": confirmed by a
   case (power off while suspended, resume, power on, PAwR train:
   no data requests), fixed without touching hdev->suspended. The
   events are now masked at every suspend, so starting a train does
   not have to ask whether the host is suspended.
 - "restore pawr_events_paused if LE Set Event Mask fails" (Low):
   done, from reading.
 - "oversized response report truncates the MGMT length" (Low): a
   report which is longer than an HCI event can be is dropped. From
   reading; I have no transport which delivers one.

A review of v6 before sending found three more places where a BIG
and MGMT advertising meet. Each has an iso-tester case which failed
first; the changes are in patch 4:

 - Remove Advertising for all instances with a BIG: the trains of
   MGMT were disabled, then the controller refused LE Clear
   Advertising Sets, and the instances stayed without their trains.
   The command is now refused before anything is disabled. The
   emulator has a single train, so the case has a BIG only and
   checks that no advertising is disabled.
 - qos_set_bis() chose instance 1 for a BIG also if MGMT had made it
   periodic, and the BIG was then refused each time. It skips such
   an instance now.
 - Old, and closed in v5 already: a BIG which takes an instance that
   waits for Add Extended Advertising Data left it waiting, and a
   failure of that command dropped the instance under the BIG. The
   instance no longer waits once the BIG has it.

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
 - "Power off disables the periodic advertising of a BIG before the
   BIG is terminated": hci_power_off_sync() clears the advertising
   sets before the connections on master too, where the command then
   fails and the power off with it. The order is not changed.
 - "Set Low Energy off while a BIG runs": as on master. Patch 4 only
   adds that the trains which MGMT started are disabled first.
 - With no current instance and instances in the list,
   hci_update_connectable_sync() and reenable_adv_sync() enable
   handle 0x00 without Set Advertising. That is so on master.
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

With the BlueZ emulator: the BlueZ series (v7) has 77 mgmt-tester
cases for the series (73 in v6) and 5 iso-tester cases (2 in v6).
mgmt-tester passes 607 of 607. The other testers pass: iso 218, l2cap
154, sco 30, ioctl 28, rfcomm 13, mesh 10, 6lowpan 9, smp 8, userchan
4, bnep 1. No KASAN or lockdep reports.

With a real controller, in QEMU: the Nordic SoftDevice Controller on a
simulated nRF52 (BabbleSim), with Zephyr's periodic_sync_rsp sample as
the responder. Plain periodic advertising: the train starts, its data
is set and changed while it runs, the instance is removed. PAwR: the
train starts, the responder is connected and synchronised by PAST, and
the responses arrive; of 90 data requests in 8 s, 86 are answered in
time and 4 are late, behind the commands which set up and close the
connection. Suspend and the reset are tested with the emulator only.

The Bluetooth code builds with W=1 without warnings, every patch
builds on its own. I could not run sparse, a 32-bit build or an LLVM
build here.

The BlueZ side (doc/mgmt-protocol.rst, btmon decoding, btmgmt
commands, emulator and tests) is posted as
"[RFC PATCH BlueZ v7 00/14] Periodic advertising and PAwR over MGMT".

v6:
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

 include/net/bluetooth/hci.h      |  59 +++
 include/net/bluetooth/hci_core.h |  36 ++
 include/net/bluetooth/hci_sync.h |   8 +
 include/net/bluetooth/mgmt.h     |  92 ++++
 net/bluetooth/hci_conn.c         |  15 +
 net/bluetooth/hci_event.c        | 100 ++++
 net/bluetooth/hci_sync.c         | 381 +++++++++++++-
 net/bluetooth/mgmt.c             | 851 ++++++++++++++++++++++++++++++-
 8 files changed, 1492 insertions(+), 50 deletions(-)

-- 
2.47.3

