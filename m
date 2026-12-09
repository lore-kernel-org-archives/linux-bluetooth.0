Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807103;
	b=aIGaIH6NrWbajnKituX+nAgjeeCqThFErkApVCqyT8psbIaqhyeo4K03SE/dL0kLc6kK
	 7dvgbVBn0cqH7QK1b1mvvpfRNddSIpVLpkhULqXqu0RP7bVza1PpfwpwlvILFoYKzp1Co
	 +FxJ+OglgzUu5qIHL0Qe5P6NAzukc3A2OIMh8bPXD4VQRjaNZXOnxKIqqT+lv4O0ZupFl
	 QP3Ev4woTVU7rKbnbToUUOBOTAXZQl5gEQ6tuYvPrRrwlGLFCi28hVF6f82UFujqRiwtF
	 WZSPVn5UCfzUQu7lZn/+zwMBwLx2aOlxsMyXWErxugKrUYQ6O+qO9ZuATdn/NIehO1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=T9KbocjHYmAUVBJ0C8H7oLDHRY0E90He0KAz1bmW/R8=;
	b=m9yKhu9xZwq4XKmQBh9IveQv++S++trtdEBmyZtd2GTTFyV/8goRkqxPyqTWJ9J0/63H
	 RE6l78bC+G3COIDmQACoTFk21sTjG/8jvADzfEPPVLYgARQ9+Kc/ZP6WMjcbfi7Ynjj7V
	 5gOY6CW3g7HuVGPI4iELMf0m/Ezv3DpbJJnq6UmCmUdEJB2hPMOunC1NQeEjD+uLE7KUf
	 UfeFtguuwrUnUvLGJ3m7PWPeLH6hgk3+LwyUtel1VxRmTRac+138+phdNe0X5N9pOATU0
	 +enFqEDR1s4hDUjDIlgPYzMQ5/BWsBRQPyC+u5H0MtFF8ZMWSnqOcHtjYVDA5Yua4SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mueMdM3O;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2E21606A32D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 09:05:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2E21606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mueMdM3O
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a35df85cc8so39824f8f.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 01:05:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807101; x=1797411901; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=T9KbocjHYmAUVBJ0C8H7oLDHRY0E90He0KAz1bmW/R8=;
        b=mueMdM3OT+yYdbAtmNlJWrrTtfKX3RJIOUcwLzRJOCqKGM07Nd0WonNRGyctySvSWR
         zk8DYG/veq1MPtY89yRaNknHvStp76LHE1CMhS4W4D93Y+LghQ0SdGvS1eYyna5jBE9I
         n6t7IhTW4h6Okgn07gXEWfpOFAO4ZPQ5azG/JRffnL0Fp0i4vUVHwaP0Rr9HHRf+QiQs
         nXyzSpceAlCQd/0OA2uZeH6Gp/ZZGZ9qenQYSPpW3NzTzrPpeNkGfgHwyOZ1AUxjs5uN
         znfX4u2JTNJK/HwZVp9VvtcZ4NQgkJvQNs+Lp5HIWh/1rjBVAyDineU/7Jpp97m+FOXa
         edtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807101; x=1797411901;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T9KbocjHYmAUVBJ0C8H7oLDHRY0E90He0KAz1bmW/R8=;
        b=VdlLxRGlcqwqZFid6xsDduU6rK0GDYkzBE2y9etTgJrR/tBJksyiUfRFXQBLHTtGvZ
         kioQCwQoyIGfdLjVRIFN/7Cjp+6t4XkxuWWXm6awSJ/gGFrEaED0DooWTZbV0PML3/ZM
         Bhb59qSviAPfr8aRA2eYZrFATUuJTkYNR7z5k6LzbXg7cWWRZc2wQmfxCWobWebWHS4c
         Vo0huymPQ5nz0HDlhQxzRJiqCtjcijJ9fcN32+szI6A3b6/fK7uBW0c8FjW/o06hz1gv
         aqcQyJFXwXkKaEDc/sOFF5tlkQQEsRXqCsB+r+Q8Cp1B11LyNGlhMogOyK9gkukg7YHd
         tDoA==
X-Gm-Message-State: AB4q+uG/+x7hj5fNsVon4LKLqotN5M7bT9J3/qfH5EoA5TgHMf6VHh8H
	+5/vqrxVqn+M+RPHqYys+Z+Ku45pyE14aI3TX2pCGEJHHwr1ewW8oHalPDnArtOyg4k=
X-Gm-Gg: AZFdTZeKfBwbRJJhgzvhBuZtK2FKnhkpKVuwkqCgZBjDG/4rvyNNtAZstpXWptx2QCB
	eau2dPxYwYVZBgNqlCxraI1mzBm1mn2NhdeTVmRg8MuGqM0r9QjWlSMM5meFdmprbZY1Nbh24cm
	afw4tX7phlXKxYFojpDMVWhBISeA4wL6aaQw2AV3T3GvDd/6VPi5R/lQHBatPHpX2gynaywIlmd
	paKKdDt/5ftjWFeGt8xk0SY8XP9lHXIsyRpRRkUxR6T9RZsPFtdZ4FyYEZhGywpA8Vu30QxElS0
	6ISRj8aSyeUrrz7QiMYVvCeUIUnMqjFgmBay5nqIvbw5D7RE5jW+ZMpA5Lm2ViKvstIz0o6T9d4
	pXask+PIl8dgcQO+ZtGWaNzcVedI34/hu4ynsjeLOfDztNipl/Gmw+cxDcOdP8It8KIRKiOgiae
	+ZwXUhv6fFiU42XPqoms7EOCHJ27QBxjPnOB2LDfvWIjqySdfXszhSkYY2DKLxc+ulJa5lhaSXG
	u29RbavnxLbYvxK5Zi+icTAD+HOspfrD3TX1hnIjQtDTsiM3mWiPysFak8ybF3m9eQahjWP45cd
	fWsvomFmv0h4U6YzKoL64u5o/rZBg46nRLM=
X-Received: by 2002:a05:6000:290b:b0:4ab:cb33:9b87 with SMTP id ffacd0b85a97d-4e0f87feeb6mr1111719f8f.5.1796807100707;
        Wed, 09 Dec 2026 01:05:00 -0800 (PST)
Received: from schinder.corp.hoffmann-group.com ([2003:8:2:4::5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b26bsm4719519f8f.28.2026.12.09.01.05.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:05:00 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v6 00/14] Periodic advertising and PAwR over MGMT
Date: Wed,  9 Dec 2026 10:04:35 +0100
Message-ID: <20261209090449.175073-1-rolandschober1968@gmail.com>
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

This is the user space side of the kernel RFC
"[RFC PATCH v5 0/6] Bluetooth: Periodic advertising and PAwR over
MGMT": a MGMT interface for periodic advertising and for the
advertiser side of Periodic Advertising with Responses (PAwR), with
emulator support and tests.

v6 follows v5 of the kernel series, which answers the findings of
Sashiko on its v4. The commands, the events and their parameters are
those of v5; patches 1 and 13 change, patch 14 is new, patches 2 to
12 are the same. What is different for user space:

 - Add Periodic Advertising Parameters fails with Invalid Parameters
   for an instance which has a timeout. In v5 such an instance and
   its train stayed when the advertising timed out, without
   Advertising Removed; most of the findings were about that state.
 - Remove Advertising fails with Busy for the instance of a
   Broadcast Isochronous Group, and for instance 0 as long as there
   is one. The instance is removed when the group is terminated.
 - An instance which waits for Add Extended Advertising Data stays
   when a command for another instance fails, also when that command
   was sent before the reply to Add Periodic Advertising Parameters.
 - A PAwR train which is set up while the controller is suspended
   sends no events until resume.

Patch 1 documents the three commands and two events in
doc/mgmt-protocol.rst; it is the place to comment on the interface.
Patch 2 adds the definitions, patch 3 the btmon decoding.

Patches 4 and 5 fix how btmgmt reads a byte array, which the new
commands use: the length with empty entries, and negative values.
Patch 6 adds three btmgmt commands: pa-params sends Add Periodic
Advertising Parameters, pa-data sends Add Periodic Advertising Data,
pawr-serve answers the subevent data requests and prints the response
reports.

Plain periodic advertising:

  btmgmt add-ext-adv-params -P 1M 1
  btmgmt pa-params 1 0x50 0x50
  btmgmt pa-data 1 0x05 0xff 0x59 0x00 0x01 0x02
  btmgmt add-ext-adv-data 1

A PAwR train with 5 subevents of 5 response slots:

  btmgmt add-ext-adv-params -P 1M 1
  btmgmt pa-params 1 0xff 0xff 5 0x30 8 0x50 5
  btmgmt pawr-serve 1 5 5 &
  btmgmt add-ext-adv-data 1

Patches 7 to 12 are the emulator:

 - Patch 7 adds the PAwR HCI definitions to bt.h. They are the ones of
   my btmon series "monitor: Decode Periodic Advertising with
   Responses", which is not applied yet; the patch is dropped here
   when that series is in.
 - Patch 8 gives the handlers which patches 10 to 12 extend a check
   of the command length.
 - Patch 9 keeps the advertising set when the duration of its
   advertising ends. The emulator freed it, also with periodic
   advertising enabled on it.
 - Patch 10 makes the emulator refuse to remove an advertising set
   while periodic advertising is enabled on it, as a controller does.
   The kernel needs "Bluetooth: hci_sync: Disable PA before removing
   an advertising set" for this, which is patch 2 of the kernel RFC.
   Without it the broadcast cases of test/functional/test_bap.py
   fail.
 - Patch 11 adds the PAwR advertiser to controllers of version 6.0 and
   later: the parameters [v2], the subevent data requests once per
   periodic advertising interval, and the subevent data command, which
   refuses data that was not asked for. Nothing is transmitted: the
   responder side and the response reports are not emulated yet.
 - Patch 12 makes the emulator refuse LE Set Extended Advertising
   Parameters which would make a set with periodic advertising
   enabled connectable, scannable, legacy or anonymous (Core Vol 4
   Part E 7.8.53). The Set Advertising cases need it.

Patch 13 adds 73 mgmt-tester cases. They need v5 of the kernel series;
on a kernel without it they fail. Patch 14 adds two iso-tester cases
for Remove Advertising with a BIG; they need patch 2 of the kernel
series.

Also tested with the kernel RFC in QEMU against the Nordic SoftDevice
Controller on a simulated nRF52 (BabbleSim), with Zephyr's
periodic_sync_rsp sample as the responder. That run covers what the
emulator does not: a synchronised responder and its response reports.

The D-Bus API is not part of this RFC; it follows when the MGMT
interface is agreed. For PAwR I expect bluetoothd to keep the data of
each subevent and to answer the data requests itself, since a D-Bus
round trip per request does not fit the controller's lead time.

v6:
 - doc/mgmt-protocol.rst: a timeout is refused for a periodic
   instance; Remove Advertising and the instance of a BIG.
 - mgmt-tester: 73 cases, 77 before. The 8 cases for an instance
   whose advertising has timed out are gone. New cases: the timeout
   is refused, Add Extended Advertising Parameters and Add
   Advertising sent before the reply to Add Periodic Advertising
   Parameters, and a PAwR train set up while suspended. The case
   "Add Ext Adv Params - Queued behind periodic" no longer holds the
   command queue by dropping an HCI command: after the command
   timeout the kernel cancels whichever request is pending, which
   made the case depend on timing. It now sends the second command
   on a second MGMT socket while the first is in the queue.
 - iso-tester: two cases for Remove Advertising with a BIG (new
   patch 14).
 - Patches 2 to 12: no change.

v5:
 - doc/mgmt-protocol.rst: Set Advertising is Busy on a controller
   with one advertising set and a train; Busy for Add Periodic
   Advertising Parameters unless the instance waits for its data; an
   instance which waits for its data is not advertised; no PAwR
   events while suspended.
 - Emulator: refuse legacy parameters for a set with a train (new
   patch 12).
 - mgmt-tester: 77 cases, 61 before. New cases for an instance which
   waits for its data (Set Advertising off, resume, a command for
   another instance, commands queued behind its parameters, a longer
   command which is not 0, advertising paused), for an instance whose
   advertising has timed out (Set Advertising off, Set Connectable
   with and without Set Advertising, a failed restart, Set Powered
   off), for Set Advertising on a controller with one advertising
   set, and for suspend and resume with a PAwR train.
 - Patches 2 to 11: no change.

v4:
 - doc/mgmt-protocol.rst: the changes listed above. Also: Add Extended
   Advertising Data takes no scan response for a periodic instance and
   keeps such an instance when it is refused; Add Periodic Advertising
   Parameters can be sent again before Add Extended Advertising Data,
   may be longer than its parameters, wants 0 for the PAwR values of a
   train without subevents, and fails with Busy for the instance of a
   broadcast (BIG); Busy while Global Advertising uses the advertising
   set of the instance; Not Supported for Add Periodic Advertising
   Data and Set Periodic Advertising Subevent Data; Add Periodic
   Advertising Data refuses an AD structure which does not end within
   the data.
 - mgmt-tester: 61 cases, 33 before. The expected HCI commands follow
   the new order: Add Periodic Advertising Parameters sends the
   extended and the periodic advertising parameters, Add Extended
   Advertising Data enables the set and then the train. New cases for
   each new check, for the second instance with a SID of its own, for
   the timeout (the instance stays, the requests go on, the
   advertising is started again, Remove Advertising ends the train),
   for Set Powered off and Set Low Energy off with a train, for
   Remove Advertising and Set Powered off after a refused command,
   and for periodic advertising data with a broken AD structure.
 - Patches 2 to 11: no change.
 - Rebased.

v3:
 - Emulator: check the length of LE Set Periodic Advertising
   Parameters [v2] (Copilot), and of the commands whose handlers the
   series extends (new patch 8). The handlers were then fed truncated,
   extended and random commands under AddressSanitizer.
 - btmgmt pawr-serve: tell the shell that the command stays running,
   so that the lines of a script after it are run (Copilot). Print a
   response report which has no responses.
 - btmgmt: refuse negative values in a byte array (new patch 5).
 - Emulator: LE Set Periodic Advertising Enable checks its handle. It
   is refused for a set which does not exist, and for a set other than
   the one with the parameters.
 - Emulator: keep the advertising set when the duration of its
   advertising ends (new patch 9). With the check above, a train on a
   set which was freed that way could not be disabled any more.
 - doc/mgmt-protocol.rst: subevent data which was not requested fails
   with Busy.
 - mgmt-tester: new case for an instance with a timeout and a train.
 - mgmt-tester: the "Sent twice" case uses an interval of 2 s, so the
   second answer is out before the next request. The "too many
   subevents" case breaks no other rule than the number.
 - Rebased.

v2:
 - btmgmt pawr-serve: do not write beyond the command buffer, send
   data which does not fit one command in several, check the arguments
   before the running configuration is changed, and replace an earlier
   pawr-serve instead of answering twice. Copilot found these four.
 - btmgmt: refuse numbers out of range, take the data from all
   remaining arguments, size the buffer which prints a response for
   the largest data length. Add patch 4 and the commands to
   doc/bluetoothctl-mgmt.rst.
 - Emulator: a refused LE Set Periodic Advertising Enable leaves the
   train as it is (Copilot). Check the response slot spacing against
   the subevent interval, refuse a command which names a subevent
   twice, and forget the subevents of a set which is removed.
 - Emulator: answer Command Disallowed for subevent data before the
   first request, for a second command for one subevent and for a
   subevent the train does not have, as the Core Specification lists
   it. v1 answered Too Early and Too Late, which are for data that
   misses its subevent in time; the patch with their definitions is
   dropped.
 - mgmt-tester: send the two commands of the "two commands" test
   without waiting for the first reply (Copilot), use a periodic
   advertising interval of 400 ms, which leaves time to answer, and
   add a case for a subevent the train does not have.
 - doc/mgmt-protocol.rst: a command takes the data of up to 15
   subevents.
 - The trace in the commit message of patch 3 is a complete excerpt.
 - Shorter subjects for patches 1, 3, 7 and 8 (now 1, 3, 10 and 11).
 - Rebased.

Roland Schober (14):
  doc/mgmt: Add PA and PAwR commands and events
  lib/mgmt: Add periodic advertising and PAwR definitions
  monitor: Decode PA and PAwR MGMT commands and events
  client/mgmt: Fix length of byte arrays with empty entries
  client/mgmt: Refuse negative values in byte arrays
  client/mgmt: Add pa-params, pa-data and pawr-serve commands
  monitor: Add PAwR HCI definitions
  emulator/btdev: Check the length of PA commands
  emulator/btdev: Keep the advertising set after a timeout
  emulator/btdev: Keep advertising sets with PA enabled
  emulator/btdev: Add PAwR advertiser
  emulator/btdev: Keep the set of a train non-legacy
  mgmt-tester: Add periodic advertising and PAwR tests
  iso-tester: Add Remove Advertising tests for a BIG

 client/mgmt.c             |  384 +++++-
 doc/bluetoothctl-mgmt.rst |   51 +
 doc/mgmt-protocol.rst     |  277 ++++
 emulator/btdev.c          |  348 ++++-
 lib/bluetooth/mgmt.h      |   74 ++
 monitor/bt.h              |  174 +++
 monitor/packet.c          |  204 +++
 tools/iso-tester.c        |   60 +
 tools/mgmt-tester.c       | 2555 +++++++++++++++++++++++++++++++++++++
 9 files changed, 4118 insertions(+), 9 deletions(-)

-- 
2.47.3

