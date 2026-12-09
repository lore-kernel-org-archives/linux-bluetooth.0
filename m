Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831102;
	b=CVkj9AU5qrauzwgwzc44SkEzxSFZ4XZGTBFDd+uryR4DFwk4RVoS3kQAdLbVUtmOcLOe
	 IE6E1xXcXNjOMPUJhRwrVGa6P4fmY0NIc9+lZ5IwzoL4gDtcGDis0X2LKXP7sAEWocFET
	 wrUgeqB3E34e8aSb6bMqiF5Ld7cEqHNXk0XqfZFq0g8u8UtPwzV+MzGmsYIdnM5zSwqvp
	 crbTOXmpdyT0Fw/bz7k4xgJFV924GntbqgUlxi4RTiW8rsRbB8vB2S9aE2y5WtGOXMLVI
	 acikCS0dseVrs5DSuZRys/xg+sy9Z+oZcSKUvtt7UJLji/IkrkT7sKCqNL+VjYB5rlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831102;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-NC-CID;
	bh=eaNR6WakchoOxdq6Jtg8jsvFDHgutkzeBAgkPgbHXvI=;
	b=JWV7MC9OVmum78fMlPChztV0419EhgyFvjNPCJrffWzVysCfAL0cXcA9QK6NIMvV1YCh
	 Lk/y0D1DMCwhCa6Ma0gmZSiXMUHmI6iIikYvbVe8G8N9X5zSkczUFsYbSt3CbxWOlfc14
	 c3lt8qfEil/T63M+sMnLR1z54r+kKxrLpAeyrS02krK8jnV+GJdkWGuq5CyxLvTdaUqpN
	 iVZ/5O81PcRAKDmLYIFQCDoB9/cd4wq56S3EIh8b9MfJFiTORvt1LTk45fiWD1PotzWXe
	 7NAo1x0nGLjl8mPu/rbt8PUxedwjOOwicCZ9AtU7xM2Etq2sOmOnvpzvaE4AZLspqfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=E82JWqP5;
	arc=none smtp.remote-ip=188.68.63.162
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71BF2606A334
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 15:45:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71BF2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=E82JWqP5
Received: from mors-relay-8201.netcup.net (localhost [127.0.0.1])
	by mors-relay-8201.netcup.net (Postfix) with ESMTPS id 4jl0XC11mVz3nYZ;
	Wed,  9 Dec 2026 16:44:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796831099;
	bh=3NmslTHwFEJ1wvz5cvVMflVSfe4WwbWw+D4xuKJw1sQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=E82JWqP5mLpm79kLMrbXD2jsdTCwl6RefiuWSw1i/yVKR7Dyzi6mESu3K4ke7Z3W2
	 gJTpytjPTjqdlov1UxuOQ6HtRFgQZ6Q/vOu+tAz1zd/iceOql0+qyK7mFJFobksQGF
	 bnI/S2S41GycZxgzW+Jza83XUgVphkd41kblcMLz2/YC06GZn96yNGL1oHlpy/l0fj
	 xC5wzi6/4S2/p9yb16qz8zwsNWa9ddKqu4lvdWqrjRwHOfXgR1l43Qq/mOMf8jCtzm
	 IkO7gaarJbO/3dgbO1VCafVv8F4RG53uQZk/VEtgRVUUF7R+9wMqRRdSljqYJBF1Xq
	 +OoPALea570NA==
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8201.netcup.net (Postfix) with ESMTPS id 4jl0XC0J0kz4S8Y;
	Wed,  9 Dec 2026 16:44:59 +0100 (CET)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jl0XB0L4nz8scM;
	Wed,  9 Dec 2026 16:44:57 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id B10495FC36;
	Wed,  9 Dec 2026 16:44:23 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <d7773519-f253-4566-a630-16ce4866a60a@leemhuis.info>
Date: Wed, 9 Dec 2026 16:44:18 +0100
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
Subject: Re: [REGRESSION] Bluetooth: btmtk: MT7921 (13d3:3563) drops off USB
 and cannot re-enumerate (-71) with BT fw 20260224111243
To: Presiyan Kostov <pkostov@omnilinx.com>, linux-bluetooth@vger.kernel.org
Cc: linux-mediatek@lists.infradead.org, linux-firmware@kernel.org,
 regressions@lists.linux.dev
References: <2f27a3df-d4c0-4f8e-ab88-9e180ed3f01e@omnilinx.com>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <2f27a3df-d4c0-4f8e-ab88-9e180ed3f01e@omnilinx.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-PPP-Message-ID: 
 <179683106406.4140402.14709598266229348981@mxe9fb.netcup.net>
X-NC-CID: RWotJGNKTWOe6GApatjnQWuXq3GV5s/zMVTD8GM+fiE9MntgkTI=

On 12/6/26 12:16, Presiyan Kostov wrote:
> 
> Since the MT7921 Bluetooth firmware was updated to build
> 20260224111243 (mediatek/BT_RAM_CODE_MT7961_1_2_hdr.bin, shipped in
> Ubuntu linux-firmware 20260319.git217ca6e4), the Bluetooth USB function
> on my laptop regularly disconnects from the bus and never comes back.
> hci0 disappears until the machine is rebooted. Wi-Fi on the same chip
> (mt7921e) keeps working.
> 
> With the previous firmware (build 20240219111427) on the same kernel,
> the device occasionally disconnected but always re-enumerated within
> about a second.
> 
> Hardware: ASUS TUF F15 FX506HC, MediaTek MT7921
>   Bluetooth: USB 13d3:3563 (btusb/btmtk), usb 3-14
>   Wi-Fi:     PCIe 14c3:7961 (mt7921e)
> Kernel:    Ubuntu 7.0.0-44-generic (also seen on 7.0.0-38)

This is a heavily patched vendor kernel, you have to report problems
with it to said vendor. If you want to report the problem upstream,
please do so with the latest upstream mainline kernel -- 7.4-rc6 or
later atm.

Ciao, Thorsten

> BlueZ:     5.85
> Cmdline:   quiet splash pcie_aspm=off rfkill.default_state=1
>            asus_wmi.fnlock_default=0
> 
> It happens both with and without Bluetooth traffic. Two recent
> examples:
> 
> 1) 2026-12-05, A2DP headset streaming, no SCO errors in this boot.
>    A single disconnect, then the port cannot be enabled:
> 
>   08:38:26.599 usb 3-14: USB disconnect, device number 5
>   08:38:27.700 usb usb3-port14: Cannot enable. Maybe the USB cable is bad?
>   08:38:28.652 usb usb3-port14: attempt power cycle
>   08:38:29.604 usb usb3-port14: Cannot enable. Maybe the USB cable is bad?
>   08:38:30.399 usb 3-14: new full-speed USB device number 11 using xhci_hcd
>   08:38:30.399 usb 3-14: Device not responding to setup address.
>   08:38:30.812 usb 3-14: device not accepting address 11, error -71
>   08:38:30.812 usb 3-14: WARN: invalid context state for evaluate
> context command.
>   08:38:30.812 usb usb3-port14: unable to enumerate USB device
> 
> 2) 2026-12-06, no Bluetooth device connected at all, 26 minutes after
>    boot. A disconnect at 06:11:35 recovered within 0.5 s. At 06:28 the
>    device went through several connect/disconnect cycles before it was
>    lost:
> 
>   06:28:25.852 usb 3-14: USB disconnect, device number 8
>   06:28:26.578 usb 3-14: new high-speed USB device number 9 using xhci_hcd
>   06:28:26.709 Bluetooth: hci0: HW/SW Version: 0x008a008a, Build Time:
> 20260224111243
>   06:28:26.724 usb 3-14: USB disconnect, device number 9
>   06:28:26.831 Bluetooth: hci0: Failed to write uhw reg(-19)
>   06:28:27.947 usb 3-14: new high-speed USB device number 10 using xhci_hcd
>   06:28:28.206 Bluetooth: hci0: Device setup in 126685 usecs
>   06:28:28.446 usb 3-14: USB disconnect, device number 10
>   06:28:29.535 usb usb3-port14: Cannot enable. Maybe the USB cable is bad?
>   06:28:30.330 usb 3-14: new full-speed USB device number 12 using xhci_hcd
>   06:28:30.442 usb usb3-port14: attempt power cycle
>   06:28:30.820 usb 3-14: new high-speed USB device number 13 using xhci_hcd
>   06:28:30.965 Bluetooth: hci0: Device setup in 126536 usecs
>   06:28:31.695 usb 3-14: USB disconnect, device number 13
>   06:28:32.783 usb usb3-port14: Cannot enable. Maybe the USB cable is bad?
>   06:28:33.735 usb usb3-port14: attempt power cycle
>   06:28:35.703 usb usb3-port14: Cannot enable. Maybe the USB cable is bad?
>   06:28:35.703 usb usb3-port14: unable to enumerate USB device
> 
> In both cases the firmware loads and setup completes, but the device
> drops off the bus again. Each time it comes back it falls to
> full-speed, until the port cannot be enabled at all.
> 
> Per-boot history from the journal (same machine):
> 
>   Period          Kernel     BT fw build     Boots  Disconnects
> Unrecoverable
>   23 Sep - 1 Oct  7.0.0-34   20240219111427  14     1            0
>   1 Oct - 4 Oct   7.0.0-38   20240219111427  6      5            0
>   4 Oct - 11 Oct  7.0.0-38   20260224111243  11     29           5
> 
> With 7.0.0-44 there were further unrecoverable losses on 3, 5 and 6
> Dec. The kernel was the same before and after the firmware switch on
> 4 Oct, so I suspect the firmware, possibly combined with how btmtk/xhci
> handle the reset.
> 
> I can test patches, an older/newer firmware blob or a mainline kernel.
> Full logs are available on request.
> 
> Downstream report: https://bugs.launchpad.net/bugs/2170483
> 
> Thanks,
> Presiyan Kostov

