Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=94.155.49.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796555807;
	b=sPjcZRKi4iMaFPo7qyAP9SQYA4F6GOFwb155SpYJ5GbngtVsVcwkj7q89d/fYw07hLyk
	 sC43uU/2OCJevbW8vcRC8KJ0FaNOixp+ZONAzmTwOVvUfzGu0+PiTgKzzP/ke5nvQujzL
	 Hn23daT1k2WR40woLWRxR00jLmjRwDeAc4M+qr3/SNLSCx3lT/rbLbLB6aY/rtkd0i0Nx
	 BRNoQfj703srE4sWwtn3+ngckJwpaEwlLcYxiP0EySyvJzpTPWeuGKBKh+KBUGa+6Z0x8
	 J/ii/OFxcqcAqzSfEqYPTsb+wjUR6+DDh3UmO4x1IqZjnszaj+NOwOprURao1t/lgQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796555807;
	h=DMARC-Filter:Message-ID:DKIM-Signature:Date:MIME-Version:
	 Content-Language:From:To:Cc:Subject:Content-Type:
	 Content-Transfer-Encoding;
	bh=uhMnD5Yjw1IFRWG+gW9p9ORNPFH6rp6lPTz14ja0E58=;
	b=piGF42Dcg+vi4ntnTElAX48+FPdn+oyDoI0L+SXTw+CnBZ7OG7EsE8XX+1Ysg9/58OzP
	 qIM4flXK+eXjPsejN/bqYAydQWDJLReKi9aYGkGALECv4lPQodOyAYTNq0TbMLXeXvpLt
	 T+NHby9C2UtsJOx5sNt5Cxq/ZOhz928ENaUr8oaq5NXe8KzyXiKWVo9V25lnx3CcjAQ15
	 yGVbWK2v+aTv6ZKNh0ez/7Ibm08gS6jAWQm++LwVe8B0sZpMjVEOfIqNqupGdenwOl1X2
	 C42PVbbCss2AKvoGpWyKoggq0sG56hqm30T0ONTzLjGvOu3qFYsUb4F/3RgR2Zh0Y/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=omnilinx.com;
	spf=pass smtp.mailfrom=omnilinx.com;
	dkim=pass header.d=omnilinx.com header.i=@omnilinx.com header.a=rsa-sha256 header.s=dkim header.b="QB/L7ucf";
	arc=none smtp.remote-ip=94.155.49.184
Received: from mail.omnilinx.com (mail.omnilinx.com [94.155.49.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79DA8606A321
	for <linux-bluetooth@vger.kernel.org>; Sun,  6 Dec 2026 11:16:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79DA8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=omnilinx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=omnilinx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=omnilinx.com header.i=@omnilinx.com header.a=rsa-sha256 header.s=dkim header.b=QB/L7ucf
Message-ID: <2f27a3df-d4c0-4f8e-ab88-9e180ed3f01e@omnilinx.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=omnilinx.com;
	s=dkim; t=1796555797;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=uhMnD5Yjw1IFRWG+gW9p9ORNPFH6rp6lPTz14ja0E58=;
	b=QB/L7ucfjd8erFcFHf8S0UgTdbG52k3PIFb0QvPSuss/4JeKFqG4IY9SbQw+OIQbsERGoS
	Sim/ncxXgpjec8skiBJY/rofdrowKvD170NuiVlLhkppHk3rOYlwy2nrLCMt4UtfoVZMmt
	j076Ew+EgutF12cTOvQQpdTf7mUV6D0IpVFqot2tkDhda12xDMGpws3SW+4tNPh112owkB
	S3m1iQY9KgHKKErOVAzUBUdpoU+DD+PTsXSAPGs6rBMEvSE3iMfwuf5nVr8fTP5I6wBMz6
	kd17a8EXlP4ZhmxCGG7tNKR0JNG+TzMjxXtWTlibu6bhK1XkxVwd2KjLqGPF0g==
Date: Sun, 6 Dec 2026 13:16:36 +0200
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Language: en-US
From: Presiyan Kostov <pkostov@omnilinx.com>
To: linux-bluetooth@vger.kernel.org
Cc: linux-mediatek@lists.infradead.org, linux-firmware@kernel.org,
 regressions@lists.linux.dev
Subject: [REGRESSION] Bluetooth: btmtk: MT7921 (13d3:3563) drops off USB and
 cannot re-enumerate (-71) with BT fw 20260224111243
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi,

Since the MT7921 Bluetooth firmware was updated to build
20260224111243 (mediatek/BT_RAM_CODE_MT7961_1_2_hdr.bin, shipped in
Ubuntu linux-firmware 20260319.git217ca6e4), the Bluetooth USB function
on my laptop regularly disconnects from the bus and never comes back.
hci0 disappears until the machine is rebooted. Wi-Fi on the same chip
(mt7921e) keeps working.

With the previous firmware (build 20240219111427) on the same kernel,
the device occasionally disconnected but always re-enumerated within
about a second.

Hardware: ASUS TUF F15 FX506HC, MediaTek MT7921
   Bluetooth: USB 13d3:3563 (btusb/btmtk), usb 3-14
   Wi-Fi:     PCIe 14c3:7961 (mt7921e)
Kernel:    Ubuntu 7.0.0-44-generic (also seen on 7.0.0-38)
BlueZ:     5.85
Cmdline:   quiet splash pcie_aspm=off rfkill.default_state=1
            asus_wmi.fnlock_default=0

It happens both with and without Bluetooth traffic. Two recent
examples:

1) 2026-12-05, A2DP headset streaming, no SCO errors in this boot.
    A single disconnect, then the port cannot be enabled:

   08:38:26.599 usb 3-14: USB disconnect, device number 5
   08:38:27.700 usb usb3-port14: Cannot enable. Maybe the USB cable is bad?
   08:38:28.652 usb usb3-port14: attempt power cycle
   08:38:29.604 usb usb3-port14: Cannot enable. Maybe the USB cable is bad?
   08:38:30.399 usb 3-14: new full-speed USB device number 11 using xhci_hcd
   08:38:30.399 usb 3-14: Device not responding to setup address.
   08:38:30.812 usb 3-14: device not accepting address 11, error -71
   08:38:30.812 usb 3-14: WARN: invalid context state for evaluate 
context command.
   08:38:30.812 usb usb3-port14: unable to enumerate USB device

2) 2026-12-06, no Bluetooth device connected at all, 26 minutes after
    boot. A disconnect at 06:11:35 recovered within 0.5 s. At 06:28 the
    device went through several connect/disconnect cycles before it was
    lost:

   06:28:25.852 usb 3-14: USB disconnect, device number 8
   06:28:26.578 usb 3-14: new high-speed USB device number 9 using xhci_hcd
   06:28:26.709 Bluetooth: hci0: HW/SW Version: 0x008a008a, Build Time: 
20260224111243
   06:28:26.724 usb 3-14: USB disconnect, device number 9
   06:28:26.831 Bluetooth: hci0: Failed to write uhw reg(-19)
   06:28:27.947 usb 3-14: new high-speed USB device number 10 using xhci_hcd
   06:28:28.206 Bluetooth: hci0: Device setup in 126685 usecs
   06:28:28.446 usb 3-14: USB disconnect, device number 10
   06:28:29.535 usb usb3-port14: Cannot enable. Maybe the USB cable is bad?
   06:28:30.330 usb 3-14: new full-speed USB device number 12 using xhci_hcd
   06:28:30.442 usb usb3-port14: attempt power cycle
   06:28:30.820 usb 3-14: new high-speed USB device number 13 using xhci_hcd
   06:28:30.965 Bluetooth: hci0: Device setup in 126536 usecs
   06:28:31.695 usb 3-14: USB disconnect, device number 13
   06:28:32.783 usb usb3-port14: Cannot enable. Maybe the USB cable is bad?
   06:28:33.735 usb usb3-port14: attempt power cycle
   06:28:35.703 usb usb3-port14: Cannot enable. Maybe the USB cable is bad?
   06:28:35.703 usb usb3-port14: unable to enumerate USB device

In both cases the firmware loads and setup completes, but the device
drops off the bus again. Each time it comes back it falls to
full-speed, until the port cannot be enabled at all.

Per-boot history from the journal (same machine):

   Period          Kernel     BT fw build     Boots  Disconnects 
Unrecoverable
   23 Sep - 1 Oct  7.0.0-34   20240219111427  14     1            0
   1 Oct - 4 Oct   7.0.0-38   20240219111427  6      5            0
   4 Oct - 11 Oct  7.0.0-38   20260224111243  11     29           5

With 7.0.0-44 there were further unrecoverable losses on 3, 5 and 6
Dec. The kernel was the same before and after the firmware switch on
4 Oct, so I suspect the firmware, possibly combined with how btmtk/xhci
handle the reset.

I can test patches, an older/newer firmware blob or a mainline kernel.
Full logs are available on request.

Downstream report: https://bugs.launchpad.net/bugs/2170483

Thanks,
Presiyan Kostov
