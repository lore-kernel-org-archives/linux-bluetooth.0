Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652629;
	b=oZwGUMFn5ANMJw9fNfwLTQVSSWKoRawFFBeIGkEeIbqJ+dFBJzKhqkwYesl/pBqm0HQu
	 97nBTxRzqG7rfL4zTb2qozJ1eFF/EnzOmT1az6vmpz+UZ3+fAslNOtBr0a/BZ5vSh7Mby
	 zA9v7UHi6GHkm9MlemSyYcrQe4fon9Td+PmP3U/W6uCAhFlRp6WHbNraLIA+a0Yen5iW4
	 Yr76FV/CFUBCugJhUZaAPsiBWvn0HUHqg5+OiwhxgQASuSQcdttjWKCtRLd9UeQyRPHJB
	 +byjkE66Gg6FIJvlUuZ0xUdp0qqgXog4qt2qTlQwl9nMH9Nyb/nA4PkrEEIAcDTt7ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2GUlwYJkbAIVY+IYlcrPXcIs20vuBX9zk2T0ypAO9PM=;
	b=QHXJMCOpIi6RpDKw9fI4AVd56zpl4EwL/XVjpphL9ZThrRnowrl2Hqh8npGxzM07AhXw
	 dnv5MZliJR/ZkOHA5kpTzwCtymi54YGr4ECfLUhTzGnZnhMsZL3K4HaUOJ/b642oxkUMm
	 jz69D9XK8pPg+4FU2TcS25w4q5VqzlqLc2GJL8G0f4XUjXrkx+2v/ZLIHM6lZ4jzuRsS3
	 Hhyjqsvk4szMDWa4qw9vVD3bR9M+FEOhqvz++MG2lkwp3G78Uh95OGCrwsy7R0TzNPo54
	 x5ZKmcpaj8bUz7y45qds+RALHn566oukRa1fFaQLtI2OLouLjINsorlTHZGJyP2tCdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jwAJ2eqD;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA58C606A322
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 14:10:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA58C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jwAJ2eqD
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a440c9e13aso547908f8f.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 06:10:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796652627; x=1797257427; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2GUlwYJkbAIVY+IYlcrPXcIs20vuBX9zk2T0ypAO9PM=;
        b=jwAJ2eqDM8PHs71nnNH4o+42p9qxhojZO6GcF0Vv7OYW1Ci7ug5vqgn2n8c6ytFilX
         Z56ZWT5ekux2zhKcBzwOiyealzu2nxzHj1q384QgoRY7SHEXwgDYJMutYDJVwvXnmDEZ
         yUUwGsbJ5Dwq2gEoqbq7tn2aHY8t/VSljHzhOvhsEJWFx6+7KUWuAgfeUMOmL07nfrFN
         SRHcRef/HKpySB3/puyqYsVsYMqzLveS51xr1JblcZpqK6bw00uvf8OuzR1NhRDYRj5c
         AtpWLeKIRKeuv2lgDZOJPyU+oCTYQyloViwUhqjhouqyYat5vSl2MRFGCaAbUmGqppgv
         XbCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652627; x=1797257427;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2GUlwYJkbAIVY+IYlcrPXcIs20vuBX9zk2T0ypAO9PM=;
        b=hhRjpCcLL+BAmoXmNs6eHH4SJSv/M11BlkFJ+8GfgXS5ZPJGda83SgWXs609RK5NV4
         ikVj0GOhiCVQ5HOg8ZiopFRKggjAd9Y71WxFXoIzQTs7EU2V1YvR55VVm/JKLT1wc8F3
         6s1K6Ks2h5n8DetZWYdsxTJFm2qd9BYQJ2KRQiD4IY3BboCDCgDvT0E3MFcXdvYF7Aoy
         fCtV0gxKYfgTUHaawEc2RxwrJs7hOB08A+k6aIPJWumHo0I0n1E9OZ7jxo0CS2cEXarF
         6EjeSU5+/suNNbf+E8MzSOaFWKH/ktrf978GHeGa9hWDwRmmRF8wRik5zA6/V8mdMQ9J
         oKAg==
X-Gm-Message-State: AB4q+uGtxtGZYScF+1/iB4b9IXyi/8ShuZfwvkItiyEbnnSeOBmc4NxI
	W0iA60Yy20hmDNk+XJw6CSLli88GF1kDN/RlsZxUCQAcnxXpDIccQ3J2SJU9UugF
X-Gm-Gg: AZFdTZfIvgnCpy2e7DSKdWVbPcPCivkPSrFrorJxdTCvjhv4Rq6RCz8DyWfSsnB1Bco
	2zpC747pjUNt/041wbbmqi601S0hGFijROIsAWzDyc5BwSxQaZmqDgB88G1HmIArejkq6lRSG3M
	bnr8W+uEO3LjSjy9Hfgg8jDN0+hn0Yyj0QGKo1TfGhSlQWY3/ucDzESkx4HT9/hZVZyMOk7G4xe
	rovHscnH9/322wAECkY10Jret6pzYd5oME4lOjdUsqrcKsP4/pHjvgSzQTsRLiP5+vLsQFJKyeo
	MUMQEACYLPGlAYsnz9zX6HR8urMwJeDzS1Go3Gt1tR1aouYA7782ygkhjxVAuDlyHXZ6/CtrmHz
	k8U2Pk7F3Q1weLH6iwuYDHOToBSyRJlWK6IIAErMy2dVHcYXH61PM1jPDw4I4eFA/rveps14KGX
	9b+jHyWagCXAlfyLNaS1NvfTmbNJO1nzJ7hCltmJstv4yNDeb+RbHA6AvnRRvXDNPu2hMLmAmYa
	qhRNohKDJ01A53Cqad8xa4CcmfRhrn0JYyp0H5POMI4QXo/V67bnLJo4uTHzVCexYUDs9uYy6Zv
	3VinHhisYePWLGrXc+JOfggfZiUh8CId1N8ONw05bRMpbCiB7A==
X-Received: by 2002:a05:6000:4911:b0:490:3f9a:5173 with SMTP id ffacd0b85a97d-4d42ea813dfmr15618787f8f.4.1796652624997;
        Mon, 07 Dec 2026 06:10:24 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b3a9:da00:24e5:3777:bcfb:6457])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435dbccsm25668072f8f.47.2026.12.07.06.10.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:10:24 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: luiz.dentz@gmail.com,
	Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v3 0/6] Bluetooth: Periodic advertising and PAwR over MGMT
Date: Mon,  7 Dec 2026 15:10:04 +0100
Message-ID: <20261207141011.388219-1-rolandschober1968@gmail.com>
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

v3 of the RFC for periodic advertising and the advertiser side of
Periodic Advertising with Responses (PAwR) over MGMT. It follows your
answers to v2 and the review of Sashiko, which had 23 findings on v2.
The commands, the events and their parameters are those of v2. What
they do, and in which state they are refused, has changed.

What is different from v2:

 - Periodic advertising is enabled by Add Extended Advertising Data,
   after the advertising set, and no longer by Add Periodic
   Advertising Parameters. A step which fails later can then not
   leave a train behind in the controller.
 - An instance with a timeout and a train is kept when the timeout
   ends (question 6 of v2): no Advertising Removed, the train and its
   data requests go on, Add Extended Advertising Data starts the
   advertising again and Remove Advertising ends the train. Over MGMT
   every periodic instance is created with Add Extended Advertising
   Parameters first, so none is "created solely for periodic
   advertising". The queued removal of v2 is gone, and with it the
   races Sashiko found there.
 - Set Periodic Advertising Subevent Data is queued with
   hci_cmd_sync_queue() and has a pending command with a completion
   callback (question 2, see below).
 - The kernel checks before anything is sent (question 3): the PAwR
   parameters against each other and the interval, and the entries of
   the subevent data against the subevents and the response slots of
   the instance.
 - The handlers only check and queue. The queued function takes the
   values from the command, checks the instance again under
   hdev->lock, and puts the old values back if the controller refuses.
 - Add Periodic Advertising Parameters is refused with Busy while the
   instance advertises or its train runs, while global advertising
   uses its advertising set, and for the instance of a BIG. Add
   Advertising and Add Extended Advertising Parameters are refused
   with Busy for a periodic instance: it has to be removed first.
 - A periodic instance gets an advertising SID no other instance has.
 - The two events stay as they are, to all MGMT sockets (question 5):
   Advertising Added and Advertising Removed do the same.

Question 2, the delay of a queued Set Periodic Advertising Subevent
Data. You were right: it is not the scheduling, it is an entry of the
queue which waits for an event. Measured from the btmon timestamps of
the data request event and of the command which answers it, with
btmgmt answering every request at once (min / median / max):

  emulator, nothing else going on          1.2 / 1.9 / 2.4 ms  (19)
  Nordic controller, nothing else going on 0.6 / 1.3 / 5.6 ms  (96)

With one LE connection set up, updated and closed while the train
runs (Nordic controller), 82 of 89 answers were as fast as above and
7 waited 43 to 298 ms. The queue was held by LE Extended Create
Connection (46 ms), LE Read Remote Features (244 ms), LE Connection
Update (347 ms) and Disconnect (51 ms), each until its event. The
controller refused 4 of the 7 as late. On the emulator, a broadcast
sink for a broadcaster which is not there held the queue for 35 s in
hci_le_pa_create_sync(), until its timeout; no answer and no Remove
Advertising went out in that time.

hci_send_cmd() in v2 avoided the wait, but its Command Complete ends
the wait of the entry which waits for an event, as Sashiko found. So
v3 queues the command and takes the late answers: the application
gets the error, and the controller asks again for the next periodic
advertising event.

Questions:

1. Is there a way to send a command while an entry of the queue waits
   for an event? If not, are the late answers acceptable to start
   with?

2. Add Advertising and Add Extended Advertising Parameters for a
   periodic instance fail with Busy, and Remove Advertising is the one
   way out. They would replace the instance while the controller
   still has its train. Is Busy what you would expect here?

3. User space cannot see whether the controller supports periodic
   advertising and the PAwR advertiser, other than by Not Supported
   from the commands. Do you want a bit for it, and where: in the
   settings, or in the flags of Read Advertising Features?

4. From v2, open: the controller's Too Late error (0x46) reaches user
   space as Failed. It stays that way unless a status of its own is
   wanted.

The findings of Sashiko on v2, in the order of its review, and what v3
does for each:

Patch 2 (hci_sync: Disable PA before removing an advertising set)
  1. Handle 0x00 is missed when the function is called with instance 0
     on a controller with a single set: the periodic advertising of
     the instance which uses handle 0x00 is disabled then.
  2. An array of HCI_MAX_ADV_INSTANCES is too small for a controller
     with more sets: the instances are listed with
     adv_instance_list_copy().

Patch 3 (hci_event: Stop PA when an advertising set times out)
  3. (High) The queued removal also removes an instance a BIG runs on:
     nothing is removed any more. The instance is kept and marked as
     expired, that of a BIG as well.
  4. The instance stays behind if the queued removal fails,
  5. the queued removal races with a MGMT command for the instance,
  6. and each further event queues a removal again: there is no
     queued work any more.

Patch 4 (MGMT: Add Add Periodic Advertising Parameters command)
  7. (Low) The command cannot grow: it is registered with
     HCI_MGMT_VAR_LEN and may be longer than its parameters, as Add
     Extended Advertising Parameters may. It has no flags field; see
     question 3.
  8. A train which is enabled here goes on if Add Extended Advertising
     Data fails later and the instance is dropped: the train is
     enabled by Add Extended Advertising Data, after the set, and a
     periodic instance is not dropped when a command for it is
     refused.
  9. As 2.
 10. After a command which the controller refuses, host and controller
     differ: the instance is left as it was, and the extended
     advertising parameters of an instance which was not periodic are
     set again.
 11. The PAwR parameters are not checked: they are, against their
     ranges, each other and the interval. The check is the one of the
     BlueZ emulator. For a single subevent or a single response slot
     it is wider than the ranges of the HCI command, where the
     interval and the spacing have no meaning.
 12. No adv_busy() check: added.
 13. A scannable instance is not refused: it is, and so is scan
     response data for a periodic instance in Add Extended Advertising
     Data.
 14. Race with Set Advertising on a controller with a single set: the
     command is refused with Busy while global advertising uses the
     set, in the handler and again in the queued function.
 15. The instance is changed before the command is queued, also that
     of a BIG: it is changed in the queued function, with the values
     of the command, and the instance of a BIG is refused.
 16. All trains have advertising SID 0: a periodic instance gets a SID
     which no other instance has.

Patch 5 (MGMT: Add Add Periodic Advertising Data command)
 17. Success if the instance is gone when the command runs: it fails
     with Invalid Parameters.
 18. No mgmt_le_support() check: added.
 19. No adv_busy() and global advertising checks: added.
 20. The data is copied into the instance before the command is
     queued: it is copied in the queued function, after the instance
     was checked again, and the old data is put back if the controller
     refuses it.

Patch 6 (MGMT: Add PAwR subevent data and response reports)
 21. The events of handle 0x00 are dropped while advertising is
     paused: they are forwarded for the instance which has subevents
     on that handle, whether it advertises or not.
 22. The pending command stays if the controller does not answer, and
 23. (High) hci_send_cmd() ends the wait of a queued command: the
     command is queued and completed by its callback. This also
     closes the "known gap" of v2.

After that I had the series reviewed again here, and ran Sashiko on it
locally (0.9.7, with another model than sashiko.dev uses, so its
result there can differ). That changed a few more things:

 - Patch 1: the two events are named HCI_EVT_LE_*, as the events
   around them are.
 - Patch 2: Set LE off forgets the instances without a command to the
   controller. With a train running, the next power off then failed.
   Periodic advertising is disabled before the instances are
   forgotten. If disabling it fails, the removal goes on.
 - Patch 3: a BIG which takes an expired instance clears the mark. An
   expired instance is no longer the current instance, and Add
   Extended Advertising Data clears the mark only when the data is
   set.
 - Patch 4: if the controller refuses the parameters of an instance
   which was periodic already, the SID of its set is put back as
   well.
 - Patch 5: an AD structure which does not end within the data is
   refused.
 - Patches 5 and 6: Not Supported without the controller features.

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

 - a way for user space to see the support (question 3), a properties
   field (TxPower in the train), a MGMT status for Too Late;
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

 - Suspend pauses advertising but not a train: the data requests of a
   PAwR train keep coming.
 - On a controller with a single set, instance 1 and global
   advertising share handle 0x00. Set Advertising on while instance 1
   has a train is refused by the controller but answered with
   success, and directed advertising removes the set with the train.
 - MGMT and ISO broadcast share the instance numbers. A BIG can take
   an instance over which MGMT made periodic (it becomes plain
   periodic advertising), and Remove Advertising for the instance of
   a BIG removes its set. With patch 3, an instance with a timeout
   which MGMT added and a BIG took over stays when the timeout ends,
   without Advertising Removed; before, it was freed under the BIG.
 - Answers which wait behind a held queue are all sent when it is
   free, and each one the controller refuses logs an error.
 - The instances are not reset when the controller is closed without
   being powered off, so an instance can be marked for a set the
   controller no longer has. Old, but periodic_enabled is one more
   mark of that kind; patch 2 does not let it stop the removal.
 - Old gaps which Sashiko touched and which are not changed:
   add_ext_adv_params_complete() sends no reply when the instance is
   gone, and add_adv_complete() removes all pending instances when
   one command fails. The second one also takes a periodic instance
   which is still pending when the controller refuses Add Extended
   Advertising Data; only the checks of the handler keep it.
 - MGMT_REVISION is not changed.

Patch 2 replaces the fix I sent on its own after v1 ("Bluetooth:
hci_sync: Disable PA before removing an advertising set"): that one
can be dropped. It stands on its own and has a Fixes tag; a backport
needs adv_instance_list_copy() (d7e77168da34). Patch 3 changes nothing
for an instance without periodic advertising.

Tested in two ways.

With the BlueZ emulator: the BlueZ series (v4) has 61 mgmt-tester
cases for the three commands, 33 before. New are cases for each check
and each Busy state, a second instance with its own SID, the timeout
(the instance stays, the requests go on, the advertising is started
again, Remove Advertising ends the train), Set Powered off and Set LE
off with a train, and removal and power off after a refused command.
mgmt-tester passes 591 of 591. The other testers pass: iso 213, l2cap
152, sco 30, ioctl 28, mesh 10, smp 8, userchan 4. No KASAN or
lockdep reports.

With a real controller, in QEMU: the Nordic SoftDevice Controller on a
simulated nRF52 (BabbleSim), with Zephyr's periodic_sync_rsp sample as
the responder. Plain periodic advertising: the train starts, its data
is set and changed while it runs, the instance is removed. PAwR: the
train starts, the responder is connected and synchronised by PAST,
and the responses arrive; of 90 data requests in 8 s, 86 are answered
in time and 4 are late while the connection is set up (see above). An
instance with a timeout of 2 s and a PAwR train: the controller sends
LE Advertising Set Terminated and goes on with the train, the
instance stays, 61 requests are answered, Add Periodic Advertising
Parameters and Add Extended Advertising Parameters fail with Busy,
Add Extended Advertising Data starts the advertising for another 2 s,
and Remove Advertising disables the train and removes the set. No
request comes after that.

The Bluetooth code builds with W=1 without warnings, every patch
builds on its own. I could not run sparse, a 32-bit build or an LLVM
build here.

The BlueZ side (doc/mgmt-protocol.rst, btmon decoding, btmgmt
commands, emulator and tests) is posted as
"[RFC PATCH BlueZ v4 00/12] Periodic advertising and PAwR over MGMT".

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
  Bluetooth: hci_event: Keep a periodic instance after its timeout
  Bluetooth: MGMT: Add Add Periodic Advertising Parameters command
  Bluetooth: MGMT: Add Add Periodic Advertising Data command
  Bluetooth: MGMT: Add PAwR subevent data and response reports

 include/net/bluetooth/hci.h      |  59 +++
 include/net/bluetooth/hci_core.h |  27 ++
 include/net/bluetooth/hci_sync.h |   7 +
 include/net/bluetooth/mgmt.h     |  92 ++++
 net/bluetooth/hci_core.c         |   1 +
 net/bluetooth/hci_event.c        | 111 ++++-
 net/bluetooth/hci_sync.c         | 200 ++++++++-
 net/bluetooth/mgmt.c             | 730 ++++++++++++++++++++++++++++++-
 8 files changed, 1195 insertions(+), 32 deletions(-)


base-commit: 2892a50b803affec7150e401867f729e9ae17169
-- 
2.47.3

