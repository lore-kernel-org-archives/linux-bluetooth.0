Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797999230;
	b=K1mKrKap6tdashfmIf5Aw7BxG1UmEB8Fvt2ORxzvEg7VJbpNewIGo0nDt6USKDv4kda3
	 kYzAgnQ9gPWxT6oqjeTC1RlyQzW/DTYE8N6hKTujIbgzVCu5oBdgywHLkr2+ln2j3U4un
	 6Q/LJnzbFWc5b8a1FwsCQoVTKzdGpVe2AWdzEr2Kn/lRFBBRSZF9yxHJrxndSVyMRjgyz
	 XpLKRUmflCGHPXn+XZbh/N8b0n5Oy4GNtcz9wIbmN+7xoYQcpUowYe6CtL9aU285wA4eU
	 kJ1Dls70RW91Fth5nkTGBcQMX1NVFW2zKrUsRYdg1WACqWk/tQyZclClTMcWle3VEpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797999230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=Vf5o0MTrRUcU4X2W3DriiI0tQV2yDIwb6ayPl9puJA4=;
	b=fj64r9700319I0QqGPhgbx+BzPYlv6puou0Ky0YJroujztpAUoQPZC0i2QWWsQQEd5yd
	 6ROah6uxI8OgmF2bcA8agPuUwt8yPxxId2UJ6OotLpR/wclr6RqJ/0ObNqPACwTJr9aBr
	 2gUyWUq/2XkfuLkzUJrJ7ZDEVXZHeS4zDnydZUbuBIl8GEuTLuaaJtT2nlllhdsGIj0Ni
	 E6zmnYAqZ0+8fCmYad0G6L7iudARSFAOnfGML40RagVqvPXMV19YryAYpNU1T0+9ihqn4
	 hUqI1Oqhu3I6QGDvvvSPR2+O9zVfM7ZXmUHDc5IM62IEB7SmSiEfyt3I7mNqokIfaTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=allthenticate.com;
	spf=pass smtp.mailfrom=allthenticate.com;
	dkim=pass header.d=allthenticate.com header.i=@allthenticate.com header.a=rsa-sha256 header.s=google header.b=hG9m76Dv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DFAC606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 04:13:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DFAC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=allthenticate.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=allthenticate.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=allthenticate.com header.i=@allthenticate.com header.a=rsa-sha256 header.s=google header.b=hG9m76Dv
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so592818a12.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 22 Dec 2026 20:13:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797999229; cv=none;
        d=google.com; s=arc-20260327;
        b=pn/TKkh+8lYO9RCyjtD3AVls0/3ywFL/tEPdbNRxYqrfo9tBdflya+MTQ7JFMmgan+
         jRDoGYh7NPAsUWuMmxhBbSwrHI6zhoRNTfLU7/ZPAeqlD0riDSl8rm76qRri1TX1VDso
         kVH6taP59N9hIQnZyiYa6htY461u0CfGPR9jZDqU7d+I/Uxk8SKalYAVgwWk8jBDEUqr
         t6m7dtKJ4sGFg/g7ZEm35Vd5CutWhR6gWrWwgnfnVoJgiZINuUTvcpDwPkM4lpKClWTX
         1QaBZsVSXA0xlgWGOAQQ+QS7qqg/q9waGh9EvVdaa5xVMhg63dVtbw5gEf2Uhs2JMn0R
         y3Gg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Vf5o0MTrRUcU4X2W3DriiI0tQV2yDIwb6ayPl9puJA4=;
        fh=4lGQI6056MBa4/oovMyIYaKLn+Wz/24RGvUivMmQP8E=;
        b=NqcO3sswBtZhGj4xyT3o1i9Fllejqfu+NxfzCYN72uF7hi7aijTHQeAmB2i57rNQoq
         INHsF1rtGuqL6WCxKt/KHmXAxxNotx4fIp/v7cd3IUWjXB6P/FH38FdyKt5oPomM/FqA
         UEUgRMfMceFfoE6JHsmga2iO1OoxIBGm2phsoA3lR2+e3j2mx+xIghXa/IICfRsbfjrE
         oTe/10ayD0tADU6TomicjaWi0vjgiuzVb7IRV7MZArx8Bd97CDPeh0QsVFYKbvnUdKwY
         Lh2ZnL0q7DHppPB/5BbO2OQLsQhiduzKPFQj8Q8NJEEHOR9EUzq7nb8A1TIthRTGoUVA
         iIWg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=allthenticate.com; s=google; t=1797999229; x=1798604029; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Vf5o0MTrRUcU4X2W3DriiI0tQV2yDIwb6ayPl9puJA4=;
        b=hG9m76DvMV3ESrVTBAKtCASld/3ou3ti8JseiCoY/mQbXso2Wly8Zbfn1gv8NgpCXd
         N7y6IWRpANtoh4kUYjktuRGNckHYjTK8YbaV/1bNk5Ld0bN3an3BGvtC8ap0aGfWq0kt
         Bann7dkSlidR7wIMBPI0Fq+hKbxPXP9/6FisjTN3QEn2HfcuRGnhF00JKSRaIQXa7smQ
         9FKCR59eXvDOurRqBla9wiK9CDWPvgkmarAZC++zP3ddSn2azCxW+qPR8O3R5xKPra8m
         V9pg87ugAtVYZH3PlgyuOtIjXW7rd+9icpHI95nSnwPI7C2GNcJJkTZ2EP2amoqoF50c
         G2qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797999229; x=1798604029;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vf5o0MTrRUcU4X2W3DriiI0tQV2yDIwb6ayPl9puJA4=;
        b=gjX0eKUsh7EXhhn8rPQ3HwBa7ijINQRXzqedS6NYDfL9oN3RPuV67z4eOQiVmn7hz4
         jUhHe76LcwU4u7dimX8fSuKR/gLN6ZIhr3rgdECapAKBhgwbcf6jDg16JT9FAKTQYa/o
         /oOpPB6R0ovNiWZKfwXQ49eguv75LiV5JOYMhHohi8pBAYOsvQL8AvFrk1EPr+Lv3I5A
         2Az1fe0bEF4pHooTJ/+LjfJEdmeDj0iU8zeIsr0o9xDG9RwHGtvJ4Iipwbss5fKCh1aZ
         4Iuyb0WioqrdzC549WN2uHbDaByRNJoErFGp8BNFhMHy4FBBaadRASl/cT/fTTXmKKKd
         ePzg==
X-Gm-Message-State: AB4q+uE3Fj40pFZCGmAlQFqjFzKXxcb7tgwWkbeok8rY/ZpPaMgP6y1u
	tRQMdfSuU9btu/8mUTaFQWDhTppvx7lVHWLaBDQG7d4Zcc2tM1xf4qWRCzvOuR3BSri6seT0uxM
	RWgOUfazkeHBUKA46uCNh4LjgKslk3Cr6QSF5dmsmOcW+xnYhHZ1xq369Cg==
X-Gm-Gg: AZFdTZektf1Q/qzXWtWatfbEGZQQz8y2zh5LzA6BxqpogzAtXFnmJbdQRptN3ICr3gx
	nnlvr+rYBDSYkLIUfdg/Ox3FXo5RyU538Z7dZaJV86HBT74ANQt/Cq4Qt1VJsnAxgCx4ZGwpHcL
	guW88yLsnUzHdQ6b5GH/lZGKgReTQ0CbzLHZBAjS6vku/7osw/2L/HvhJOhNFPs07THijV1YPIQ
	BmFQLszX8aoxS+qeHUdrDGzm8yU3SbZa/Q+6HdwYAgXhtz7k/XTK4S9fsJ0xvJlnjAp35kFk5W8
	jx4dNOeVIG0N2Tdl+5Tosb/cUeI+p744ZQYCBFsUlb0uK02cp+PBgXAJZkZXkK7AcWoR6MhJJS7
	VUlsCKNvvb/46Q4fNBa9nvCzj5ge5MpNIF3KI1hcXXGvTqqe1mQciLwqS1iRM5HzX5xcrkYUbLv
	QlOvfTx+wskt7kGoYdCQr8kfzN+zjvMDPTRrGCtjI7SPJTBzYwiAUgmt1x4XAJLXL6TPtPFRYwC
	miNtHNeXzziqmo7VatywCLGNx2v3PkQMfmwTL4rWrEXP4z5cy+KX8eh6OJBId0uZobUYFyuUTil
	yRelZxaEOQ==
X-Received: by 2002:a17:90b:5907:b0:3bb:b2d9:47d with SMTP id
 98e67ed59e1d1-3bbbbbd0af9mr3372520a91.66.1797999229229; Tue, 22 Dec 2026
 20:13:49 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Chad Spensky <chad@allthenticate.com>
Date: Tue, 22 Dec 2026 22:13:12 -0600
X-Gm-Features: Aa3M54q2mtQ82MYM3dpA49z2RLbMJARiMxJSXILyCrnzn-H1cqAfA9ACMJeqlV0
Message-ID: <CAPkAZdwNZNtk_LNnS_bYGYLYr1XtnFsyEKE7g0fdn73b64ZJtA@mail.gmail.com>
Subject: [BUG] btrtl: RTL8852CU (13d3:3586) stops reporting LE Connection
 Complete while eSCO is open
To: linux-bluetooth@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

On an RTL8852CU combo controller, while a headset's eSCO link is open,
the controller intermittently stops reporting LE connections: for an
incoming connection it sends LE Channel Selection Algorithm with no LE
Enhanced Connection Complete before it, then Disconnection Complete
with reason 0x3e. It keeps doing that, returns no advertising reports
to an extended scan that it accepted, and loses track of its BR/EDR
handles. Only HCI Reset (powering the adapter off and on) recovers it.

Hardware and software
- Gigabyte X670 GAMING X AX V2 onboard Wi-Fi/BT, USB 13d3:3586
  (Wi-Fi side: 10ec:c852, rtw89_8852ce, 5 GHz 160 MHz)
- RTL: examining hci_ver=0c hci_rev=000c lmp_ver=0c lmp_subver=8852
- RTL: btrtl_initialize: key id 0
- RTL: loading rtl_bt/rtl8852cu_fw_v2.bin, rtl_bt/rtl8852cu_config.bin
- RTL: fw version 0x040d7225 (same blob as linux-firmware master)
- Kernel 7.0.0-48-generic (Ubuntu 26.04), BlueZ 5.85
- The host is an LE peripheral (BlueZ GATT server, extended
  advertising) with an Android phone as central; a Sony WH-1000XM5
  headset is connected over BR/EDR (A2DP, and HFP with mSBC for calls),
  also connected to the phone (multipoint).

What a normal connection looks like on this controller (btmon):

> HCI Event: LE Meta Event (0x3e) plen 31          #54620 334.001944
      LE Enhanced Connection Complete (0x0a)
        Status: Success (0x00)
        Handle: 25
        Role: Peripheral (0x01)
        Connection interval: 45.00 msec (0x0024)
        Supervision timeout: 5000 msec (0x01f4)
> HCI Event: LE Meta Event (0x3e) plen 6           #54622 334.002780
      LE Advertising Set Terminated (0x12)
        Handle: 2
        Connection handle: 25
> HCI Event: LE Meta Event (0x3e) plen 4           #54631 334.039946
      LE Channel Selection Algorithm (0x14)
        Handle: 25
        Algorithm: #2 (0x01)

Every connection in our captures without eSCO open looks like that,
with Channel Selection Algorithm 9-39 ms after the Connection Complete.

The failure, with the headset's eSCO link (handle 2) open:

> HCI Event: LE Meta Event (0x3e) plen 4          #161164 799.053091
      LE Channel Selection Algorithm (0x14)
        Handle: 25
        Algorithm: #2 (0x01)
> HCI Event: Disconnect Complete (0x05) plen 4    #161213 799.233096
        Status: Success (0x00)
        Handle: 25
        Reason: Connection Failed to be Established (0x3e)

There was no LE Connection Complete for handle 25 before that event,
which Core 5.4 Vol 4 Part E 7.7.65.20 requires. We saw five of these
within 3.5 minutes (one for handle 24, four for handle 25), every one
with eSCO open. Three connections in the same capture, one also with
eSCO open, completed normally, so it is intermittent. In the same
state:

- LE Set Extended Scan Enable completes with status 0 but no LE
  Extended Advertising Report follows
- BR/EDR: Disconnect for the eSCO handle got Command Status 0 and no
  Disconnection Complete; Setup Synchronous Connection got Command
  Status 0 and no completion; a later Disconnect for the headset's ACL
  handle got Command Status 0x02 (Unknown Connection Identifier)
- powering the adapter off and on recovered it at once

A related state seen the day before, after the headset's HFP link
dropped (no eSCO at the time of the capture): the controller sent ACL
data on handle 25 for an LE link the host never got a Connection
Complete for, and the kernel logged "ACL packet for unknown connection
handle 25". Advertising was not re-enabled and LE Set Extended Scan
Enable returned 0x12. HCI Reset recovered that too.

How we reproduce it
1. Host advertising as a connectable LE peripheral; phone linked to it.
2. Headset connected to the host, switched to the hands-free profile
   (pactl set-card-profile <card> headset-head-unit) with a stream
   playing so the eSCO link stays open.
3. Within a few minutes the phone's link times out, and its
   reconnections fail as above.
It happened in one of two 3-minute runs; the run that passed had the
same setup. A large Wi-Fi download on the same chip also delays A2DP
completions (PipeWire logs "Missing completion reports for packet").

Two kernel observations from the same sessions, in case they are
useful:

1. hci_sync_conn_complete_evt() logs "Ignoring HCI_Sync_Conn_Complete
   event for existing connection" after a rejected SCO request. Here
   the headset requested a SCO link while eSCO (handle 2) was up, the
   host rejected it (Reject Synchronous Connection Request, reason
   0x0d) and the controller answered with Synchronous Connection
   Complete status 0x0d. The SCO_LINK lookup finds nothing, the
   ESCO_LINK fallback finds the live eSCO connection, and its handle is
   set, so the message fires for a failed completion. Checking
   ev->status before the fallback would avoid it.

2. Once, when the headset's HFP link dropped:

   WARNING: net/bluetooth/hci_conn.c:585 at hci_conn_timeout+0x8d/0xf0
   [bluetooth], CPU#2: kworker/u99:1/3325137
   CPU: 2 UID: 0 PID: 3325137 Comm: kworker/u99:1 Not tainted
   7.0.0-48-generic #48-Ubuntu
   Workqueue: hci0 hci_conn_timeout [bluetooth]

   That is WARN_ON(refcnt < 0). We have no HCI capture of it.

We have btmon captures of both states and can send them, or test a
firmware update or patch. Is there a newer RTL8852C BT firmware than
0x040d7225?

Thanks,
Chad
