Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795951904;
	b=wwwg5Pg5hHiMAxFrN6YKx0R/8PUiVQgY48qga7r2QLsOp1kaowg1Nl/FU6UKslr0wHZ6
	 5mLimKnYISGw8K2bGyhablhWg/binxmsy9OzrTkTCAzfDcC4hv48q3y3upWzGGAF+dnwm
	 fnfwpujOBNoUc8Ix+OTtaKCBMFew8iL9NGB19fw/fRgtu5AF4LUbOiSKpd60ArE+qqb1w
	 0eDZsMayLCY1EEDpuuKGM8pP43Bka6nkurAhAmEtFOfzAoALgatimB7H1SwmeBv4dyzJR
	 S5Lo56M//nF94qoKUbyMfWF5Hr4+LJ7Xv+rCO+9d3DNj25MIwzZrIlBAt1ndBuDaZKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795951904;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=jeGJCLvR+pb2lVIdoJ7902S3DDoPDSuyWULIrpKNpG8=;
	b=jc6T9nF+/ullPymIQrXOuHda1Mxkhg0fB/qFWBBVHBsIqAjVjaahIwUdRH/jzo/SokEo
	 ditd8RKsDCIYEQ2nEElr0ws+u8C4wJ1pSOZPkWoo3RlcdCj6OH+m474XZxpioWp9GxTb0
	 ViJC7PS2WgNbKMJ5tLianhDZ822791t0FxqtB0cR0GREdwAHDupv8V/CzAuH5K0U6E7yF
	 aZJFufDBjyNhflMtvJHq65QcezBZbQ1Yq/HPASHZKNjsNcVZPQ9NqJ2JxMf113cVjk5i5
	 4PLmOzjlldZlGdEMLUmI7dWG8/OPc8QmB/mAWjKoIw8JXE39olFDOWYlbNAv+MeyG2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.ch;
	spf=pass smtp.mailfrom=protonmail.ch;
	dkim=pass header.d=protonmail.ch header.i=@protonmail.ch header.a=rsa-sha256 header.s=protonmail3 header.b=dmsHIhJ7;
	arc=none smtp.remote-ip=109.224.244.30
Received: from mail-24430.protonmail.ch (mail-24430.protonmail.ch [109.224.244.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5006C606A31C
	for <linux-bluetooth@vger.kernel.org>; Sun, 29 Nov 2026 11:31:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5006C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.ch header.i=@protonmail.ch header.a=rsa-sha256 header.s=protonmail3 header.b=dmsHIhJ7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.ch;
	s=protonmail3; t=1795951900; x=1796211100;
	bh=jeGJCLvR+pb2lVIdoJ7902S3DDoPDSuyWULIrpKNpG8=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=dmsHIhJ7vvxV2E+EkWFfoZgn01IPuz2IUOAhAPlYV9CZ2IdSpBNnHhUDqCxAodZyX
	 HxxE/2b8lwzS5oEKP102hRMr30K6t4XdV69wMLUiQF8oRuvAtpcZ0MreIiA12/lmbm
	 rmIMR5nWB1fqpaqiGBMFWUwbdBHw3IGxH5uNTAPtzutMl+b2AqDvT8VkzcmE7MbDiN
	 nYRVxYwMmFhAUIoj7jxUJmRXGIpy/2vaJOW4awvg3LjUswU+Mls/WURJCoJ7HBI3Ie
	 2ed/4MCAUFjxlj6ZsbHFEs7gvBGRMSNrDgB2NwoIIdwp2Q93eNyUv+PnSatd/6ue6c
	 UQtra8YajpVsw==
Date: Sun, 29 Nov 2026 11:31:35 +0000
To: =?utf-8?Q?Veysi_=C3=96zg=C3=BCn?= <veysiiozgun@gmail.com>
From: deniz <denizgu@protonmail.ch>
Cc: Hilda Wu <hildawu@realtek.com>, linux-bluetooth@vger.kernel.org, Ping-Ke Shih <pkshih@realtek.com>, Timlee <timlee@realtek.com>, Zong-Zhe Yang <kevin_yang@realtek.com>, Max Chou <max.chou@realtek.com>, alex_lu@realsil.com.cn, zoey_zhou@realsil.com.cn, kevinchen@realtek.com, Blc Dragon <fenix78563@gmail.com>
Subject: Re: rtl_bt: RTL8852BU rom_version 3 has no matching in rtl8852bu_fw.bin
Message-ID: <yc7VRLmLN-PDdYMwaXvI3sFisOWdaDx-i1fC4oPWi_BnHhQR_PGwuXACYNEG-BbojooSsVrY_nYAFdWgf9lFIN1wRvtllooKnXD9ziU-xws=@protonmail.ch>
In-Reply-To: <20260926135219.13925-1-veysiiozgun@gmail.com>
References: <6fA7_pnseglPl3sGOhJ9Blqy9rvnEcG0jTZEaJxRmt7Z9hyouvO-WtWss7N_xgZMoV7kzNlEDt4sBFiCIiyfsfpUUnB-uAtOMwVjVeX-SDg=@protonmail.ch> <6027f64b0658478a91f0cadd4a6b051d@realtek.com> <20260926135219.13925-1-veysiiozgun@gmail.com>
Feedback-ID: 11591950:user:proton
X-Pm-Message-ID: 6b57ac18eea95638c6538878cef0e0705e519818
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hello Hilda, since you mentioned November in your earlier email, I wanted t=
o ask if the new firmware is available on linux-firmware.

Thanks,
Deniz



-------- Original Message --------
On Saturday, 09/26/26 at 15:52 Veysi =C3=96zg=C3=BCn <veysiiozgun@gmail.com=
> wrote:
Hi Hilda, all,

Thanks for confirming that eco 4 firmware is planned. I have the same
controller (0bda:b853, rom_version 3) and got it working with the patch
from the Windows driver. Along the way I found something that may matter
for the Linux release: for this ROM revision, the Windows driver sends an
extra vendor command before each patch segment. The current btrtl
download path never sends it.

Hardware / software
-------------------
  Machine   : Lenovo LOQ 15ARP10E (83S0)
  BT        : 0bda:b853, hci_rev 0x000b, lmp_subver 0x8852, rom_version 3
  Wi-Fi     : RTL8852BE (rtw89_8852be), works fine
  Kernel    : 7.1.5 (Kali), BlueZ 5.87
  Windows   : Realtek driver 18.4032.0.3008 (rtkbtfilter.inf),
              patch file rtl8852bd_mp_chip_new.dat

What Windows sends (USBPcap capture of a radio off/on cycle)
------------------------------------------------------------
  HCI_Read_Local_Version
  for each of the 3 segments:
    0xfc62 plen 9: 21 | le32 0x801200cc | le32 <segment addr>  -> status 0
    0xfc20 fragments of 252 bytes, index 1..0x7f then wraps to 1,
      index restarts at 1 for every segment,
      no 0x80 flag at the end of a segment
  then one 0xfc20 with index 0x80 and no data -> status 0

  segment addr    size
  0x8010f720      61552
  0x8010e990        568
  0x801084e0       2900

Afterwards Read_Local_Version returns hci_rev 0x3c91 and lmp_subver 0x950e.

The fragments are byte-identical to the payload of each BTNIC003 entry
(chip_id 0x14, eco 4). In each entry, the two addresses are at +0x3df and
+0x3e7, the payload length is at +0x400, and the payload starts at +0x408.
The first segment has the same layout as the eco 1/2 subsections in
rtl8852bu_fw.bin (code starts with f8630f62 and ends with the 07072db1
trailer).

What does NOT work
------------------
1. Adding the eco 4 payload as an extra RTBTCore subsection and loading it
   through the existing v2 path (without 0xfc62). The controller stops
   responding in the middle of the download ("command 0xfc20 tx timeout",
   "download fw command failed (-110)"). After that, even 0xfc61 times out
   and usbcore keeps resetting the device. Only a full power-off recovers i=
t.

2. Loading the patch from userspace (libusb) with the Windows sequence
   before btusb binds. The patch itself is accepted (lmp_subver becomes
   0x950e), but then btrtl_initialize() finds no ic_info for 0x950e, sets
   drop_fw, sends 0xfc66 and the controller goes back to ROM.

What works
----------
I added a small path to btrtl_setup_rtl8723b() for
8852A-id / hci_rev 0xb / USB / rom_version 3. It uses request_firmware() on
the BTNIC003 file and replays the sequence above. With it, the controller
comes up with its real BD_ADDR, registers with mgmt and scans normally.
This is only a proof of concept and not meant for merging (it parses the
vendor Windows file). I'm happy to share the diff and the pcapng if they
help.

Question
--------
Will the upcoming eco 4 firmware work with the existing RTBTCore download
path, or does this ROM revision also need 0xfc62 (or similar) on the
driver side? Either way, I can test pre-release firmware or driver patches
on this hardware.

Thanks,
Veysi =C3=96zg=C3=BCn

