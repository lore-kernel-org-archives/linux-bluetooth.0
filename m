Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.2.86.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796555542;
	b=qULr4nYFKgqUKwgKdS/Y4YMvW+kq1kSi8vYvGdA6sc1O9ObpOp7AS/aDpi0NeZwOp3E5
	 v+xblIdm0kBuGNwRYymqJiLsJ8RAZGaRDHqwLlDs1z2+7lunFT8zyOcVW/EGLiKaadYz4
	 1lraz4QmnytQ5rOApvEZLXHODDwcti00us7dUnD4fuq7xrt/XFmyBaAUwqPlhd28rDyF2
	 AjqEs4VIhohckxB8IH+wtgKiEZnMAuQ19wEdIWSPfrZlEIofkfQxWMW24kTDjkwXuURgQ
	 be7zPtAw4+gwsdh9+Vm9YdMTBi/I6SEbFqGGD2IpT1yvxMynQUiHqfhgkUNqFJlz8fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796555542;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Date:From:To:Cc:Message-ID:References:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=r8C1XR+pjnsYKrJPBkPWiW2RMaC50V+kyU16H8jJEy0=;
	b=az9VuCT6cvFcSY/R/8bQ8A7WthF5MW+byW4r9v5HXtppum4nr9i3nPqropYHGQDmNGGO
	 iK6/0zaDGa4O+geKs/B5boJ7ZFwdexvBTzVv1Xno5iONMNqVgplAjuzZuTV58TGDYDn6N
	 FGhngHDounSzx1yHc6TqnC3lZdQKFvKAspFO52ndaZgGuR8J/ah8KsVKl5jDw9vQC5+sQ
	 MX1fi0VBzaxbxUMQnAlWSlx0TLEaIIEAHHJMTrOHAYuwJ50kZRVjXUC1q7yKAL5B1ofJ0
	 yKx8xORV0n0sf8xOaQxHE/s3+WMFNoP0lgXzc0vTqT4kKag7klKNheI+iPwoJYaeTYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=oP8RZp5R;
	arc=none smtp.remote-ip=34.2.86.21
Received: from sonic.asd.mail.yahoo.com (sonic-euwe4-0022.asd.mail.yahoo.com [34.2.86.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 182E3606A321
	for <linux-bluetooth@vger.kernel.org>; Sun,  6 Dec 2026 11:12:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 182E3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=oP8RZp5R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796555540; bh=r8C1XR+pjnsYKrJPBkPWiW2RMaC50V+kyU16H8jJEy0=; h=Date:From:To:Cc:References:Subject:Content-Type:From:Subject:Reply-To:Content-Type; b=oP8RZp5RaWQnws126Hcr26b1gLiNdNlnObdRU9AAghc4aOM+o5dwXgiXDJyQlRe3UYpACgDHTYTIDJAlkaK1s4Vd6S0bLFwm1nCFRaoKbWnNGFDmilCxGwdcnhjC272bBkwUFUEiggMx/QVlDfQXizZRSsp+Wl56wjEnMcU4YQInici4Tuht+1az2m8QAaIFN+nUbcMOgV5VpI96RGMJPnnk2XyEgGrhmCorHPanLsjr3+GWK5/xzfanQoYkUXNZIomsuHJL228w9XCkNh1kX0CL1uayh5IttaFsnr5uP04tc0kLTdc3p0RbxWzGU9y/sFN6dtW6ICrsHtQ1XC79cA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796555540; bh=Zj0iIJvN+fNcYaGtj2VAHjF7lU85s7OrUAlO8QtEGg9=; h=X-Sonic-MF:Date:From:To:Subject:From:Subject; b=Cm2a6mJo1VrERfRA23TZ9oWb2rHG5iE0mR8Y2Vn/Rr681MuPMr/Fm41blHCsYkcTCBUwfLG4fsn87JZceiGmNqJH35jYQPbD4WJ0aPeJA6DpKW7pHSg4pHw+2EWeBrh8K4M/Gresrv6nLnmK93amV+kEqlBvbtPE5wiq2uF7rDRKYUiSaGNTTjdQ0KLJGZI/VO6ecwLHywr3hwMoxMxczV8uh6QKe8OZM8Gca3LLbkDxj5cmbePQJVrN8VP9HcX490dDm8eZD6j6ZYv720Ze2j+Vz/ogzZ+r1z499/2NmT8tXBTDhaGemy3J4awJqk93Vq75BQk/TubGDnKIomAA9Q==
X-YMail-OSG: WeH1iWkVM1mClkbPjOYd9tl2UXhdXsUsOaXjG2.OmDjzpMFuFYztxzZASxGgQ6D
 NqAMNXXDhZvNypqatjNabWM2oGJwoKIM3C9qyEnab1cyrOtkvMU4kU2_EeQpaMFGoahsTfjHPyS2
 Iy.OHzf1QkJyNihsxraW3PYm3Xw9c2erTD.heqf2YSwdhIPo11UxBT1oJwABrzVHdFM539tj2hZU
 8IixpfkDwOwUVZrTztYzbR.d8y.aU6slVAVtmWlYsgZIOm58yJ21piXjZqIupukg40coMua24wxv
 C6zwblN4bUO8aRT0T_jL.QsUyVHwgBhDxyxrkoKpqH0NyHXwDQOsL1Cs5dFh6yolmeP0xs6Rh4Ln
 g5EmASyreMnd.ZQPKzt1KcTE5iCI9WhonaIrtQdV5b.yK6fEUWUMlhSk9QlC5oJXT81H_tRqXxKq
 ShDU06aGIMaZ11xH.VcvbTCUcnlazxsBDzrDAh9tQmEWg3UMFPGs.z3O9dgOvbxroNN_a4HR_lQa
 KlyjMbrx7V.2e0C3ERpuOZPALz989ntgLZzoMNGUjr.Vc6BqmPJqnVA1Ur6a5yhcxsBCErdMRtt1
 tOJQLDtT2QqPTfJg4eTQS1rqehxmnI7pRr108My8DBr3Sf2BC4k9LS68erqrsrRky4ma4L4QaNdn
 YGZ8hcguuaknX3zt6z0gRTFKNlOkeqkSt4T._kNKWsWZSsAIVJAyVKAhgFmdw5rhYl6.M4zh_JS5
 nwwNWr0ufp5ChXbIbIpdpBWMmbOGYqqQNl3KI5jErUBbL6_m7y7UlBRLdh8.tz8ms.4NjQEAUj4o
 pNk9FRiW4G2ieP.bN2nPCUP2GMzs68vAErqNtd8WbvurU0yfUbQdBrpuznRpJHhp4fhkKKLu7AIm
 UHBc2b6EBHdbo8EU3TKe0QWJDuvXtxuRVhLVF4V4Q2l0s5dPKOukAWaPiSznOGeYkrWGPksnMVGW
 Z2TP5.nm6_Vzf0_mSXuvaGHAcghRIPDodddYOVjsRVftkP4_.IXkKC4aW6srNfv1I6PVy40o3FBw
 ..9lLLf3QZL83NMCnuZiLDqDOYIx2W8iku8RDgcZKmXbVAnz47bDcNVQzETr9RIlZpNgx_9ffhCv
 GE5ZB7LC5LL_W.wCd8OmIzJZ3WOc3fFzaYY0dwT8Nyle2z5R__t1keH9ZXR3ufydy2wMhSpuhtuR
 zTg8jhzWB5bf_Eom1072emWlr9_9_0ooYItJ.w9mu8mxxqRSZMCpl.Hga8t.Oc_7vmEs9HuaWzIL
 5ZuiJBmTWPDNk2_xRCXbXRI3giLnHbcuTTfehgEv9u_T2JBzsvvss5oMza10Cd16XKswbfNHeiIY
 VYKpdA3xzIaw2FDivCMrFW0NfOjNsHWRjfxcjAYcFEDrrYZaXQ0i4NAi4E_M2bDsor8AvQC15ebi
 BDBrylSUk3SEpUn1ejGHwLt9oKLmu7htKAWtG2Wu0FDWGxbC8QU8rgra3taEtYUZadZIs_6Z_bhc
 3VQUECSflwYzTCRGu8k82_eGm6pVcWAlhRoK4RPgNrWs5W4UC97GkanbtObkbQKF7qGCUO0IR.xp
 6RGOJOe_BqyMrt6oqVwiW.kGeUXjWCzJfwyaamANJplFG6whk0Rysr6FSk_84pSSNnAEQ3gVCv9K
 _5WxLWMATyartbP0Y4tKLzJD1m95m7SAug0J__1Fs8AQ19SCpX0VI4F1mvq77lzEaR4FdQluuwu1
 UfbZAJ42Nf_KPvr.HRhnWWkdPl1Zg2Cg6aKoDZofxBTqGijhRTKz6sSGG8HwI91HMiDR01L44xL6
 gLVmIoPm8FI6shNrmoX4V7gQo.V1d2e1tTY3D.JwP0CECsoIwpifVzXDnxLsu545QVaNZtGTzZGx
 4zU5Cuy4Im4P_.aivEN6MdQYmAHkKZvq0qnuVxoaW7HCVWsiaqADNDunkduYUXx2hBBzcMrurs_m
 f9NbDKsZsqi7.hwrcahaem38AF0NYzOuXrav1GCPMHALEv0X2G4PSAststYIWGjIQwzPJ6JD7J35
 UMSswerXuCwinAGauGPIr_Vk24ca8Ir4S3iwZnC5hnbmeJB_pKWE-
X-Sonic-MF: <preso_man@yahoo.com>
X-Sonic-ID: 091853f9-4c29-4746-835e-ad8a94dc929b
Received: from sonic.gate.mail.ne1.yahoo.com by mail-asdoutdeli-p-cin-euwe4-prod-sonicconsumer-svc-104 with HTTP; Sun, 6 Dec 2026 11:12:20 +0000
Date: Sun, 6 Dec 2026 11:12:15 +0000 (UTC)
From: Presiyan Kostov <preso_man@yahoo.com>
To: "linux-bluetooth@vger.kernel.org" <linux-bluetooth@vger.kernel.org>
Cc: 
	"linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>, 
	"linux-firmware@kernel.org" <linux-firmware@kernel.org>, 
	"regressions@lists.linux.dev" <regressions@lists.linux.dev>
Message-ID: <545634072.435019.1796555535107@mail.yahoo.com>
References: <545634072.435019.1796555535107.ref@mail.yahoo.com>
Subject: [REGRESSION] Bluetooth: btmtk: MT7921 (13d3:3563) drops off USB and
 cannot re-enumerate (-71) with BT fw 20260224111243
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27159 YMailCLDNovation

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
Wi-Fi: PCIe 14c3:7961 (mt7921e)
Kernel: Ubuntu 7.0.0-44-generic (also seen on 7.0.0-38)
BlueZ: 5.85
Cmdline: quiet splash pcie_aspm=off rfkill.default_state=1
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
08:38:30.812 usb 3-14: WARN: invalid context state for evaluate context command.
08:38:30.812 usb usb3-port14: unable to enumerate USB device




2) 2026-12-06, no Bluetooth device connected at all, 26 minutes after
boot. A disconnect at 06:11:35 recovered within 0.5 s. At 06:28 the
device went through several connect/disconnect cycles before it was
lost:




06:28:25.852 usb 3-14: USB disconnect, device number 8
06:28:26.578 usb 3-14: new high-speed USB device number 9 using xhci_hcd
06:28:26.709 Bluetooth: hci0: HW/SW Version: 0x008a008a, Build Time: 20260224111243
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




Period Kernel BT fw build Boots Disconnects Unrecoverable
23 Sep - 1 Oct 7.0.0-34 20240219111427 14 1 0
1 Oct - 4 Oct 7.0.0-38 20240219111427 6 5 0
4 Oct - 11 Oct 7.0.0-38 20260224111243 11 29 5




With 7.0.0-44 there were further unrecoverable losses on 3, 5 and 6
Dec. The kernel was the same before and after the firmware switch on
4 Oct, so I suspect the firmware, possibly combined with how btmtk/xhci
handle the reset.




I can test patches, an older/newer firmware blob or a mainline kernel.
Full logs are available on request.




Downstream report: https://bugs.launchpad.net/bugs/2170483




Thanks,
Presiyan Kostov
