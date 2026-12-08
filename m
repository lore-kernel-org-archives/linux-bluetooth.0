Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735598;
	b=Wvsa65jGV+sXnlkg1w2lQBGrBvAjcUCUNoDU5Rs0uk5SkDMglRO76HEED64siGYzxXsR
	 fNojffLj4B6VlQ82sMvctjtNpT9lWroA/BM3ioey5w7RKkz+jvFNPPq6k18n0P8JE+rMl
	 6sssjIo78weLmlXMn/9SDGQ9S9npXSwTIZQbPrNq+X5+qSWa7sPPc9SHaWN8cK3dt/Ih8
	 i0I/98sV1EgEaR1OfUGeY2255fzXbG/zZQs+szV8yXACJz1N0V8807HZXnsOM2kREOHqL
	 SnrAn0Q1z9tjFRo+QrVBG0ymDQ1C3JCsaWZ6A9CMfAQNzUrwiDqt1KUeOR/f+XTIe8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=YtdSkxEHb0nYnJowAYMoBeRjersDE83+wGfC2jP2XRk=;
	b=qJs3QdKy5+A7rjzQAJhj576i9biRONoXNGdN/dTnFbgh73d9/EzGAVNIak7ubk+kaLup
	 g/f87xtaSskyentfBWt6zlvjmejvEIGZemictAN3zznnDjEIKEQfi7XVe0ZpnYKGDUNM+
	 A2VN4Ac2t83mihqDyauf3haOmjUk6wV7Gv+SYE2n0teMYnYjsB+tETdICbcM76mm6YmiF
	 rO3clMZAKvVlxtLe2bRJJ87v+O093h6Ms9PI0ODv9C5xOHEuqFkvgrsH19tQ9jfj5iL3l
	 lbnUpqI+EqDeatnDv4fjTQB4IDHYTXSpBNKGL6RQ5gv3IpPwN/BNWflXyGzcsGv+zcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0yRZc4XD;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1756D606A684
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 13:13:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1756D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0yRZc4XD
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4af52002471so2684905e9.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 05:13:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796735596; x=1797340396; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YtdSkxEHb0nYnJowAYMoBeRjersDE83+wGfC2jP2XRk=;
        b=0yRZc4XD7shAXf7Ywxk616vBbz4aslWrvykmK1yGs5YdcyONB5fA5uzctBKmfIIPP1
         SDz7XEzN57uz8kkkLVGs4UycmOob5P0bmBj/8+007CkDOqHn+d3+/i9MsNnMnOWLQ0OY
         IC2l8in9q4q2ux1vwQvrjI8muL1eo0c3gdOaQOekxJD2sWW5th5//U8IBOpkUH4Wo0yz
         wsTofSyIHDtjA+FtKd8Q4Ig9qe5/C9Os4kijTt0VUiteqTftl5QanAfwJOTwhWefAdVc
         4PiHa8Gw/46yE//i7jwAWVm/csQPGVSnkiknHxhtPyBfJPIXU+SLl65sJIV6Tkltun78
         WTZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735596; x=1797340396;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YtdSkxEHb0nYnJowAYMoBeRjersDE83+wGfC2jP2XRk=;
        b=bVzJMTTm4BSELZuZwgDrPBmZuP8HUnRafHilKtb1zTKaPtsJpOOnT7Hf1MRvxGWuNQ
         OWI3JD7xxU8ubCRn3ctmw0ESla8lOJ6WL8bgTyxum6ZKQ0sCC8FU6M4EWKtjRlkedYtN
         8CV2uM9JU7Hw07FcPLqboz8pl1Aytum3ur4kEKP7qwhdJeMGb6cuNPqtXK+kgoA0clEH
         Rj4SUdM5udzWi0stii4vIqE3gpz1ABt0dJd6wQf3FtTK8MUh5i0tkhO7/WCvFwjislce
         aYydMa56UWV6KROnr5/RKR1ID6dncX3wAEhhfvDAnK4EnSX55oATVRvHl5n62dvbNQPm
         hvMg==
X-Gm-Message-State: APuU4Z9IaBAdpeRnbxeCxF+uq7s6DgkHab3uC8ZGkifc+AwcqlL0Fw6R
	BtKOvgDWMT0R5bQR8/Ea5IDShBNTlSJbnMDHd5ah+nteHSMBNzENwVw2GjqO8Uib
X-Gm-Gg: AZFdTZcI6nm5Y8X2mSjJCAo0xDmfbXr2tJ39FABbDNeaJILHdyw3mX+dnC1JaAM7D8C
	/VyyfxNfEVa9vnvH5tnxPLorixGSG7LdSBXGE+liL3SAGj9kmHxRFHdkSDDUhNmlfeS5xHPeNiX
	aw54yNKP3W2md7YhCnYac2+63nHq+3GB/WcEBWZACX+JCwR0g9d6n78f97BsmxJGam5QNrdlJKm
	af9TzOlaVMtyBIIdfVm6rXcuaZx+fcQwHSJwsfsns/Uy8znC/TGwpHoZdjAI4riX2oD+2wAHGCr
	VjbgEE9GRmRWT4l5+Teptc+U55Wm/7sKbTuS1C43yn/YuxY2O0XJikDQQpwDgrKMjlhYFaIkKrN
	0GWFcPm3UKD1XD9M/XsgUYrrxiuyJKPTs0zcagEBrImnFu6ICFUo1XS9phhBPf4xaiMahHeqwPc
	rjiGwHb15phQ4v0WiUr87o9t+LBPYsfVFvf57IM27eA7v3yGoyLfMsyGoa2Hs8T/Igm0c/Ri+FR
	6dD4gd1x+T+5Mj+b5hZDrjmyvP8wCSuBh4Lnt99wtgaXB4KEw+5YbaId8qHLesmnl4Ak/hWfYmk
	MolEHs1fVKq3S700kVa61K0X8EwbBMMZ35KZfFLy8yyGSc+k8g==
X-Received: by 2002:a05:600c:e547:10b0:4bc:a43:762 with SMTP id 5b1f17b1804b1-4bc0a43112amr19368185e9.1.1796735596124;
        Tue, 08 Dec 2026 05:13:16 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b3bd:7300:723c:1eeb:d8a5:a057])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07c52957sm51694305e9.2.2026.12.08.05.13.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:13:15 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v4 0/7] Bluetooth: Periodic advertising and PAwR over MGMT
Date: Tue,  8 Dec 2026 14:12:54 +0100
Message-ID: <20261208131301.362874-1-rolandschober1968@gmail.com>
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

v4 of the RFC for periodic advertising and the advertiser side of
Periodic Advertising with Responses (PAwR) over MGMT. It is v3 with
the 14 findings of Sashiko worked through, and with one new patch
(4/7). The commands, the events and their parameters are those of v3.

What user space can notice, compared with v3:

 - Set Advertising on is refused with Busy while a periodic instance
   uses the advertising set with handle 0x00, as instance 1 does on a
   controller with a single set. The controller refuses legacy
   advertising on a set with periodic advertising (Core Vol 4 Part E
   7.8.53); v3 answered Success with the setting off.
 - While the controller is suspended, the two PAwR LE events are
   masked. The train goes on.
 - Add Periodic Advertising Parameters is refused with Busy for any
   instance which does not wait for its data, also while advertising
   is paused. Octets after its parameters have to be 0.
 - Add Periodic Advertising Data fails with Invalid Parameters if the
   instance is removed while the command runs.
 - A command for one advertising instance no longer ends the wait of
   another instance for its data, and its failure no longer removes
   the other instance (patch 4).
 - When the advertising of a periodic instance times out while Set
   Advertising is on, global advertising is what is refreshed after
   that, not the expired instance.

One question:

Set Advertising on is Busy also when the instance on handle 0x00
belongs to a BIG. That changes ISO broadcast on a controller with a
single set from a MGMT patch. The controller refuses the command
either way. Is that fine, or do you want it only for instances made
periodic over MGMT?

Two things I decided; tell me if you want them otherwise:

 - Suspend: the two PAwR events are masked and the train stays on. A
   controller should send the subevents without data then (Core Vol 6
   Part B 4.4.2.12.2), so the synchronised devices stay synchronised
   and nothing has to be put back on resume. Disabling the trains
   instead would lose the train of an instance whose advertising has
   timed out: it could not be started again without advertising it.
 - Patch 4 changes add_adv_complete() for every instance, not only
   for periodic ones: it handles the instance of its command and no
   longer walks the list. It is in this series because the periodic
   commands depend on the pending mark. It has no Fixes tag and can
   be sent on its own if you prefer that.

Sashiko:

For each of the 14 findings on v3 I first wrote a mgmt-tester case
which shows it, and changed the kernel only where the case failed.
Ten were confirmed by a case and are fixed. Three could not be
staged, because the window has no HCI command in it, and are fixed
from reading the code: a BIG which takes an instance whose timeout
ends at the same time, Add Extended Advertising Data against Set
Advertising on a single set, and Add Periodic Advertising Data for an
instance which is removed meanwhile. One does not hold, see below.

Then I ran Sashiko here on the result, with another model than
sashiko.dev uses, and went through its findings in the same way. Two
were confirmed by a case and are fixed: add_adv_complete() (patch 4),
and an expired instance which stayed the current one while Set
Advertising is on (patch 3). Three are fixed from reading: the
timeout event tests whether the train runs, not whether the instance
is periodic (patch 3); a BIG which takes over an instance waiting for
its data clears the pending mark (patch 5); closing the controller
ends the masking of the events (patch 7).

What a review may raise again, and why it is not changed:

 - "The subevents should be checked against the maximum interval":
   Core Vol 4 Part E 7.8.61 asks for the minimum: "Num_Subevents x
   Subevent_Interval shall be less than or equal to
   Periodic_Advertising_Interval_Min". The comment quotes it now.
 - "With one subevent, or one response slot, the range checks of the
   subevent interval and the slot spacing refuse valid values": the
   controller ignores those two values then (7.8.61: "If
   Num_Subevents is set to 1, then the Controller shall ignore
   Subevent_Interval", and the same for Num_Response_Slots and
   Response_Slot_Spacing), but nothing says the host may send values
   outside their range.
 - "A periodic or an expired instance is advertised without its train
   after power off and on": with extended advertising, power off
   removes every instance (LE Clear Advertising Sets) and sends
   Advertising Removed. Two cases show it.
 - With no current instance and instances in the list,
   hci_update_connectable_sync() and reenable_adv_sync() enable
   handle 0x00 without Set Advertising. That is so on master; an
   expired instance stays the current one while Set Advertising is
   off, so the series does not add a way to get there.
 - pawr_scan_capable() in patch 1 has no user yet; it is for the
   scanner side.
 - The SID of a BIG which belongs to another instance, see the known
   limits.

The interface (patches 5 to 7):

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
 - Periodic Advertising Sync Transfer over MGMT (the tests send
   LE Periodic Advertising Set Info Transfer with HCI Cmd Sync);
 - connecting to a synchronised device through a subevent
   (LE Extended Create Connection [v2]);
 - the scanner side.

Known limits, not solved here:

 - On a controller with a single set, directed advertising removes
   the set with handle 0x00, and with it the train of instance 1.
 - MGMT and ISO broadcast share the instance numbers. A BIG can take
   an instance over which MGMT made periodic (it becomes plain
   periodic advertising), and Remove Advertising for the instance of
   a BIG removes its set. With patch 3, an instance with a timeout
   which MGMT added and a BIG took over stays when the timeout ends,
   without Advertising Removed; before, it was freed under the BIG.
 - Old: when the advertising SID of a BIG is the one of another
   instance, hci_start_per_adv_sync() goes on with that instance but
   keeps the instance number of its caller for the commands. With
   patch 6 such a BIG fails with -EINVAL where it ran without its
   BASE before. The new marks (expired, pending) are cleared on the
   instance found by SID.
 - Set Periodic Advertising Subevent Data waits in the queue like any
   command, also behind an entry which waits for an event (connection
   setup). The answers are then all sent when the queue is free, too
   late for their subevents, and each one the controller refuses logs
   an error. I found no way to send a command past such an entry.
 - The instances are not reset when the controller is closed without
   being powered off, so an instance can be marked for a set the
   controller no longer has. Old, but periodic_enabled is one more
   mark of that kind; patch 2 does not let it stop the removal.
 - Old gaps which Sashiko touched and which are not changed:
   add_ext_adv_params_complete() sends no reply when the instance is
   gone, and set_adv_sync() ignores the result of enabling global
   advertising.
 - Seen while writing the cases, old: after an HCI command has timed
   out, the command timer cancels whichever request is pending when
   it fires. The command after the one which timed out can then fail
   with -ETIMEDOUT, or the late answer is taken for the next request
   ("Invalid response length"). I can send a case for it if that is
   of use.
 - MGMT_REVISION is not changed.

Patch 2 replaces the fix I sent on its own after v1 ("Bluetooth:
hci_sync: Disable PA before removing an advertising set"): that one
can be dropped. It stands on its own and has a Fixes tag; a backport
needs adv_instance_list_copy() (d7e77168da34). Patch 3 changes nothing
for an instance without periodic advertising.

Tested in two ways.

With the BlueZ emulator: the BlueZ series (v5) adds 16 mgmt-tester
cases to those of v4, one or more for each finding which could be
staged, and the emulator now refuses legacy parameters for a set with
a train. mgmt-tester passes 607 of 607. The other testers pass: iso
213, l2cap 152, sco 30, ioctl 28, rfcomm 13, mesh 10, 6lowpan 9, smp
8, userchan 4, bnep 1. No KASAN or lockdep reports.

With a real controller, in QEMU: the Nordic SoftDevice Controller on a
simulated nRF52 (BabbleSim), with Zephyr's periodic_sync_rsp sample as
the responder. Plain periodic advertising: the train starts, its data
is set and changed while it runs, the instance is removed. PAwR: the
train starts, the responder is connected and synchronised by PAST,
and the responses arrive; of 90 data requests in 8 s, 85 are answered
in time and 5 are late, behind the commands which set up and close
the connection. An instance with a timeout of 2 s and a PAwR train:
the controller sends LE Advertising Set Terminated and goes on with
the train, the instance stays, 61 requests are answered, Add Extended
Advertising Data starts the advertising for another 2 s, and Remove
Advertising disables the train and removes the set. No request comes
after that. Suspend is tested with the emulator only.

The Bluetooth code builds with W=1 without warnings, every patch
builds on its own. I could not run sparse, a 32-bit build or an LLVM
build here.

The BlueZ side (doc/mgmt-protocol.rst, btmon decoding, btmgmt
commands, emulator and tests) is posted as
"[RFC PATCH BlueZ v5 00/13] Periodic advertising and PAwR over MGMT".

v4:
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

Roland Schober (7):
  Bluetooth: hci: Add Periodic Advertising with Responses definitions
  Bluetooth: hci_sync: Disable PA before removing an advertising set
  Bluetooth: hci_event: Keep a periodic instance after its timeout
  Bluetooth: MGMT: End an advertising command for its instance only
  Bluetooth: MGMT: Add Add Periodic Advertising Parameters command
  Bluetooth: MGMT: Add Add Periodic Advertising Data command
  Bluetooth: MGMT: Add PAwR subevent data and response reports

 include/net/bluetooth/hci.h      |  59 +++
 include/net/bluetooth/hci_core.h |  28 +
 include/net/bluetooth/hci_sync.h |   7 +
 include/net/bluetooth/mgmt.h     |  92 ++++
 net/bluetooth/hci_core.c         |   1 +
 net/bluetooth/hci_event.c        | 117 ++++-
 net/bluetooth/hci_sync.c         | 324 +++++++++++-
 net/bluetooth/mgmt.c             | 848 ++++++++++++++++++++++++++++++-
 8 files changed, 1424 insertions(+), 52 deletions(-)

-- 
2.47.3

