Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807007;
	b=DKChctkoDnl9pSy1wKVV6yBw0+6KSnSxDMleNE7mzPmOGgZFBgqt9qaDYxlwGnxmJCgd
	 SX93F4cEBbPdBifoOJH9zRAnakCj9dcLphcMLtRCymj5I1YST137M4vaEGviiIv/HJm4r
	 585/AK08CGzk+/+dbLy+6LIqnDxIeXMn/YNpt2l+TGFjF6HJ9wr8NUQ7tIOgmrsxGVfmQ
	 1X7LfOUZK8ydKap4eyjiIxqdcMgSEWc3CzG/1H3dJyyAKwjJpfj0u5eKTMt5JMNjG2CEU
	 bqpZcY+ZSEORwSSAEutrE3ExN8yfHLYYtjDCgP0uzkF4eJf6Js9sRAQaCPROWo801aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=nNN+PPqGLDQ6jDxqiIWXAX/5N5jn2WOZxFh/CoeCzx8=;
	b=WrKSQUMLO+O11viveydSFKWXgAg3mqCQ8bKSxEyaSZvwfkJZyhJ+6KHOX4F6vfmsCeAl
	 b22lvhJuoCoBfSYb97R+JX2yMCW4e7I3MYDcSalNv7AHqo5eZYaZFqhFk3FM7UlCMouLJ
	 tBVBhsNPkRFjOclwq6PkwvmvvT1yJi3uv8pi7NxhoS39MThcCP+oUBQ2+nEdGgQCOEIr2
	 ik6LA2XlzwNcg0Tb+Ti2MGEndCSYjzZgi5MADuQ+CO1oFDyfIjNgKyFg0Jj68/nA8MLLQ
	 xvKV3ACpjVAntCKFZeWyASpZ5aQLK7zZ9wdWRlchDtTNI2YU453ZVyWGcQecabNX9+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w8CY2IKw;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31382606A338
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 09:03:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31382606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w8CY2IKw
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb66245c51so539795e9.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 01:03:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807006; x=1797411806; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nNN+PPqGLDQ6jDxqiIWXAX/5N5jn2WOZxFh/CoeCzx8=;
        b=w8CY2IKwhjelSIEkPkYI4KHo2peKpiT1/J0/WlNZ+o3cIr7+3/pF+1EqOyttCWA9Jb
         VqM3P5QXxX8gyOMA/lEfFH2dA75cJkreHHyeCltEDrMiBv/WzYaTnHrTrrqJNdVua7Do
         XrT05bNGItzAqflKzel3OEuVC0ojn07IJNYulbbd3DfH1QfzHHiqIvdYRANBBBRUSP6C
         93kTsSS2NFhPxItJz05dT88BnpmSqWlVXc6Tjy32QXCJLGQSXlzDE2G5Hj16DKkmbMY4
         HBp37BAUw1mreF8YNfHtnnkEp/mArTimigVjhWah0RcBQ9uJ85Oa8vm9pNa+RR6Sahqa
         8b5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807006; x=1797411806;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nNN+PPqGLDQ6jDxqiIWXAX/5N5jn2WOZxFh/CoeCzx8=;
        b=Pao0Dm1mFsW95ky5HaPs1UTUT2tnzUyy5p4Lu2tlAw56BunARPh0zpOaZQBtccXcc1
         21ItlXumRiufy3ZqFaSiHcq6o/eCHo/5mqKER8RbORtciLKDk0dcArhChIrR8F3Yz0sG
         HFWZ2L1wwXuRXlPlrdftgMy5wWvrjsGOqhlYxTOVrsdQ5KGVbUXRh8WQ/yQcbECDiYZk
         7Ql2RrCSpk9GVsXWnHGChrYW7DAZtXobtQjgS0kHgQ8UabqUOsiCAdV1rUy0L3SCVEuh
         C4tKrKxsKTLtQKEDJrqdXf7qTnBVNHygKjLXX6CFI4UkJrPZEIglO2M/3ICyG1xDFJ0N
         tH+g==
X-Gm-Message-State: APuU4Z8vF3Yq7NjCtPRAGVl1DoIOk6Ey/PdUAHksTIpXOHgh0+RxebSI
	jOydAzpN4cSvwLneE6jz44k1GL8pGY0nyT4LJe/DMjjsS7lZrhhRpXIlatsOhTBG/u8=
X-Gm-Gg: AZFdTZe2JAqlc+iBapjvFn764SUqwlIja8j0yKbOj2CeYRtTVYQ2dnwPGw8uMl02s1c
	c6jHP9B+k0UzLZEPNfzf6Lj/Ff3vRTvrsKzwavvhuzcUcU/Sr/i2UTk96e9AeuqJ64yZNWTUN6x
	1EE8G1UTXlYwUkWV6m5udlxvoymbzG5Ys3hBF6/N6I5VRMPT8cuzJGdEk1qbJSGTgaeLgozKX5D
	wBsZEjbWxlAo2gd9no1sPmy4+DXcLljuxWBRmmY7xjj+Rh+0ES7dOKme4KwBvycqELAIPa1ejPf
	fgN+3Ua+qn2E8yRuNAX6H28gXTS6jmH505Q/nBHtoY0SkzZ6oS5KHxH471HgGqSQOsrOjBG+eJD
	HlHrvqSq6vVL0NLskak2M52zxpDGyqNLlB2TDJ8qqL568HgLND8SZ2ii7BQ7djP0VeP1ZQhAlB5
	J6fSq9SdLYS6eV5GE+1+fCC8KhxHx13ByZ73OGtJI+VJqvK8X9cuK8cPU40Q2Pl+UU0E/VeBCB4
	3qcI8x9nmJ3InMqC9sI5RKwUYzsRXHQgMDv9Pqr7LT9xt/c6lPCfE0Wl5+uFHTVfQQuibdBVfA4
	SUaUV9CbFToUfoFkr2QuLXWm4MzAFxdPcGmvUuwCu6CYPYP7iPsXkSEF
X-Received: by 2002:a05:600c:870b:b0:4bb:6c01:de9c with SMTP id 5b1f17b1804b1-4bc11eec37dmr10070485e9.2.1796807005239;
        Wed, 09 Dec 2026 01:03:25 -0800 (PST)
Received: from schinder.corp.hoffmann-group.com ([2003:8:2:4::5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11dacf82sm17823305e9.12.2026.12.09.01.03.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:03:24 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v5 0/6] Bluetooth: Periodic advertising and PAwR over MGMT
Date: Wed,  9 Dec 2026 10:03:04 +0100
Message-ID: <20261209090310.174832-1-rolandschober1968@gmail.com>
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

v5 of the RFC for periodic advertising and the advertiser side of
Periodic Advertising with Responses (PAwR) over MGMT. It answers the
13 findings of Sashiko on v4. Nine of them need an instance with a
timeout and periodic advertising, so v5 no longer allows that
combination and drops the patch which kept such an instance (3/7 of
v4). The series has 6 patches. The commands, the events and their
parameters are those of v4.

What user space can notice, compared with v4:

 - Add Periodic Advertising Parameters fails with Invalid Parameters
   for an instance which has a timeout. A train has no duration in
   the controller; user space which wants one removes the instance.
   v4 kept the instance and its train when the advertising timed
   out, without Advertising Removed.
 - Remove Advertising fails with Busy for the instance of a BIG, and
   for instance 0 while one of the instances is that of a BIG. The
   set is removed when the BIG is terminated.
 - An instance which waits for Add Extended Advertising Data stays
   when Add Extended Advertising Parameters or Add Advertising for
   another instance fails, also when that command was sent before
   the reply to Add Periodic Advertising Parameters.
 - A PAwR train which is set up while the controller is suspended
   sends no events until resume, like one set up before.

Three things I decided; tell me if you want them otherwise:

 - No timeout on a periodic instance. The other way, keeping the
   instance after LE Advertising Set Terminated, needs a state which
   every user of the instance list has to know: seven of the
   findings were about it. A timeout can be added later without a
   change to the commands, as it is refused now.
 - Remove Advertising is Busy for the instance of a BIG. With patch
   2 the removal disables periodic advertising first, so without the
   check the command would take the train from under a running BIG,
   which the controller refused so far. It is in patch 2, which has
   the Fixes tag; two iso-tester cases show it.
 - Set Advertising on is Busy while the set with handle 0x00 has a
   train, also when the train belongs to a BIG (the question of v4).
   The controller refuses the command either way.

Sashiko:

As for v4, I first wrote a tester case for each finding and changed
the kernel only where the case failed.

 - "adv set removal disables PA while BIG is still active" (patch
   2): confirmed for Remove Advertising and fixed as above. For
   power off and Set LE off it is the order master has:
   hci_power_off_sync() clears the advertising sets before the BIG
   is terminated. Master fails the power off there, patch 2 lets it
   pass. Not changed here.
 - The seven findings on "Keep a periodic instance after its
   timeout" (patch 3), and two on Add Periodic Advertising
   Parameters which need a timeout (LE Advertising Set Terminated
   against the enabling of the train on handle 0x00, and the
   rollback against an instance which was replaced): gone with the
   patch. A case shows that the timeout is refused.
 - "pipelined adv commands clobber and delete pending PA instance"
   (patch 4): confirmed by two cases, fixed.
   add_ext_adv_params_complete() and add_adv_complete() no longer
   remove a periodic instance for the failure of another command.
 - "pending periodic adv enabled without train" (patch 4): I could
   not stage it; fixed from reading. hci_start_ext_adv_sync() and
   hci_enable_advertising_sync() leave the set of an instance alone
   which waits for its data.
 - "PAwR suspend event masking races with queued PAwR setup" (patch
   6): confirmed by a case, fixed. Enabling a train while suspended
   masks the events first.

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
 - With no current instance and instances in the list,
   hci_update_connectable_sync() and reenable_adv_sync() enable
   handle 0x00 without Set Advertising. That is so on master.
 - pawr_scan_capable() in patch 1 has no user yet; it is for the
   scanner side.
 - The SID of a BIG which belongs to another instance, see the known
   limits.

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
   periodic advertising). Old: an instance with a timeout which MGMT
   added and a BIG took over is freed under the BIG when the timeout
   ends.
 - Old: power off and Set LE off clear the advertising sets before a
   BIG is terminated, see above.
 - Old: when the advertising SID of a BIG is the one of another
   instance, hci_start_per_adv_sync() goes on with that instance but
   keeps the instance number of its caller for the commands. With
   patch 5 such a BIG fails with -EINVAL where it ran without its
   BASE before. The pending mark is cleared on the instance found by
   SID.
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
   it fires (hci_cmd_timeout() calls hci_cmd_sync_cancel_sync()).
   The command after the one which timed out can then fail with
   -ETIMEDOUT, or the late answer is taken for the next request
   ("Invalid response length"). I can send a case for it if that is
   of use.
 - MGMT_REVISION is not changed.

Patch 2 replaces the fix I sent on its own after v1 ("Bluetooth:
hci_sync: Disable PA before removing an advertising set"): that one
can be dropped. It stands on its own and has a Fixes tag; a backport
needs adv_instance_list_copy() (d7e77168da34). Patch 3 changes
add_adv_complete() for every instance, not only for periodic ones;
it has no Fixes tag and can be sent on its own if you prefer that.

Tested in two ways.

With the BlueZ emulator: the BlueZ series (v6) has 73 mgmt-tester
cases for the series (77 in v5: the 8 cases for an instance whose
advertising has timed out are gone, 4 are new) and 2 iso-tester
cases. mgmt-tester passes 603 of 603. The other testers pass: iso
215, l2cap 154, sco 30, ioctl 28, rfcomm 13, mesh 10, 6lowpan 9, smp
8, userchan 4, bnep 1. No KASAN or lockdep reports.

With a real controller, in QEMU: the Nordic SoftDevice Controller on a
simulated nRF52 (BabbleSim), with Zephyr's periodic_sync_rsp sample as
the responder. Plain periodic advertising: the train starts, its data
is set and changed while it runs, the instance is removed. PAwR: the
train starts, the responder is connected and synchronised by PAST,
and the responses arrive; of 91 data requests in 8 s, 86 are answered
in time and 5 are late, behind the commands which set up and close
the connection. Suspend is tested with the emulator only.

The Bluetooth code builds with W=1 without warnings, every patch
builds on its own. I could not run sparse, a 32-bit build or an LLVM
build here.

The BlueZ side (doc/mgmt-protocol.rst, btmon decoding, btmgmt
commands, emulator and tests) is posted as
"[RFC PATCH BlueZ v6 00/14] Periodic advertising and PAwR over MGMT".

v5:
 - The 13 findings of Sashiko on v4. An instance with a timeout
   cannot be made periodic; "Bluetooth: hci_event: Keep a periodic
   instance after its timeout" is dropped. Remove Advertising is
   Busy for the instance of a BIG (patch 2). Patches 1, 3 and 5 are
   those of v4 (there 1, 4 and 6). Rebased.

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
  Bluetooth: hci_sync: Disable PA before removing an advertising set
  Bluetooth: MGMT: End an advertising command for its instance only
  Bluetooth: MGMT: Add Add Periodic Advertising Parameters command
  Bluetooth: MGMT: Add Add Periodic Advertising Data command
  Bluetooth: MGMT: Add PAwR subevent data and response reports

 include/net/bluetooth/hci.h      |  59 +++
 include/net/bluetooth/hci_core.h |  27 +
 include/net/bluetooth/hci_sync.h |   7 +
 include/net/bluetooth/mgmt.h     |  92 ++++
 net/bluetooth/hci_event.c        |  91 ++++
 net/bluetooth/hci_sync.c         | 326 +++++++++++-
 net/bluetooth/mgmt.c             | 871 ++++++++++++++++++++++++++++++-
 7 files changed, 1425 insertions(+), 48 deletions(-)

-- 
2.47.3

