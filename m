Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797241316;
	b=gE9DbR9hHY89rsMY0SMQSD5f2uyos66svbLLsSdkIWi5jrZQBcOrxTKP0c7k+C8m3VkB
	 TuoOI+STXkYMWylh9W9cYiB5sol+e0amv8It1n3W/zHpGXs/kNic0XwIi2xUof8QMSJAc
	 yi/HLl8P1rtfpOzjGcm+j0QQrSUA5WpWtGMq8SEzhWXSny0VBYufieemu2tMeveak8LpF
	 d+vxRl46vNCK33ALHPkbs7fGqL1jxh6nRgOCdzSpcwlC1IJQDHTgr+bSwId8MokUbHwx+
	 hlU6pml3j6uKzXF+jqwgRC4uDc0wt689JZrJ8FtP7irYF1U+BAvpd0h4lodaDRKROAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241316;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Content-Type:Message-ID:Date:MIME-Version:User-Agent:
	 Content-Language:To:Cc:From:Subject:Content-Transfer-Encoding;
	bh=ZQCExrh6gQo4XT14LOSmQC/4jGkicSmvGYVIJsgaPqw=;
	b=D4ZFCaPieCPxt+/G5BtN17d4foEhVjaUosL7KGOtrdU+rCrrCl1Awje+iu4aX1YOJhKv
	 wMdvLCkoSU94nKpEo7a/8RwgnpvWpYpbWdBLdZKe482dqdqbPEOQkNgn7ee3U3WnBVLHi
	 Op93jA7T8i1pEy8BebFnq+6fkzZmGddh3CKufPmjvvf3hayJ/NmEuxsm5u79413YuzkiU
	 p3+XAh9U/2RGMiOHP6ueTAJA03jvcgPTCEQvfwUFvymWNkQ/7L0+YYnGQhmVt747CH8Od
	 0PtpkYWGk2+BBdQYd1VLP5wbeA4mrlNi9CIkfV8PAcoRTGawCGzrBa6NZ5niMzWAOTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=kN5nFQt4;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=cGsirK0s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.24
Received: from mo4-p00-ob.smtp.rzone.de (mo4-p00-ob.smtp.rzone.de [85.215.255.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A0D606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:41:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8A0D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=kN5nFQt4;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=cGsirK0s
ARC-Seal: i=1; a=rsa-sha256; t=1797241296; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=fv28vK8dd4aMvtrCQf/WaHYDvKcLxiaau7xyJViyoN9/bf4V1fFKZJGSRvLRLdXIHj
    aXpPsK7OmAtiI25vTWb0HZ6dWXzCyvIixxuZe3MmuscNK5Y/PMk1apzRUMeNHUFcPtvz
    N0oxtwow7+97m48hdIdLseTiBFdPL5YGIOKzN3SIucPx4h49B6GYjaQqlhE3kP2NOMs6
    pXujCExYo/IiVhIbxClt/qZndc5fgWkjscv3mOusGs2zjccL7BcAQHtx+9kB9y4IPwtp
    cGEzVq8ATEIHH7bm/TluyXAuRT/kPtLyzapLm/XHyBBH0rsNvvlAcb1U/pnY8Hc0+dDF
    cAjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1797241296;
    s=strato-dkim-0002; d=strato.com;
    h=Subject:From:Cc:To:Date:Message-ID:Cc:Date:From:Subject:Sender;
    bh=ZQCExrh6gQo4XT14LOSmQC/4jGkicSmvGYVIJsgaPqw=;
    b=XofUnga9LlGM7lns7VkNnNjccqw8fqT4lAJtlUKyp2sIgkU6PbHGRwodaFJfc6oRo4
    dRRBv65xefyNdX+gRqVWa1BaJJXw+cBpw37NocjEHdrwh5LgywgOq95Bk4uGHfJKf6Te
    GlO7OnsoL/SYMs07vdQJo5G/3kAvFElKcIJNVobNKD8EBosHlpR+swjCMKj//IT/qnMR
    emrrZA+Xqnb1uQ3mE26PLo7lP8A88Yi7HqrM52reW4id092tn77eLTOA2c3xOjQWKT66
    r14eZaC4FEVzn2yio+MoSBAM1wMMBh/Q7VYjJqMwOPj9NWICVTmfcFXlTNsnniN6bvoI
    k2ow==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1797241296;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Subject:From:Cc:To:Date:Message-ID:Cc:Date:From:Subject:Sender;
    bh=ZQCExrh6gQo4XT14LOSmQC/4jGkicSmvGYVIJsgaPqw=;
    b=kN5nFQt42DWUl0axdEEHvDiz6IXODLzPrJxm556uqx9gG/SwMFGKCJSxqyAWQ5DuAa
    4L+GeCtFH+vo4gT8CTmygNU4a4fqp7zwtbmGs57Dhk5++xgHOtPvrSjrfVmUNBhA73iK
    GX4ukDmCl7phJKZvWfFlYkPJ8X2YU+3rYoEtdnYxTopGHjf0XK4t6GvvrQRlD8teEEg4
    XZ6+GFxeVqZXVmFMpdw9WxREEziN3Nkr7G6TVw/FHbht+pUQuBlD9iLoYk5bHq6hgo53
    LFNjoLj7VPw1NWNzktIemhEU7J/bdFukIGQkMHmkoGnfgtdRgwLSvEtAmGHfZfIovr7R
    kVAQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1797241296;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Subject:From:Cc:To:Date:Message-ID:Cc:Date:From:Subject:Sender;
    bh=ZQCExrh6gQo4XT14LOSmQC/4jGkicSmvGYVIJsgaPqw=;
    b=cGsirK0sq4XuGIHMqxK0JczaqTPAmrG3SNL1v9j3/rRQlwFN0NKGiO7XRI3mFRagOp
    d3iy40wi1s3FuMS0XQDw==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [IPV6:2a00:6020:4a38:6810::989]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2BE9faT54
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 14 Dec 2026 10:41:36 +0100 (CET)
Content-Type: multipart/mixed; boundary="------------CgSLtKIHKaDry4oD2if7DgbI"
Message-ID: <a1758e7e-392a-430c-863e-a5330ba440b2@hartkopp.net>
Date: Mon, 14 Dec 2026 10:41:30 +0100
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
Content-Language: en-US
To: Chris Lu <chris.lu@mediatek.com>
Cc: linux-bluetooth@vger.kernel.org, linux-mediatek@lists.infradead.org
From: Oliver Hartkopp <socketcan@hartkopp.net>
Subject: MT7920: LE passive scan silent after concurrent btusb/mt7921e init
Content-Transfer-Encoding: 7bit

This is a multi-part message in MIME format.
--------------CgSLtKIHKaDry4oD2if7DgbI
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hello Chris,

on an MT7920 (MT7961 1a) combo card, a bonded BLE mouse sporadically
does not reconnect after boot. The controller accepts the filtered
passive scan setup with Success for every command, but then never
delivers an advertising report. I can reproduce this without a reboot
by initialising the WiFi and BT functions at the same time, and it does
not happen when the two are initialised one after the other.

Hardware / software
-------------------

- MT7920 combo card: WiFi via mt7921e (ASIC revision 79200010),
   BT via btusb/btmtk (USB ID 13d3:3620 IMC Networks Wireless_Device)
- BT firmware: mediatek/BT_RAM_CODE_MT7961_1a_2_hdr.bin, build
   20260224111231 (latest MT7920 entry in linux-firmware WHENCE)
- WiFi firmware: WIFI_MT7961_patch_mcu_1a_2_hdr.bin 20260224110857a,
   WM 20260224110939
- Kernel: v7.4-rc7 plus the attached debug patch (logging only)
- BlueZ 5.88, Debian forky
- Device: Logitech MX Anywhere 2S, LE, static random address, bonded,
   auto-connect

Symptom
-------

bluetoothd adds the mouse with auto-connect. The kernel programs the
accept list and the resolving list, sets Device Privacy Mode and starts
a passive extended scan with filter policy 0x01 ("Ignore not in accept
list"). In the bad case all of these commands return Success with
normal latency (0.3-0.7 ms, same as in good runs), but afterwards the
controller sends no HCI event at all, even while the mouse is moved.

Recovery:
- An unfiltered scan (bluetoothctl scan le) sees the mouse immediately
   and the connection is then established.
- bluetoothctl power off/on, rfkill or reloading btusb also fixes it.

The host-side HCI sequence up to the scan enable is identical in good
and bad runs.

Reproduction without reboot
---------------------------

   modprobe -r btusb mt7921e
   modprobe mt7921e & modprobe btusb; wait
   # wait for WiFi association, then move the mouse

This fails in roughly 1 of 5-6 runs (2 of 13 in the instrumented series
attached). In good runs the mouse is reported 4-19 s after the scan
enable; in bad runs nothing arrives within 20 s.

Controls (all good, but only 1-2 runs each so far):
- reload btusb only
- reload mt7921e only, BT stays up, WiFi re-associates
- cold: mt7921e first, wait for association, then btusb
- cold: btusb first, wait 5 s, then mt7921e
- WiFi re-association while the passive scan is running

So the trigger appears to be the overlap of the WiFi and BT
initialisation, not the order and not WiFi activity as such.

What the debug patch shows
--------------------------

The attached debug patch logs the btmtk firmware download handshake
and the mt76 patch semaphore. The output is identical in good and bad
runs:

- BT: both firmware sections report DONE and are skipped; the BT
   firmware stays resident across the btusb reload, so no BT firmware
   download takes place in the reproduction. WMT FUNC_CTRL returns
   ON_DONE, setup takes ~125 ms.
- WiFi: patch semaphore NOT_DL_SEM_SUCCESS, patch download, release.

My initial suspicion was that the BT and WiFi firmware downloads
collide. That is not the case in the reproduction, since BT does not
download anything there. What overlaps is the mt7921e probe (fw/drv
own handshake, WFSYS reset, WiFi patch and RAM download) with the BT
setup (WMT FUNC_CTRL on, HCI init, scan configuration). On a cold boot
both firmware downloads additionally run in parallel.

Loading btusb only after mt7921e has finished (blacklist btusb, load
it once wlp1s0 exists) avoids the problem.

Is this a known firmware issue on MT7920/MT7921?
Or is there a required ordering or handshake between WiFi and BT
function initialisation on these combo chips that the drivers should
respect, e.g. should btmtk and mt7921 serialise their setup?

I can test patches and firmware.

Attachment: mt7920-ble-scan-race-small.tar.gz
- repro-FAIL-*.snoop / .dmesg: bad run of the reproduction
- repro-OK-*.snoop / .dmesg: good run, same procedure
- btmtk-mt76-fwdl-debug.diff: the debug patch for the DBG lines
- README.txt

Bluetooth keys in the traces were overwritten with zeros, the WiFi
BSSID was replaced. A btmon trace of a bad cold boot (2.3 MB) is
available on request.

Best regards,
Oliver
--------------CgSLtKIHKaDry4oD2if7DgbI
Content-Type: application/gzip; name="mt7920-ble-scan-race-small.tar.gz"
Content-Disposition: attachment; filename="mt7920-ble-scan-race-small.tar.gz"
Content-Transfer-Encoding: base64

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
iSSSSCKJJJJIIokkkkietvwH1FlTEgAYAQA=

--------------CgSLtKIHKaDry4oD2if7DgbI--
