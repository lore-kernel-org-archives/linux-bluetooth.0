Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798270341;
	b=lUfw65pEX+39sdDYWahA9RrisujL6mfmHENtseo4zfOgeRSggLO63NAYgrl3TlB4D6O1
	 NxBZn3BPLw9gYQJ18TvwCuyihGdm4NjQTPGqy3SZlng8xxRcSFi+YrhN4FnQ9DwSv8Y4J
	 bzgRJahZNUczEfvbfBFywwQYTdUgRCSuqDSyLkbLcWamrUirCQcRtNPiXixmQY2m3efzL
	 jXgIXBWEYrPdWueWU9bT4BT4GHr59rvFl5I0FD3pONpJsX4FDSkxy/lGCnKpEDbUSDP1K
	 XlIQZYZD3wWvtt/1EPrCKm35nSf5c6TAKUJggfphNWfIIfo4rR7p7wto27Q2g3Zce8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798270341;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=7ryYEB1SjhHh70zjzwMTKP9YaYe39JjbDtezbWc7r1U=;
	b=03OZOmI9MjSFVGEDJdmdI/Gh14bHBq9feilcx/8NeGdvaEJpk1cs3bew7O9G+NNsP7wH
	 FxOOfpKRCWt+HgBST/H11LuXgRQ9ifrNqL6jTR0uMf9l90vPw3oc7FNtAsd3n3iZTVceA
	 blVp9cVee+Gq8XW9N+UmaT34yyxTocxDvnyHIoaryqz4kSLK61xGKlCw5gCiVGx93Oa+F
	 B/WjdbjaAG67x2Q79tyOA4/wZCWU9Wz025mwcPYfb+2tfigKeU7m0Rk1S34KH8vmATnCL
	 JC44ODz/tREaroFB7NveksTIZ24jRRY7iBRoW4q3V2sfz5ywlZ3FZWYH0kpwXSg7zvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.ch;
	spf=pass smtp.mailfrom=protonmail.ch;
	dkim=pass header.d=protonmail.ch header.i=@protonmail.ch header.a=rsa-sha256 header.s=protonmail3 header.b=WE8+Bf+p;
	arc=none smtp.remote-ip=185.70.43.19
Received: from mail-4319.protonmail.ch (mail-4319.protonmail.ch [185.70.43.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C91CC606A31A
	for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 07:32:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C91CC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.ch header.i=@protonmail.ch header.a=rsa-sha256 header.s=protonmail3 header.b=WE8+Bf+p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.ch;
	s=protonmail3; t=1798270337; x=1798529537;
	bh=7ryYEB1SjhHh70zjzwMTKP9YaYe39JjbDtezbWc7r1U=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=WE8+Bf+pjRn8cwCwlijT7unjz3cgYTyshQpzztVQFBKRJqtqG9/X66Kd+E2eQB7xu
	 xiJ/HteUHVBjtwg1puUOAXNBj/0yKCkaIdO0yRHLun2uAJx8rFdroOdxD4ORJhOyeC
	 7Mg+8nAsiB4FIe/v+pdQXsZ1vBrrAGsQKVJyOqPEZRAKu33cqOGNKpbcTcDMSE73DA
	 +OLZhHXs9HUHX37Gs8VwcY14RTKRyAde/8jtSrZnjhszUfYjsvyxyW7ajUIWAmK1aZ
	 Mnft+lCQf5X5Zxlm6LsY6J9X5dq1wVyUrDZjWqRQ3DQs7HY5G9Ys6nUAiMD0Iu3IxG
	 q5pI37bZGkfgw==
Date: Sat, 26 Dec 2026 07:32:11 +0000
To: Max Chou <max.chou@realtek.com>
From: deniz <denizgu@protonmail.ch>
Cc: =?utf-8?Q?Veysi_=C3=96zg=C3=BCn?= <veysiiozgun@gmail.com>, Hilda Wu <hildawu@realtek.com>, "linux-bluetooth@vger.kernel.org" <linux-bluetooth@vger.kernel.org>, Ping-Ke Shih <pkshih@realtek.com>, Timlee <timlee@realtek.com>, Zong-Zhe Yang <kevin_yang@realtek.com>, "alex_lu@realsil.com.cn" <alex_lu@realsil.com.cn>, zoey_zhou <zoey_zhou@realsil.com.cn>, =?utf-8?B?6Zmz5rOT5Y+h?= <kevinchen@realtek.com>, Blc Dragon <fenix78563@gmail.com>
Subject: RE: rtl_bt: RTL8852BU rom_version 3 has no matching in rtl8852bu_fw.bin
Message-ID: <SRcv5lhMkGwQ5isr8tppX0lljfNZmlPm-qXKAmPJ54NjONRAmfJZ-bGw4902nthp_oZgZoGgGpXSvjjoisjHFMLJevLe4lk5aDKFO-dM9oU=@protonmail.ch>
In-Reply-To: <fb939060a1ff4cde9882ac7a485706bb@realtek.com>
References: <6fA7_pnseglPl3sGOhJ9Blqy9rvnEcG0jTZEaJxRmt7Z9hyouvO-WtWss7N_xgZMoV7kzNlEDt4sBFiCIiyfsfpUUnB-uAtOMwVjVeX-SDg=@protonmail.ch> <6027f64b0658478a91f0cadd4a6b051d@realtek.com> <20260926135219.13925-1-veysiiozgun@gmail.com> <yc7VRLmLN-PDdYMwaXvI3sFisOWdaDx-i1fC4oPWi_BnHhQR_PGwuXACYNEG-BbojooSsVrY_nYAFdWgf9lFIN1wRvtllooKnXD9ziU-xws=@protonmail.ch> <fb939060a1ff4cde9882ac7a485706bb@realtek.com>
Feedback-ID: 11591950:user:proton
X-Pm-Message-ID: 36ff77d5b38717c1528d31004ccae4a85010d614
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

Thanks Max,

I can confirm that with the 20261224-1 update of linux-firmware on Arch Lin=
ux (released yesterday), the Bluetooth device works correctly.

Much appreciated!  But please in the future release the firmware before the=
 device actually is sold on the market :)

-Deniz




On Monday, November 30th, 2026 at 3:27 AM, Max Chou <max.chou@realtek.com> =
wrote:

> Hi! Deniz,
> Please update the rtl_bt/rtl8852bu_fw.bin from linux-firmware project.
> The latest firmware file has been updated.
>=20
> BRs,
> Max
>=20
> -----Original Message-----
> From: deniz <denizgu@protonmail.ch>
> Sent: Sunday, November 29, 2026 7:32 PM
> To: Veysi =C3=96zg=C3=BCn <veysiiozgun@gmail.com>
> Cc: Hilda Wu <hildawu@realtek.com>; linux-bluetooth@vger.kernel.org; Ping=
-Ke Shih <pkshih@realtek.com>; Timlee <timlee@realtek.com>; Zong-Zhe Yang <=
kevin_yang@realtek.com>; Max Chou <max.chou@realtek.com>; alex_lu@realsil.c=
om.cn; zoey_zhou <zoey_zhou@realsil.com.cn>; =E9=99=B3=E6=B3=93=E5=8F=A1 <k=
evinchen@realtek.com>; Blc Dragon <fenix78563@gmail.com>
> Subject: Re: rtl_bt: RTL8852BU rom_version 3 has no matching in rtl8852bu=
_fw.bin
>=20
>=20
> External mail : This email originated from outside the organization. Do n=
ot reply, click links, or open attachments unless you recognize the sender =
and know the content is safe.
>=20
>=20
>=20
> Hello Hilda, since you mentioned November in your earlier email, I wanted=
 to ask if the new firmware is available on linux-firmware.
>=20
> Thanks,
> Deniz
>=20
>=20
>=20
> -------- Original Message --------
> On Saturday, 09/26/26 at 15:52 Veysi =C3=96zg=C3=BCn <veysiiozgun@gmail.c=
om> wrote:
> Hi Hilda, all,
>=20
> Thanks for confirming that eco 4 firmware is planned. I have the same con=
troller (0bda:b853, rom_version 3) and got it working with the patch from t=
he Windows driver. Along the way I found something that may matter for the =
Linux release: for this ROM revision, the Windows driver sends an extra ven=
dor command before each patch segment. The current btrtl download path neve=
r sends it.
>=20
> Hardware / software
> -------------------
>   Machine   : Lenovo LOQ 15ARP10E (83S0)
>   BT        : 0bda:b853, hci_rev 0x000b, lmp_subver 0x8852, rom_version 3
>   Wi-Fi     : RTL8852BE (rtw89_8852be), works fine
>   Kernel    : 7.1.5 (Kali), BlueZ 5.87
>   Windows   : Realtek driver 18.4032.0.3008 (rtkbtfilter.inf),
>               patch file rtl8852bd_mp_chip_new.dat
>=20
> What Windows sends (USBPcap capture of a radio off/on cycle)
> ------------------------------------------------------------
>   HCI_Read_Local_Version
>   for each of the 3 segments:
>     0xfc62 plen 9: 21 | le32 0x801200cc | le32 <segment addr>  -> status =
0
>     0xfc20 fragments of 252 bytes, index 1..0x7f then wraps to 1,
>       index restarts at 1 for every segment,
>       no 0x80 flag at the end of a segment
>   then one 0xfc20 with index 0x80 and no data -> status 0
>=20
>   segment addr    size
>   0x8010f720      61552
>   0x8010e990        568
>   0x801084e0       2900
>=20
> Afterwards Read_Local_Version returns hci_rev 0x3c91 and lmp_subver 0x950=
e.
>=20
> The fragments are byte-identical to the payload of each BTNIC003 entry (c=
hip_id 0x14, eco 4). In each entry, the two addresses are at +0x3df and
> +0x3e7, the payload length is at +0x400, and the payload starts at +0x408=
.
> The first segment has the same layout as the eco 1/2 subsections in rtl88=
52bu_fw.bin (code starts with f8630f62 and ends with the 07072db1 trailer).
>=20
> What does NOT work
> ------------------
> 1. Adding the eco 4 payload as an extra RTBTCore subsection and loading i=
t
>    through the existing v2 path (without 0xfc62). The controller stops
>    responding in the middle of the download ("command 0xfc20 tx timeout",
>    "download fw command failed (-110)"). After that, even 0xfc61 times ou=
t
>    and usbcore keeps resetting the device. Only a full power-off recovers=
 it.
>=20
> 2. Loading the patch from userspace (libusb) with the Windows sequence
>    before btusb binds. The patch itself is accepted (lmp_subver becomes
>    0x950e), but then btrtl_initialize() finds no ic_info for 0x950e, sets
>    drop_fw, sends 0xfc66 and the controller goes back to ROM.
>=20
> What works
> ----------
> I added a small path to btrtl_setup_rtl8723b() for 8852A-id / hci_rev 0xb=
 / USB / rom_version 3. It uses request_firmware() on the BTNIC003 file and=
 replays the sequence above. With it, the controller comes up with its real=
 BD_ADDR, registers with mgmt and scans normally.
> This is only a proof of concept and not meant for merging (it parses the =
vendor Windows file). I'm happy to share the diff and the pcapng if they he=
lp.
>=20
> Question
> --------
> Will the upcoming eco 4 firmware work with the existing RTBTCore download=
 path, or does this ROM revision also need 0xfc62 (or similar) on the drive=
r side? Either way, I can test pre-release firmware or driver patches on th=
is hardware.
>=20
> Thanks,
> Veysi =C3=96zg=C3=BCn
>=20
> 
