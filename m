Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333962;
	b=jj+w3YJnzrgHTG4k4MIBqnWgvUy8JXKtbClxJPGDImoGSD+2m8YtQy14NQzrFoF9ItW3
	 qxF8zvWOGO54+8hNuCRjvVhVKD3zMeCO6Z8YPqtnUt0hEqEkyaxrMeCLkQgWCL8ZQnANZ
	 x6Hxn96l5LBVM+CMQsm8C7MU6/Ns1FcPtE0N08ezqutr0ZS92bxgwYmdAb9GkD/3VJ450
	 5onkLqW/sv8qWMb5ip4+eN1UKPeEcwKnDRpe8ZqSeYSao045GlMXj0j558rFS1QerjlLs
	 RfPoKWCcxPVKYl8MWGddJLZ9VhZ84sB6x0AnZ27wv/ExsNPRhhIKCdek7PQCXKQXMIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333962;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Virus-Scanned:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Spam-Status:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-NC-CID;
	bh=AE77HWue0pqjdtBgJUFtOfizZ64WzRe2Jpd7YwmXoeE=;
	b=E1ND/szA2+R0AsVeSGE6y1nZo4WAFFf8sBjS0RZ+JkxdVOXxv4TinBOvPpYhHmiATYYS
	 XCzEGnm/qpEy5AsJ5ZPonH5ntkfobvLCp3VBIKxr+5AnoN0xtqA97Ik4E6R21jNOxcs9T
	 naU4b1pzjtaZVl7TCAO0LYgY9xiffEuX/f2n/fHuDFMT3fmHuY56ldJmeDEnsOqqYgV3j
	 rVj9OXnuOZxEjT2wHpiNIP5T9XxZ9LqRY6dSTLiP7I96ggVb5G2DYLen7fO4Mdd38wl8L
	 0sdW4R/ryrta2KGunItdRRh8i1304OiBTHMd9u5fgXh8UGeTLe5SVFTykn4a601/eRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=M4TLBVVV;
	arc=none smtp.remote-ip=188.68.63.166
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A48AB606A33A
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 11:26:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A48AB606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=M4TLBVVV
Received: from mors-relay-8202.netcup.net (localhost [127.0.0.1])
	by mors-relay-8202.netcup.net (Postfix) with ESMTPS id 4jpZTB5NSWz47dD;
	Tue, 15 Dec 2026 12:24:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1797333886;
	bh=76mvXVO7sbBzanX90R7SX928pDzUa1MjhOkkgmnFRhk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=M4TLBVVVkQN5dS/Y0lnDmluF8+AqeZvKSqMox1tIpHzaW9BCnkzAMMzudoAnDNU9r
	 xQhuxtJFJmYnLyT2QkRlkGsb5u9B5En2y3HWAD2GcAQILK92jlffWBWhNwOTjHPhwI
	 l6PgGC46NIeUymsJbi00VGJLBON/lbTJ+PS3azn/ym1nab1xOPa6gBR9IJSuuiVXE6
	 Jzrt8Pro3lVv1weyQpiwhWNCjBV3hjp1LaBjTwu4cwcy0jxE8277/zA9LVfTzw4iWV
	 P9H7ZYuLgKKu1miCm1/refPt9Enjqn/XexRftC45HJ2T5uQLzBmVHVbrJywqi5lMcp
	 zXh101lLXXLxQ==
Received: from policy01-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8202.netcup.net (Postfix) with ESMTPS id 4jpZTB4gBPz47cC;
	Tue, 15 Dec 2026 12:24:46 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at policy01-mors.netcup.net
X-Spam-Flag: NO
X-Spam-Score: -2.898
X-Spam-Level: 
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy01-mors.netcup.net (Postfix) with ESMTPS id 4jpZT9651Zz8vKB;
	Tue, 15 Dec 2026 12:24:45 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 0F2905F792;
	Tue, 15 Dec 2026 12:24:41 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <f703b15d-eac4-4967-b0c8-204cde7b7b13@leemhuis.info>
Date: Tue, 15 Dec 2026 12:24:40 +0100
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] Bluetooth: no MGMT Device Connected when encryption
 completes before remote features
To: =?UTF-8?Q?Utku_Helvac=C4=B1?= <utku.helvaci.tux@gmail.com>,
 linux-bluetooth@vger.kernel.org
Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
 Marcel Holtmann <marcel@holtmann.org>, regressions@lists.linux.dev
References: 
 <CAAjxo7GbpbPe-TXto73g0n9bXZ8z3LeOF7OB-+DWzR7zLWJ_KQ@mail.gmail.com>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: 
 <CAAjxo7GbpbPe-TXto73g0n9bXZ8z3LeOF7OB-+DWzR7zLWJ_KQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-PPP-Message-ID: <179733388137.3093273.1927743785039821902@mxe9fb.netcup.net>
X-Rspamd-Server: rspamd-worker-8404
X-Rspamd-Queue-Id: 0F2905F792
X-NC-CID: xwtVWS6Y/vAi8pzSRXVKyWR8G1guZQuGgXB/DWAo3rs/WhksSlM=

On 12/3/26 20:58, Utku Helvacı wrote:
> 
> When a paired BR/EDR device sets up encryption before the kernel has
> finished reading its remote features, the kernel never sends
> MGMT_EV_DEVICE_CONNECTED for the link. My TWS earbuds do this on every
> connection they start themselves (after leaving the charging case):
> they authenticate before Connect Complete. A2DP, AVRCP and HFP all come
> up, audio plays and the battery level is reported, but
> org.bluez.Device1.Connected stays false for the whole session.
> bluetoothctl and the desktop (Plasma here) show the headset as
> disconnected while it is playing, and pressing Connect in the UI fails.
> 
> It happens on every such connection, on 7.2.15 and on 7.3.6. Other
> devices that connect on their own to the same machine are announced
> normally, for example a DualShock 3 over BR/EDR, which is not bonded
> and does not authenticate.

Thx for your report. Not my area of expertise, but FWIW, there is a fix
incoming for the change you identified as the culprit. Is that maybe
related or does it even fix your issue?

Bluetooth: hci_event: Fix not emitting Device Connected event
https://lore.kernel.org/all/CAAjxo7GbpbPe-TXto73g0n9bXZ8z3LeOF7OB-+DWzR7zLWJ_KQ@mail.gmail.com/

See also: https://github.com/bluez/bluez/issues/2485 (or is that even a
report of yours? then sorry!)

Ciao, Thorsten

> State after such a connection (kernel 7.3.6, BlueZ 5.88):
> 
>   # hcitool con
>   Connections:
>           > ACL B8:F7:A5:xx:xx:xx handle 256 state 1 lm CENTRAL AUTH ENCRYPT
>   # btmgmt con
>   (empty)
> 
>   org.bluez.Device1          Connected   false
>   org.bluez.Bearer.BREDR1    Connected   false
>   org.bluez.MediaControl1    Connected   true
>   org.bluez.Battery1         Percentage  100
> 
> btmon trace of one such reconnect, trimmed to the reconnect (attached
> as trace-reconnect.btsnoop, plus a decode of its start as
> trace-reconnect.txt):
> 
>   > Connect Request                      #2   337.626
>   < Accept Connection Request            #3
>   > Role Change                          #5
>   > Link Key Request                     #6   337.772
>   < Link Key Request Reply               #7
>   > Connect Complete                     #10  337.914
>         Encryption: Enabled (0x01)
>   < Read Encryption Key Size             #11
>   < ACL: L2CAP Information Request       #12
>   < Read Remote Supported Features       #14
>   > Read Remote Supported Features       #21  337.927
>         page 0, "Extended features" set
>   > ACL: L2CAP Connection Request, PSM 1 (SDP), then PSM 3 (RFCOMM)
>   < Authentication Requested             #53
>   > Auth Complete                        #58
>   = bluetoothd: Authorization request for non-connected device!?
> 
> After #21 there is no Read Remote Extended Features, no Remote Name
> Request and no MGMT Device Connected, although the headset goes on to
> open SDP, RFCOMM, AVCTP and AVDTP channels. The trace runs 12 s past
> the reconnect and contains no MGMT event at all.
> 
> The headset authenticates during connection setup, so Connect Complete
> already reports encryption enabled. hci_conn_complete_evt() then takes
> the "Link key request completed ahead of connect request" branch and
> calls hci_encrypt_cfm() while conn->state is BT_CONFIG.
> hci_encrypt_cfm() moves the connection to BT_CONNECTED and calls
> hci_connect_cfm(), which is why the L2CAP Information Request (#12)
> goes out before Read Remote Supported Features (#14) is even sent.
> When the features arrive, hci_remote_features_evt() hits
> 
>         if (conn->state != BT_CONFIG)
>                 goto unlock;
> 
> so neither Read Remote Extended Features nor Remote Name Request is
> sent, and those are the paths that end in mgmt_device_connected().
> 
> bluez/bluez#2485 (closed by the stale bot, not fixed) has btmon traces
> from two other setups showing a variant of this: an Encryption Change
> event arrives before the Read Remote Supported Features complete event,
> with the same result. Its traces also show host-initiated connections
> being announced normally.
> 
> The fallback that used to cover both cases, calling
> mgmt_device_connected() when ACL data arrives (in l2cap_connect() until
> 333b4fd11e89 moved it to hci_acldata_packet()), was removed by
> 55abbd148dfb ("Bluetooth: hci_core: Fix calling
> mgmt_device_connected"), first in v6.13-rc1. With it, the headset's
> first L2CAP packet (#16) would have announced the connection.
> 
> So this looks like a regression from 55abbd148dfb. I have not bisected
> it; the conclusion comes from the trace and the code above, which is
> the same in v7.3, mainline master and bluetooth-next as of 2026-12-03.
> 
> #regzbot introduced: 55abbd148dfb
> 
> Environment:
> 
>   Kernel:      7.3.6-zen1 (EndeavourOS/Arch linux-zen), also seen on
>                7.2.15-zen1; the functions above are identical in
>                mainline
>   BlueZ:       5.88 (also seen with 5.87)
>   Controller:  Intel AX200 (USB 8087:0029, btusb), firmware
>                ibt-20-1-3.sfi, build 193 week 33 2024
>   Headset:     "Link-AP01" TWS earbuds, BR/EDR; A2DP (AAC), AVRCP, HFP;
>                DID modalias bluetooth:v004Cp2002d843D
>   Audio:       PipeWire 1.6.12, WirePlumber 0.5.19
> 
> Other reports of the same symptom and log line:
> 
>   https://github.com/bluez/bluez/issues/2485
>       btmon traces attached; Fedora 44 7.1.12, Ubuntu 24.04 7.0.0
>       (Atheros USB), Debian 13 6.12.111 (Intel 9260)
>   https://github.com/bluez/bluez/issues/2056
>       Fedora 43, 6.19.11
>   https://bugs.kde.org/show_bug.cgi?id=515015
>       Fedora 43, 6.18.5; closed by KDE as an upstream problem
> 
> The full btmon capture is available on request, and I can test
> patches.
> 
> Thanks,

