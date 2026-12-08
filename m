Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735676;
	b=yISCFut2fwYaIffkHLxkaIHDYgwtBorQeez4ONFkQiAYMd037rD+VBZEqzx5G6DPi19t
	 Ro3M+PKMbdm2Cm4X7pRwmNMz0paWs09XHCzBrkcS+GfkVJXuD6CUIkigPJsu8jqU2OT0p
	 BCQTswWuOqcVQSavFc1mDWIHVCKP7SgVwKN5P0560QT48x5o3pxaNWHzD8ppep+IUf/Sk
	 WZHRiqyeAOlfOZ+2StS9vbQ65V5X836KjLDt4/bICXRcxsHd1wyd2Z05wO7f7Hka16xzg
	 XhFIuAKBQAlOb9qIl7ONi/RPQ0sfRKQNpezX4V6Tmy9v8ADPRMB356uhiaT5TjQtrKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=oc77uP91qavrlWxU5SUVmsT9GpV6q6QfgiSBABQVCVU=;
	b=Hyo7Q0JXOl3UZ4CvTERVeuueNv69d9U4B+2WgJXDrHGmISXUldfWqWQEBnDXvNjjztZO
	 M9v1i52ALYJHaF3Iegq1no2Rzl9XuS0gUJgXGSPDuVbLRt2w+v5gaB5Q4+dbVT9EUil99
	 py0ny7CBvpic+5xfej572N6cOVRLxHYMLsdBNF43Qb/WpntwZ4MnSsoQHTRgirWAHy8Js
	 oLqF117wzl4eNOYmKXM3Aqh1qM1Miqm974mRqOi85MThbHzL6Nnskx8rjCgP8fezJqUhv
	 IMWBT6gtUTb4+dcg6+dpMlJH64Xo6sCjAPtQPZm4turtrF11CRmAku/9RXN3G6olGMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Oq8lQ5X;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7319D606A32F
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 13:14:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7319D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Oq8lQ5X
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb66245c51so2440775e9.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 05:14:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796735675; x=1797340475; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oc77uP91qavrlWxU5SUVmsT9GpV6q6QfgiSBABQVCVU=;
        b=0Oq8lQ5XRfVa2ksj66N2q7QvOwxpYgI+8UeqdkwCHm+YdPNd9u7E1cHnjs3hEpgaS/
         fWZ4Sjk0VUOMthS7vngFQF8r4VlWnSGBWAzs1hAB7cwhm0hIVUEkMuormE1OSI+QCu12
         s7nU3WfIbNrA5maQyS0pT5XQ0GXJ7i6F1u878Yw/KBHPFA0dwKzQ9tmNz131PYDwVZfT
         p4PHd2kDtQhiv2qJFDTGp7KeOhlDOoGPhSPd3yfNOpYKi7FGBpbmKvLeBPbDeGU4aaHZ
         ARHVC2BtBBcg7nqYjqmWl4AtkSIYg1U5+9fcS42WJ3s6wNsg3vYyOyw0dfYu9ekYYbhN
         +7Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735675; x=1797340475;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oc77uP91qavrlWxU5SUVmsT9GpV6q6QfgiSBABQVCVU=;
        b=2jyakeBKC1oZVv+98kIJkE8LIA1m7RyfEKgcyZZxpVpShpM+R9zZ8KR3SpFtN2lWXA
         U9UV2ZQ+moLvdYl0BFL3BMRQU80Yqv+NEx2mJMdLbHftIv4s37uTyH9Sx5IhujEZVvI/
         cfTWMtA7ryYQD29MwtVtWER452pKghnKLRuNlUF4Lt91mSzezTIm+nK23voNjlqyyvsw
         DTtmHQs5zfI3Q0jVaGZbb0l69sTdQw75qpi9VrnekpOVOEQBmvUKbHARf8akiBsIwqVF
         NdaZhstXsao8GSAQtcnHMBtjtpxzQE+10x2p3BgqWja53CFaljmztORFlFpSzcMFypA3
         sdGQ==
X-Gm-Message-State: APuU4Z/dzlf/T6E7vuyxRN1VH8tYPDRbcrYWpvVZm/hjXJpowVBCWv1T
	RjdirgbZSRZ+o+KrX3ClqDknDdIf0b3Cbo84fji1AxfWHbTgtBGOf54l4dcS1Ocg
X-Gm-Gg: AZFdTZevxuBmoVgs50CW9R0Vz++AweMtnT4xai9Y+Ag7wY4/ViuFptAH+d5wO1COC4F
	rOCcdwpoN95jliTJMHE1wGtIVDhamCGZGEmn5PvhYOx8nv3KNupatB0p0AHWLbZBOkp2PZdtkqj
	cg/P5PfDMUWAYQcqdC1FN8NyjEciMhgdY13wXtwbJsEw7F/G6F8aZkfw3E+04wDd16SBq+NwP87
	bFSM7D55PFM006Fs7sK6XTtIcDNR21VgO9gcfvy1H5gdbUREn9D3liz9t2yuUeY02jFo14XhIEH
	fe5yCD4cyOs9RrMxqm0dYuymuvZErNa0FG0Q7bfwb9690xtf/bHIAvCvf4vHvX2dgsORLPMLjoR
	tQRIP2HbaYM61Uyynp9FqMpjZHkqg2eC89iwYOcYqUV99SylO34QCZaVC1VB08SnxRoP3RCcpwB
	J4erOksvTRIAp4CtubFxZI5lbRLuspBYA/2RmDrAmJqTKBIcplKAmv0IXHTOfPZAtkyksoDUXC6
	VdRppDGtQHDUMGxK0rAFGcw9IJU9/mNbiuCKViroNCV9xzjYTaKFYsrMUaeCQJ/kxrqkGRJO1yz
	RFrsJE/cB4R/r/n+/D5xxzqiv+IP17LfWHtC7D8HhC4OayBsCw==
X-Received: by 2002:a05:600c:502a:b0:4bb:bec2:33ee with SMTP id 5b1f17b1804b1-4bbf109d05amr230913775e9.1.1796735674628;
        Tue, 08 Dec 2026 05:14:34 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b3bd:7300:723c:1eeb:d8a5:a057])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07c03ab9sm89663575e9.2.2026.12.08.05.14.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:14:34 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v5 00/13] Periodic advertising and PAwR over MGMT
Date: Tue,  8 Dec 2026 14:14:08 +0100
Message-ID: <20261208131421.363040-1-rolandschober1968@gmail.com>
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
"[RFC PATCH v4 0/7] Bluetooth: Periodic advertising and PAwR over
MGMT": a MGMT interface for periodic advertising and for the
advertiser side of Periodic Advertising with Responses (PAwR), with
emulator support and tests.

v5 follows v4 of the kernel series, which works through the findings
of Sashiko on its v3. The commands, the events and their parameters
are those of v4; patches 1 and 13 change, patch 12 is new, patches 2
to 11 are the same. What is different for user space:

 - Set Advertising on fails with Busy while a periodic instance uses
   the only advertising set of the controller. The controller refuses
   legacy advertising on a set with periodic advertising; before, the
   command succeeded with the setting off.
 - Add Periodic Advertising Parameters fails with Busy for any
   instance which does not wait for Add Extended Advertising Data,
   also while advertising is paused. Octets after its parameters have
   to be 0.
 - An instance which waits for Add Extended Advertising Data is not
   advertised, whatever else restarts advertising.
 - The two PAwR events are not sent while the controller is
   suspended. The train goes on.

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

Patch 13 adds 77 mgmt-tester cases. They need v4 of the kernel series;
on a kernel without it they fail.

Also tested with the kernel RFC in QEMU against the Nordic SoftDevice
Controller on a simulated nRF52 (BabbleSim), with Zephyr's
periodic_sync_rsp sample as the responder. That run covers what the
emulator does not: a synchronised responder and its response reports.

The D-Bus API is not part of this RFC; it follows when the MGMT
interface is agreed. For PAwR I expect bluetoothd to keep the data of
each subevent and to answer the data requests itself, since a D-Bus
round trip per request does not fit the controller's lead time.

v5:
 - doc/mgmt-protocol.rst: the changes listed above.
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

Roland Schober (13):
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

 client/mgmt.c             |  384 +++-
 doc/bluetoothctl-mgmt.rst |   51 +
 doc/mgmt-protocol.rst     |  272 +++
 emulator/btdev.c          |  348 +++-
 lib/bluetooth/mgmt.h      |   74 +
 monitor/bt.h              |  174 ++
 monitor/packet.c          |  204 ++
 tools/mgmt-tester.c       | 3703 ++++++++++++++++++++++++++++++++-----
 8 files changed, 4724 insertions(+), 486 deletions(-)

-- 
2.47.3

