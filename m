Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652829;
	b=NX5oNGGvRnqgM/1J2nRYygMnLW9sIDE9b4u68jbcAZs+P5yDUzebwQAlk8VXudcHauWz
	 JadUIeZP8xMGXZxsCDPw3VbwUwz2uzRtySFfNrrMGHQpu+vmNtFSHQZBRpfJHtE2reP4V
	 jh25320reWV16ezNw55FT5LfKu1W78oNp0CihpdSRCQxdLiWdAwlvTszvsdLb+YMNF6/c
	 pV6hpiIep+tQlEwAfTVuBEYd9TgN4UIHmTQE69oX0kcjew4BNx+DCYuABkEW8SJxIsJSN
	 A1UCSzg1ma8OuBhMLQP9OFdsUP+J57LQ/fkmtBJ6IigvCNwOYbyITCnFLJ2u+H8N+cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=I5NRs/HY9Y+0SMus6UuaMOH8PBPfpyDyS+rYE+otHH0=;
	b=RmN4yZ2AlnLK/GjjC5xaoNcn+htvNmMYIkOjh1ausfiUw+8KWnS8+T86XW4c8wZ44ElI
	 wNrt3bq+Id0WypwItBEkIQLcigJkPuAZrTIxYMnZQRKH5K6HXRUvadABtEup86cqNkLhJ
	 Nu0uUuw+nKENAfMpMchNTtYMP8OZrCd3UNvH6438b74nOMbc09cMIsbXXRnr5okd43mQT
	 THQ/Y5cPEAaR7NoCVTEeCX1cAckErQ9I/VOt8X0yUzghvPh8sFQXAq30P/TIYnIXYia2R
	 PXREjbWTFBHFGnNPICmJ+Y0Qp8hz75demK+lWhl3bQMUFDyNguFlhXkI+U94ENVgNxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C34pxIhX;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 047E1606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 14:13:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 047E1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C34pxIhX
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb5e3cbf45so2766205e9.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 06:13:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796652827; x=1797257627; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=I5NRs/HY9Y+0SMus6UuaMOH8PBPfpyDyS+rYE+otHH0=;
        b=C34pxIhX6Ztv9nsD233IhBQeMsYnnhOBNcI/fzm+QeGRGogfYxxgej16ZpQGPvRaYU
         yBpEo3Ku8/onYhMCB68DMlgTqQnlOZJcVBAQgtFbUhtHfTkPU8AfH5+rO82e7ptPkILw
         7CSS8mCUgvqRlpNEBz1rLPH3Rn/rk9A2wMMoDYLaykp6RyaWQp3cdLH2hxOKU94FvBLo
         Ww0nX5ko9PS55EamMrT7pNqIHEFZJ6hoWUa2mc1Vaqdl8uwM5QGbo3qQ7SUYyY4Ogz+s
         rfdECg0BNw8NBXmO6OXy27L945elrfGHhLDvB8RvHNwT55viRN/CSg1uWL33Fr37VbG6
         Oynw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652827; x=1797257627;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I5NRs/HY9Y+0SMus6UuaMOH8PBPfpyDyS+rYE+otHH0=;
        b=V9rvDYiIf0kxYkKhYPqUzsxAmKNyRad3GulRuo2yVnIQqbRjIw8W66EsJi0GRzUuUX
         EjE07S+JRN/kkhYhgpYKWhvXFeepI5IMHvPVws2sH6odBHkw/SUr+sIyJ2wWIdk2xyDZ
         STlVNhQQ56l2LxxOMUdsd8FiMskaoguwqi1LiOC0RvZ98+jIC1uxezfZSHAgIMAIH4I9
         EnuSFGhNKn9cZAYpYzGje+OQ0aXfnMkA7W+U8e1sqgKPySbFodhLInqi6Ff2I4McGQWf
         vyYckk6bdpPcJPImPlRklFincSlSlXR+tnyU5NSPz54200xHv4/lgY081WZU8nLswMrI
         zA9g==
X-Gm-Message-State: APuU4Z/lzcc6uF/BJW4kSHGjs465/5dlfQUy7eM4Az+769vm1wDKxqZ5
	DlDe2BDrXdTOvOsQwkhWVGrEuZ1PB/mzJncFKC8qKo36sT5K0ht5GggbTRUy5SUn
X-Gm-Gg: AZFdTZfOrqharbThKYi7/Lcu9REbJZI3jsLodmWCX9EIEXJJ+lPR+1ReU6gKYjGNhTW
	eP3A7YpOSnn1Q5gZqLDF0nz+jel7ARRwTRLtXMV9XnepMcTUm0eopT4NxPgylM03i9ykcPUYr7v
	rK01Jtgi5eBXW226RV1igh3/nbNqb3PvWnGGlVulZ38cTgg939vl7Cn98/Feh7+7Av59zMaMzHv
	P2/GzZXFPsPIfYLxvkH0aBECdfKUePQl6864UoGxpHGZUbBIytwJhUCzaTep7QgtjbE04zCQu2N
	JCVy0AS9n+B0q6oZcACu3awA3I3QhStkYH/7kUmYHKIr3m7n/KUXMPIcoaRTJIKgmsDSUCqgluw
	d3kw0LraMMoIjemObBlwWsB0Tn2Jna0YIvy4UnZGZ/4pXulk7y2yt4W1xs9iO61ouokQE98770I
	ShdKyPjUmPvc9YUx2kxhN4w2/FOLnp/I+CoKMgYIgBxgf/eeKYrN8OmF/HzzKrc59iaNqw+pGf3
	WUjvRRQkZyudyb6sE8zwKi+RbiQDGbOv1YTdgZqBT+0X5WiepWVzNGblGilV9Y2RjA4vxa4HDBw
	Zw0v2NxKfESGxJKeiiw8una4i/7H4INjbplAxPBFoIxXj2GiYQ==
X-Received: by 2002:a7b:c7c7:0:b0:4bb:b631:92e3 with SMTP id 5b1f17b1804b1-4bbf10ade1cmr113082255e9.2.1796652827224;
        Mon, 07 Dec 2026 06:13:47 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b3a9:da00:24e5:3777:bcfb:6457])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a2e7sm299174495e9.2.2026.12.07.06.13.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:13:46 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: luiz.dentz@gmail.com,
	Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v4 00/12] Periodic advertising and PAwR over MGMT
Date: Mon,  7 Dec 2026 15:13:19 +0100
Message-ID: <20261207141331.389383-1-rolandschober1968@gmail.com>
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
"[RFC PATCH v3 0/6] Bluetooth: Periodic advertising and PAwR over
MGMT": a MGMT interface for periodic advertising and for the
advertiser side of Periodic Advertising with Responses (PAwR), with
emulator support and tests.

v4 follows v3 of the kernel series, which changes the behaviour of the
commands after the review of its v2 (Luiz, Sashiko). The commands, the
events and their parameters are those of v3; patches 1 and 12 change,
patches 2 to 11 are only rebased. What is different for user space:

 - Periodic advertising starts with Add Extended Advertising Data,
   after the advertising set is enabled, and no longer with Add
   Periodic Advertising Parameters.
 - Add Periodic Advertising Parameters fails with Busy while the
   instance advertises or its train runs. Add Advertising and Add
   Extended Advertising Parameters fail with Busy for a periodic
   instance: it has to be removed first.
 - An instance with a timeout and a train stays when the timeout ends:
   no Advertising Removed, the train and its data requests go on, Add
   Extended Advertising Data starts the advertising again and Remove
   Advertising ends the train. In v3 the kernel removed the instance.
 - The kernel checks more before it sends anything: the PAwR
   parameters against each other and the interval, and the entries of
   Set Periodic Advertising Subevent Data against the subevents and
   the response slots of the instance.
 - Set Periodic Advertising Subevent Data waits for the commands which
   were sent to the controller before it.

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

Patches 7 to 11 are the emulator:

 - Patch 7 adds the PAwR HCI definitions to bt.h. They are the ones of
   my btmon series "monitor: Decode Periodic Advertising with
   Responses", which is not applied yet; the patch is dropped here
   when that series is in.
 - Patch 8 gives the handlers which patches 10 and 11 extend a check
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

Patch 12 adds 61 mgmt-tester cases. They need v3 of the kernel series;
on a kernel without it they fail.

Also tested with the kernel RFC in QEMU against the Nordic SoftDevice
Controller on a simulated nRF52 (BabbleSim), with Zephyr's
periodic_sync_rsp sample as the responder. That run covers what the
emulator does not: a synchronised responder and its response reports.

The D-Bus API is not part of this RFC; it follows when the MGMT
interface is agreed. For PAwR I expect bluetoothd to keep the data of
each subevent and to answer the data requests itself, since a D-Bus
round trip per request does not fit the controller's lead time.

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

Roland Schober (12):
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
  mgmt-tester: Add periodic advertising and PAwR tests

 client/mgmt.c             |  384 +++++++-
 doc/bluetoothctl-mgmt.rst |   51 +
 doc/mgmt-protocol.rst     |  256 +++++
 emulator/btdev.c          |  337 ++++++-
 lib/bluetooth/mgmt.h      |   74 ++
 monitor/bt.h              |  174 ++++
 monitor/packet.c          |  204 ++++
 tools/mgmt-tester.c       | 1904 +++++++++++++++++++++++++++++++++++++
 8 files changed, 3375 insertions(+), 9 deletions(-)


base-commit: 96e805a6b6bb052d4d2e3d73dc2b703f298b0349
-- 
2.47.3

