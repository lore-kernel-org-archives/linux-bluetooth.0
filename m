Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824758;
	b=xvSiDCYCMyUWThRViaxkx3snNe4ZodpaLlCs7syTq6f9nhnFhd3C2GT7vyNYpV+pM2Fp
	 5OlfmAA+5Ykh8n6r820gFt0Rtl82Mo7SFqki0MojC+b6QQWGqmOyDiAnAL0js4S0j72zw
	 jJDsMzpMtD3ifVUIUbO23VgHtw5XYPGRqLQ4nYJAiJxh6qHqVOEsxwmt6koRz+InB/WI3
	 m1U403Mcj/Us3Pa/qDgd4XRthXec4SHB73jxvsqZIaf/bF5pOEkpv3jJHiFe2p/eq0VZq
	 6f82oEHNliaQijpKwNUJNm1GHK4tgRWc0q4IPFAebqTjsY5dgu0TOXthcxd8fk/0gbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ELi4x0VkqG9fjoUcj2XJJkDB+Rrs//O6PEvtxChvDFI=;
	b=ZWxm9eTk8pGacLs7DE3tl11/J4tTuSewbFLQYT1ERwz8EjaDtFYlUKk07xDLWC8qN2kZ
	 sZaFDNCdRcXi4Tf8PjLSplUtrMW6z0WXTbqlaB48LLWkb4IBcE0MLe8mlxcKcnjfdlTqr
	 cqIR0zXWqRwGtgT1xPjp3Sw79eYTL35XtchMiysLXg1rHxT/ZjtcPK00rQATB9mZ9MlG1
	 gCW2IMxuepHSOB5RtQvjFGVn/8rA5qEqY4CkWKSzU5NY4Vjbb+6Eg5ngpIW7dU0T2eDjY
	 ZRgwzyzW4eHDlMPMAZU/e+Ax5VYbVlreQTwcE8veeZj7myH5ro/P2NvFdiGPsfBLRvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ckv7sP4z;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 918E3606A330
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 13:59:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 918E3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ckv7sP4z
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4af52002471so752935e9.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 05:59:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796824756; x=1797429556; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ELi4x0VkqG9fjoUcj2XJJkDB+Rrs//O6PEvtxChvDFI=;
        b=Ckv7sP4zswkYudnGAZdE2MOUUM5EG4+oG4lAbEw6QNxcu9Te4e5BjHenizqlcaAHNg
         ItN8qaUw9L5HuWG524nrun2JBkHsO4jtUWei+xj6MqtuYMpcmCwF8cjC249jT3Uhc6OL
         ICL0sCQPb+YF7zfeKGXPxIm6/i1lCN3Lg4MMtCeyuVNagrrTmamsRo7i8GNRb5FDQ3tD
         Vkb69k3L38DBG5eAcxNe92Rz49vOBaSBuNLHsqrQT9QuL9uQ+bgZvFQeXVX2K+uyoAOT
         9WEXJ5CzebauMGb+EfCVkLBWlsUcix6/TCqG5cENq+GHWw7lWJn10yrJm9WOEyT2HO5X
         Bz6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796824756; x=1797429556;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ELi4x0VkqG9fjoUcj2XJJkDB+Rrs//O6PEvtxChvDFI=;
        b=FFf0A0SPnLz0uBJQ/dsHQJFVmBHqS4mjbPQtenYawIhE4Gc9MVhqg566xOhAYKcJ+m
         PMxL2fzuIaskLLFoK7eepMhGRvjhVpYvo032KHRKY9ZwZPgQLZbsTFvXuLE2AM7lRR3y
         7Hm35EqUp4MgL+ZUvu8xZrfCyg3k7GFzqmqh1/MoCVV9IiaYeWjR5N/f//EzGcV6Ewnn
         rOyvS0gvws1ggNQq4hJxcaeLsrP3L+b77dO12ioCmw3eI42oCWWbO7dW/BlbnNn7mJsp
         9Ocq6p6SMEcCKsN+LewrCQH5+N50IhDSRFVQy1m18pm6JM5EYh1W554nQ6U23n/rOcy6
         UZVg==
X-Gm-Message-State: APuU4Z8y55bjJ83aQe8+Wy7bklDj1MXtU2ZUfOS4twev6oh0inVU5Vnh
	WFaoCnPRLf3M4JmepQ2uX4aktFtiDhOvf0V7YIITF5kkOfT2y77SfHswVYfHytwlG2w=
X-Gm-Gg: AZFdTZe+asoREZxP7Vvulri23Lzvnk4wPO+TihAXurS+RScvcQg92xNzVvG2BuXmN3F
	+ssfljcwMj+72768XP7vQPyaTGoZxTxf/uwzXU5FUaOqdiW43TTwWvoM7oB//8m4Q0vVTXLFTUR
	XCybLq0JNrTyA61XNEXg10B999/phJpasLkq0DP5bka4zMNmD4kjW4JHFbpDdHjZFy0rcg46ffD
	DINxX2B6DUQCqbJhXHxvR+cslGshN/q+RNPTkEsGlaT+JcN4Ro06yFv1sh3IHjOONeAdbesSv7P
	LdKjZ8Wy7IfYP/ozujslM5/poAE+fXsv066aDlWz/l6wrg/cNxiphHPYlb0z0/oc8aEEI3pOUlt
	crl+f2TPBXw++XMpHp98r6+xHSYEIFpFfdmWJ38pYK16KljkunuOwWJUet6qLrMZaTjH7SVDniS
	IJz0vcQYAZuKqiI9TQDdLAvP6ZW8eEXBO2T+eY8S03l2hjeRWyKTA89K6DCrAx7iE77kEw7yrq/
	b945JdyGh7cjkNMHqBwCCoTLCrsyEqDbBuWEpPRKxWik9MyINtF+EcERLJ4cMg8GnS3Zc/R0MNo
	XenN/mktlqSFBT9qPrWU1EPxgYfCL1D18IeBwiFKSca75o9gT/ZF
X-Received: by 2002:a05:600d:4443:10b0:4bb:b884:7ec6 with SMTP id 5b1f17b1804b1-4bc0ee4b33dmr33001205e9.0.1796824755501;
        Wed, 09 Dec 2026 05:59:15 -0800 (PST)
Received: from localhost.localdomain ([2a01:599:c22:9fef:ea71:3360:4de9:2d77])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11ceaa10sm36897445e9.6.2026.12.09.05.59.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:59:15 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v8 0/6] Bluetooth: Periodic advertising and PAwR over MGMT
Date: Wed,  9 Dec 2026 14:58:41 +0100
Message-ID: <20261209135847.692804-1-rolandschober1968@gmail.com>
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

v8 of the RFC for periodic advertising and the advertiser side of
Periodic Advertising with Responses (PAwR) over MGMT. It answers the
16 findings of Sashiko on v7 (15 Medium, 1 Low): 6 on patch 2 and 10
on patch 4, none on patches 1, 3, 5 and 6. The commands, the events
and their parameters are those of v7.

What changes, in short:

 - Power off deletes the BISes of a BIG once the BIG is terminated,
   and leaves a BIG as it is if LE Terminate BIG did not get through
   (patch 2). v7 cleared HCI_CONN_BIG_CREATED before the command and
   left the connections to hci_disconnect_all_sync(); the v7 cover
   letter named that as a known limit.
 - A BIG which ends removes only an advertising set it made its own
   (patch 4).
 - The checks for a BIG also see a BIG on the advertising set 0x00,
   which has no instance (patch 4).

What user space can notice, compared with v7:

 - If Set Powered off fails after a BIG was terminated, the BIS
   sockets are disconnected.
 - A BIG which is refused for the advertising SID of a MGMT train no
   longer removes the instance it asked for.
 - With a BIG on the advertising set 0x00, Remove Advertising for all
   instances is Busy before anything is disabled, and Set Advertising
   is Busy.
 - Add Periodic Advertising Parameters is Busy while a BIG is queued
   for the advertising set of the instance.
 - Power off sends no Advertising Removed for a periodic instance
   which still waited for Add Extended Advertising Data.

Sashiko:

As before, I first wrote a tester case for each finding which can be
staged, and changed the kernel after the case had failed. Three cases
are new. Ten findings are changed from reading: they are races, or
need an error I cannot produce with the emulator. Two are old and
stay, and one I think is not right.

Patch 2, six findings:

 - "a failed power off leaves BT_CONNECTED BISes with destroyed
   handles": confirmed by an iso-tester case (LE Clear Advertising
   Sets is dropped, Set Powered fails, the BIS socket is still
   connected), fixed. hci_terminate_bigs_sync() deletes the BISes of
   a BIG with hci_conn_failed() once the BIG is terminated, as
   hci_disconnect_all_sync() does later.
   That includes a BIS which is kept open for a socket to bind to it
   again; this part is from reading, a review of the change found
   that the first version of it left such a BIS behind.
 - "HCI_CONN_BIG_CREATED is cleared before the result of LE Terminate
   BIG is known": from reading. The flag is cleared after the
   command, with the connections. On a negative error nothing is
   changed and the power off ends.
 - "the loops ignore -ETIMEDOUT and -EINTR": from reading. Both
   helpers return any negative error. A status of the controller is
   still passed over, for the reason in the comment.
 - "the scan under rcu_read_lock() races with
   hci_le_create_big_complete_evt()": from reading. The scan and the
   deletion hold hdev->lock.
 - "a BIG whose last BIS is already unlinked, with
   terminate_big_sync() queued, is missed": right, and old: on master
   the power off disables nothing in order either. Not changed, see
   the known limits.
 - "an LE Create BIG which has not completed is missed": the same.

Patch 4, ten findings:

 - "terminate_big_sync() removes an unrelated instance when the BIG
   was refused": confirmed by an iso-tester case (a train on instance
   1, a BIG for instance 2 with the SID of the train: instance 2 was
   removed), fixed. A BIG which ends removes the set of its instance
   only if it made that instance periodic. That also covers a BIG
   which was closed before its turn.
 - "hci_big_per_adv_enabled() and adv_set_0_periodic() miss a BIG on
   instance 0x00": confirmed by an iso-tester case (a BIG on set
   0x00 and an advertised instance, Remove Advertising for all: the
   advertising was disabled before the controller refused), fixed.
   Both ask hci_adv_set_has_big(), which is adv_has_big() of v7,
   moved.
 - "instance 0x00 touches handle 0x00 once the periodic instance no
   longer waits for its data": from reading. Instance 0x00 is never
   advertised on the set of a periodic instance. The case I wrote
   (one set, a running train, Set Connectable, Remove Advertising)
   passed before the change, as the current instance is 1 there; the
   path of the finding needs a connection which ends, and I did not
   stage it.
 - "hci_start_per_adv_sync() checks and claims the instance in two
   steps" (two findings): from reading. The instance is checked
   again under hdev->lock where it is made periodic.
 - "add_periodic_adv_params() does not ask adv_has_big()": from
   reading. The command is Busy while a BIG has or is queued for the
   advertising set. It is asked when the command is accepted, not
   again at its turn: a BIG which is queued after the command is the
   one which is refused.
 - "adv_set_0_periodic() misses a queued command and a queued BIG;
   Add Extended Advertising Data tests adv->periodic": from reading.
   Both see the mark of a queued command now, and the first one a
   BIG on set 0x00.
 - "the rollback in add_periodic_adv_params_sync() does not check
   the mark": from reading. It leaves an instance with another mark
   alone.
 - "Advertising Removed for an instance which never had Advertising
   Added" (Low): from reading. Not sent for a pending instance.
 - "per_adv_params_valid() should multiply by Num_Response_Slots -
   1": not changed. Core 6.3 Vol 4 Part E 7.8.61: "The
   Response_Slot_Spacing shall be less than or equal to 10 x
   (Subevent_Interval - Response_Slot_Delay) / Num_Response_Slots."
   The check is that sentence.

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
   series only keeps them off the set of a periodic instance.
 - After power off, the work which the deleted BIS connections queued
   (terminate_big_sync()) still runs, as on master. It finds no BIG
   to terminate and no instance.
 - If the controller answers LE Terminate BIG with an error status
   at power off, the BISes are deleted all the same. The BIG is then
   unknown to the controller, or the reset at the next power on ends
   it.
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

 - Old: power off finds a BIG by the connections which have
   HCI_CONN_BIG_CREATED. If the last BIS was closed just before, its
   terminate_big_sync() is queued behind the power off; if LE Create
   BIG has not completed, there is no flag yet. In both cases the
   periodic advertising is disabled first and the controller may
   refuse LE Clear Advertising Sets, so that the power off fails, as
   on master. Closing that needs the state of a BIG apart from its
   connections, which I would not add in this series. From reading,
   not tested.
 - Old: a BIG on the advertising set 0x00 has no instance, and
   nothing in the host records its periodic advertising. It is not
   disabled when the BIG ends, nor at power off, where the controller
   may then refuse LE Clear Advertising Sets. The set is also removed
   for a BIG which was closed before its turn, as nothing tells
   whether the BIG had it. And once the last BIS is closed and
   terminate_big_sync() is still queued, no check sees the BIG. The
   series only keeps instance 0x00 and Remove Advertising off that
   set while the BIG has a connection. From reading, not tested.
 - Old: a BIG which asks for an instance that MGMT added and
   advertises takes it over, and removes it when the BIG ends.
 - On a controller with a single set, directed advertising removes
   the set with handle 0x00. While instance 1 has a train on it, the
   controller refuses that, and the directed advertising fails. From
   reading, not tested.
 - If Add Extended Advertising Data fails in the controller, the
   instance is dropped in the host only, as on master, and the
   controller keeps the set with its periodic advertising
   parameters, without a train. From reading, not tested.
 - Old: when a BIG asks for an instance which exists with another
   advertising SID, and a second instance has that SID,
   hci_start_per_adv_sync() makes the second one periodic but sends
   the commands for the first. On master the BIG is created with a
   train without data. Since patch 5 hci_set_per_adv_data_sync()
   returns -EINVAL for an instance which is not periodic, so this BIG
   fails, and the second instance stays periodic until it is removed.
   I left it: which of the two instances the BIG is meant to use is
   not mine to decide here. The series refuses the BIG if one of the
   two is a periodic instance of MGMT. From reading, not tested.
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

With the BlueZ emulator: the BlueZ series has 78 mgmt-tester cases
for the series and, with the three which are not posted yet, 11
iso-tester cases.
mgmt-tester passes 608 of 608. The other testers pass: iso 224, l2cap
154, sco 30, ioctl 28, rfcomm 13, mesh 10, 6lowpan 9, smp 8, userchan
4, bnep 1. No KASAN or lockdep reports.

With a real controller, in QEMU: the Nordic SoftDevice Controller on a
simulated nRF52 (BabbleSim), with Zephyr's periodic_sync_rsp sample as
the responder. Plain periodic advertising: the train starts, its data
is set and changed while it runs, the instance is removed. PAwR: the
train starts, the responder is connected and synchronised by PAST, and
the responses arrive; of 91 data requests in 8 s, 85 are answered in
time and 6 are late, behind the commands which set up and close the
connection. Suspend and the reset are tested with the emulator only.

The Bluetooth code builds with W=1 without warnings, every patch
builds on its own. I could not run sparse, a 32-bit build or an LLVM
build here.

The BlueZ side (doc/mgmt-protocol.rst, btmon decoding, btmgmt
commands, emulator and tests) is posted as
"[RFC PATCH BlueZ v8 00/14] Periodic advertising and PAwR over MGMT".
It still matches: the interface is the same, and its cases pass on
this version. I do not send it again for this round. The three new
iso-tester cases and two sentences in the document come with its next
version.

v8:
 - The 16 findings of Sashiko on v7. Power off deletes the BISes of
   a terminated BIG, keeps a BIG whose command did not get through,
   and ends at any negative error (patch 2). A BIG removes only an
   advertising set it made its own and checks the instance again
   when it takes it; a BIG on the set 0x00 counts for Remove
   Advertising, Set Advertising and Add Periodic Advertising
   Parameters; instance 0x00 is never advertised on the set of a
   periodic instance; no Advertising Removed for a pending instance
   (patch 4).
   Patches 1, 3, 5 and 6 are those of v7.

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
 include/net/bluetooth/hci_sync.h |  10 +
 include/net/bluetooth/mgmt.h     |  92 ++++
 net/bluetooth/hci_conn.c         |  16 +
 net/bluetooth/hci_event.c        | 100 ++++
 net/bluetooth/hci_sync.c         | 581 ++++++++++++++++++++-
 net/bluetooth/mgmt.c             | 869 ++++++++++++++++++++++++++++++-
 8 files changed, 1713 insertions(+), 50 deletions(-)

-- 
2.47.3

