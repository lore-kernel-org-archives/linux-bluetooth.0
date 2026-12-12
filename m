Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071640;
	b=avZsFzF5OpZH62gefv/dhNDm/Zzdy8bQaVjRVKvw/Ll+v2zAUAM3XWBxTmuXQrU2I1IV
	 iipKJcUeK7yE7fiJEIRlrX/KbgMQdCB1bjWMaS3wCXJnIJGXk/pp55H0Me+/d8gYbWNeg
	 KRBFv2G0/McMHgsgf0PXLlsik68/hAuzn9b4fYaaQdJwzuKp7Rvo7eM2+J4Ulp2TmeX3m
	 TIu1J+3R0Oo2ENCudj+x2s26Vgwd0F44LeadDS5rPUhX45BqsQGzPzCTKrX+aXK1UUQfU
	 j1rL3eVdJleF7s/5h1osZKpLBQcUCfA74r29VWIeZ3pwSbQPWMGJ5216CFJmy/h8aPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071640;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=k/xxGiz9+KUwqnmCHnu7k+/MFuONS5x9AWwoOgFX3K4=;
	b=2EHgWN+pxMb+JVqY2RBuNqI1icKiRIflG3SPTtpFnd4nk9/gumboT4SZjdL26B1rmj/s
	 /k23H9h0pjHmH/q09bJ3IN15Kffq3M4mWxMVE3Qo6IpPvHQ+l2s25RAmC5eejBVuwCJau
	 AOHL4PX+Slg3eVteKq5labhkE08bHwI/Wk3zqxievn0fyw+I2IjRpV6RXHrOlSekgcga7
	 jJqeXXp+jqUERa7VgGGv2EFIt6bhIv/VsBVDqNGQjIozbwPrbrzatFj5OTSRvvXQfMSJR
	 DnziSp8+aKCPZh4VqYE71z5jiLXXlRvqujNsgeL/LnPFpXv0RGtN82S+nsdqYinamlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XIWCowUD;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E91F5606A31A
	for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 10:33:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E91F5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XIWCowUD
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so16907225e9.3
        for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 02:33:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797071638; x=1797676438; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=k/xxGiz9+KUwqnmCHnu7k+/MFuONS5x9AWwoOgFX3K4=;
        b=XIWCowUDoGAC1IvTUbMkUHVbMc1MI5RMfWMKUUPAt54phU19KnX0RPw0K6T6MurCGT
         iZHNrEEf7a+ArS3AI7tSSGWzEm55ew4xPpIaLYV20WIoaJLX0QfdI62FzyGSBxt3MQOF
         crN8YszyRfqU85eK7GLHoZBgd0yp+dFPTWFSq2JayZZsP7Jdy1sBY2hver+sLQIomKoX
         9VFTQFGiwKFM4JIAAmb/q4k1D2m1vO+7ziNwJHAtyQgfOzdMc7y/oKH94Ml/sq1PG3yk
         fi2OSW8xO9uDhc+U2iPtPkw9SUWNDPU0JjOOo+lohlBTQbPK+PJJOMkt5hoaA/6rgamp
         KaHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071638; x=1797676438;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k/xxGiz9+KUwqnmCHnu7k+/MFuONS5x9AWwoOgFX3K4=;
        b=PpUI2aO9uCGG1TdZ60dxSBbDtuJbpSd5SfPiUdaiKSPImxw0FvhUMmhLqBRi0Ng06a
         PNEnlte7AWHUFRseUuzRosvdvmCt+ATLOJBqdnCmRjzjAotfs+MJgeymVskpvXhqm2Jd
         nJDsIeqh0ZviaMiGgCdt/BGUqlrmkkAKwgLgZwDf6LiIG7FPAsXJtLjJtMloEDVMGO21
         5tORXieFtv6AJKjeKouC+ozO6fWF6OQhuDAIA0Ua18GWsCeMawjEH/d7Tgdf+uPyVZiY
         GORnfaHNVpbQY5y1GO5CzKXr1mUsMBArLDhua7D0rOEGpQXIzUfMFOlc/Cr+24Wts47a
         SXTQ==
X-Gm-Message-State: APuU4Z94hLnndNYCAmiWHwCkEPLpVxUhV/oR0aoyDOBWzXiVFykuGpxF
	PjhRA+nfH2+Q4vB/DLptlaZLAI2XJDpJkUS+SAlEcLuq5fNmOccuZe9p
X-Gm-Gg: AZFdTZeEhZGdnRsig+0OyNcgGUdSUWV2kUjtX4d2K2sjjJjgQ6fWc0ViJeKszdQ7IKG
	FV5kwKSu0crsqsgZSjv7M92OvjW4dVqJvShthBB60aBWsuHmspIjalpNbHLADCg9GI9NkWbq/Kd
	+fMLdM0eZ672T6uQs75Mb0QhA+a6QIreD7Verd5o8PRzm7i3ECuqFvNktXrG+RzFxn9osP/96De
	PJNh8QZXr19/XkBvur0AFj/D+RVyUzLqh1D3vQen1L1xMxa8Kd/b+ygyzmX1FyzCJ/EKMJOEjb9
	wL5e6xq8h8lhg/Pri/33tADKGXjrPKyplqifdaLr5mD0xbf8iuvBFIUEL+bRljLB1NFX5BEGKIM
	9FAV18VQ53+J7Wjklt/si4iOXIgpK6ydG2G3Rp5mPK/lcPfWPLjKHEiR/ZxPnFE3fG/DnkNMDuD
	EouoW2NpQLZWytCp5Y1CT18FNPhlSEDSIy8Xwn11dPLhW2N0RMuhm7FW6oSPIRq2ux8SoLaN4IV
	oPohan6H+XDeZyQKunLJPQkpDG6+rx1bCPOVvp/yXWpZsJQ75UA6Vuiu/akxUKfijuH6ENT4RIb
	bgHjqNceM+sBMUDAluyi5whjn5XEHycSB88YyyUrlOEQY8OKnFHLyohtkYzB3tFyJmqp4O+qu+v
	8DXeKpZplvO/Tmq16CE86q41WvYMIaAuQkXIxGKIaxPgC
X-Received: by 2002:a05:600c:5490:b0:4bc:1dce:fa58 with SMTP id 5b1f17b1804b1-4bc3689ebf2mr13000715e9.21.1797071638289;
        Sat, 12 Dec 2026 02:33:58 -0800 (PST)
Received: from ?IPv6:2a07:7e87:399d:0:3f95:6cc9:d6ee:70ab? ([2a07:7e87:399d:0:3f95:6cc9:d6ee:70ab])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a774a88sm127271725e9.5.2026.12.12.02.33.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:33:57 -0800 (PST)
Message-ID: <7036417aa17db628d7c1d4b877e10ba6b0bb5dee.camel@gmail.com>
Subject: Re: [PATCH v5 1/1] Bluetooth: btusb: support larger LE packets on
 TP-Link UB500
From: Andrea Mastellone <artu72@gmail.com>
To: cochcoder <cochcoder@proton.me>
Cc: linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, 
	luiz.dentz@gmail.com, marcel@holtmann.org, colinthart@gmail.com
Date: Sat, 12 Dec 2026 11:33:56 +0100
In-Reply-To: <XiL3WQgWHzF_iiLs_Hvc7z3tWgnABTsvWifshMmQpLNNZrXD0tH7BCizKQgIR2sgjygJ-Rfi1DOIUA0ph2wGVqiXNI533EBB9iTfHv-sgL0=@proton.me>
References: <20261013032742.497402-1-cochcoder@proton.me>
	 <20261029023235.1280321-1-cochcoder@proton.me>
	 <20261029023235.1280321-2-cochcoder@proton.me>
	 <7136cfd8f427b90d6d931a836e93dad5ea6164a0.1793296023.git.cochcoder@proton.me>
	 <5a7311d6f4cc94931fd753e5fe0d54a2a65f631a.1793315289.git.cochcoder@proton.me>
	 <282a1c09a1cf5f426d5bda333b39b3a1c3fc207b.camel@gmail.com>
	 <XiL3WQgWHzF_iiLs_Hvc7z3tWgnABTsvWifshMmQpLNNZrXD0tH7BCizKQgIR2sgjygJ-Rfi1DOIUA0ph2wGVqiXNI533EBB9iTfHv-sgL0=@proton.me>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0


Hi Kyle,

One more data point for when you get to this. Colin 't Hart reported
yesterday that rtl8761bu_fw.bin 0xdfc6d922 (linux-firmware 20261124)
makes a BLE mouse on the UB500 disconnect every 1-4 minutes with LL
Response Timeout (0x22), while the older 0x09a98a6b is stable:

https://lore.kernel.org/linux-bluetooth/CAMon-aSJKq--_0YtT3+ahOfcoLXzeqgZrd=
PL4VKq6Gk0a8qHoQ@mail.gmail.com/

My UB500 test of v5 also ran on 0xdfc6d922. So the firmware version
is worth recording in your N8 tests: part of what I saw (noise on
one side, about 1.5 credits per packet) may come from the firmware
and not only from the 27-byte buffers. I have not tried 0x09a98a6b.

Colin, I added you for context: this thread is about sending LE ACL
packets longer than the 27 bytes the UB500 reports, for hearing aid
audio (ASHA).

Thanks,

Andrea

On Thu, 2026-12-10 at 18:17 +0000, cochcoder wrote:
> Hi Andrea,
> Thanks for testing this, I only recently gotten my second N8 so I'll
> definitely look into this on my side as well and fix it when I get
> time.
> Thanks,
> Kyle
>=20
> -------- Original Message --------
> On Thursday, 12/10/26 at 11:30 Andrea Mastellone <artu72@gmail.com>
> wrote:
> On Thu, 2026-10-29 at 23:08 +0000, Kyle Pepper wrote:
> > The TP-Link UB500 (2357:0604) reports a 27-byte LE ACL packet
> > length
> > and
> > eight LE packets, although its reported maximum LE TX data length
> > is
> > 251 bytes. The small HCI packet length fragments ASHA audio
> > packets.
> > Direct controller testing received 251-byte LE HCI packets intact.
> >=20
> > Set the host LE ACL MTU to the reported maximum after
> > initialization
> > for
> > the observed 27/eight/eight-available/251 reports. Skip other
> > reports
> > without failing controller initialization.
> >=20
> > Keep the controller-reported packet count and available credits
> > unchanged
> > so transfers can use all eight credits. Leave BR/EDR accounting
> > unchanged.
> >=20
> > Assisted-by: LLM
> > Signed-off-by: Kyle Pepper <cochcoder@proton.me>
> > ---
> > v5:
> > - Keep the reported eight LE packet credits instead of reducing
> > them
> > to
> > =C2=A0 one, addressing Luiz's throughput concern.
> > - Keep automatic MTU selection and nonfatal handling of mismatched
> > reports.
> >=20
> > Matched 60-second single-N8 playback tests on the UB500 passed at
> > host MTU
> > 167/eight and 251/eight, with CLEAR listening and verified stock
> > restoration
> > between tests. The control had 3,236 complete audio SDUs and
> > 3,262/3,262 HCI
> > completions; the 251-byte setting had 3,234 SDUs and 3,260/3,260
> > completions.
> > Both used whole 167-byte HCI audio packets, reached three
> > outstanding
> > packets,
> > returned all credits and had no socket EAGAIN or disconnection.
> > PipeWire's
> > actual SO_SNDBUF stayed 4608. Tests used the exact callback ported
> > to
> > the
> > Arch-based ASHA 7.2.9 kernel; fresh upstream object builds run
> > before
> > sending.
> >=20
> > An earlier 251/eight trial sounded clear but stalled after about 40
> > seconds
> > of audio transmission and ended with HCI Connection Timeout (0x08),
> > with seven
> > completions pending. Restoration succeeded. Its cause remains
> > unexplained;
> > the successful comparison does not erase that failure.
> >=20
> > These are normal single-CI playback results. They do not establish
> > eight
> > physical 251-byte slots, mixed BR/EDR+LE capacity, bilateral
> > recovery,
> > exceptional congestion behavior, other firmware or long-duration
> > reliability.
> >=20
> > =C2=A0drivers/bluetooth/btusb_main.c | 16 ++++++++++++++++
> > =C2=A01 file changed, 16 insertions(+)
> >=20
> >=20
> > base-commit: 1081a6ef8f1e0661fd52eb3f878691b0b96cdff9
> >=20
> > diff --git a/drivers/bluetooth/btusb_main.c
> > b/drivers/bluetooth/btusb_main.c
> > index 92a78a7e6..9cc3dd240 100644
> > --- a/drivers/bluetooth/btusb_main.c
> > +++ b/drivers/bluetooth/btusb_main.c
> > @@ -2972,6 +2972,19 @@ static int btusb_setup_realtek(struct
> > hci_dev
> > *hdev)
> > =C2=A0=09return ret;
> > =C2=A0}
> >=20
> > +static int btusb_ub500_post_init(struct hci_dev *hdev)
> > +{
> > +=09if (hdev->le_mtu !=3D 27 ||
> > +=09=C2=A0=C2=A0=C2=A0 hdev->le_pkts !=3D 8 || hdev->le_cnt !=3D 8 ||
> > +=09=C2=A0=C2=A0=C2=A0 hdev->le_max_tx_len !=3D 251)
> > +=09=09return 0;
> > +
> > +=09bt_dev_info(hdev, "LE ACL MTU 27 -> %u; LE packets 8
> > unchanged",
> > +=09=09=C2=A0=C2=A0=C2=A0 hdev->le_max_tx_len);
> > +=09hdev->le_mtu =3D hdev->le_max_tx_len;
> > +=09return 0;
> > +}
> > +
> > =C2=A0static int btusb_recv_event_realtek(struct hci_dev *hdev, struct
> > sk_buff *skb)
> > =C2=A0{
> > =C2=A0=09if (skb->len >=3D HCI_EVENT_HDR_SIZE + 1 &&
> > @@ -4715,6 +4728,9 @@ static int btusb_probe(struct usb_interface
> > *intf,
> > =C2=A0=09=C2=A0=C2=A0=C2=A0 (id->driver_info & BTUSB_REALTEK)) {
> > =C2=A0=09=09btrtl_set_driver_name(hdev, btusb_driver.name);
> > =C2=A0=09=09hdev->setup =3D btusb_setup_realtek;
> > +=09=09if (le16_to_cpu(data->udev->descriptor.idVendor)
> > =3D=3D
> > 0x2357 &&
> > +=09=09=C2=A0=C2=A0=C2=A0 le16_to_cpu(data->udev->descriptor.idProduct)
> > =3D=3D
> > 0x0604)
> > +=09=09=09hdev->post_init =3D btusb_ub500_post_init;
> > =C2=A0=09=09hdev->shutdown =3D btrtl_shutdown_realtek;
> > =C2=A0=09=09hdev->reset =3D btusb_rtl_reset;
> > =C2=A0=09=09hdev->hw_error =3D btusb_rtl_hw_error;
>=20
> Hi Kyle,
>=20
> I tested v5 on a UB500 with a binaural pair (Cochlear Nucleus 7 left,
> Nucleus 8 right). On the host side the patch does what it says, but
> with this unit the audio did not come through clean, so I cannot give
> a Tested-by. Details below in case they help.
>=20
> Setup: Fedora 45, Linux 7.3.8 with btusb rebuilt with v5 (and my
> bluetooth.ko with the ident-0 fix and a CE length of 3.75 ms), BlueZ
> 5.88, PipeWire 1.6.12 with the ASHA code of master and !3234. The
> UB500 was on a USB extension cable about 30 cm from my head, RSSI
> -50..-56 dBm. The internal AX210 was powered off. The same devices on
> the AX210 run at 50 packets/s per side with clean audio.
>=20
> Controller: RTL8761BU, fw 0xdfc6d922. LE Read Buffer Size returned
> 27 x 8 and LE Read Maximum Data Length 251/251, so the patch applied:
> "hci1: LE ACL MTU 27 -> 251; LE packets 8 unchanged".
>=20
> Results (btmon, bpftrace on the L2CAP credits, listening):
>=20
> 1. N7 + N8: every audio packet went out as one 167-byte ACL packet,
> =C2=A0=C2=A0 so no fragmentation any more. The N8 dropped with 0x08 one s=
econd
> =C2=A0=C2=A0 after the stream started. It was still on LE 1M, the same ca=
se as
> =C2=A0=C2=A0 the first-stream failure I described in PipeWire !3234, so n=
ot
> =C2=A0=C2=A0 related to this patch. The N7 ran at 50 packets/s with 50
> =C2=A0=C2=A0 completions and 50 credits returned per second, but I heard =
only
> =C2=A0=C2=A0 noise on that side.
>=20
> 2. N7 alone (1M, it has no 2M): 50/50/50 for the whole test, no
> =C2=A0=C2=A0 expired packets, no EAGAIN. Speech was audible but very meta=
llic.
>=20
> 3. N8 alone, moved to 2M by hand with LE Set PHY before playing: no
> =C2=A0=C2=A0 disconnection, but only 30-34 packets/s were sent and comple=
ted
> =C2=A0=C2=A0 (every third packet expired in PipeWire), and the N8 returne=
d 45-
> 51
> =C2=A0=C2=A0 credits per second, about 1.5 credits per packet sent. On th=
e
> AX210
> =C2=A0=C2=A0 credits always equal packets. Audio: a little noise, then si=
lence.
>=20
> Also, with the UB500 the second LE connection did not come up while
> the first was active: the N8 stayed in LE Create Connection
> indefinitely while the N7 was connected, and connected as soon as I
> blocked the N7.
>=20
> So the link layer looks healthy and the host no longer fragments, but
> what reaches the devices seems damaged, and the N8 counts more L2CAP
> PDUs than were sent. This would fit the firmware still using 27-byte
> LE buffers for host data. I cannot see the air side, so that is only
> a
> guess. With more than one packet in flight, consecutive packets would
> then overwrite each other, which could explain why two devices were
> worse than one. Your single-N8 runs sounded clear, so firmware
> version
> or the number of packets in flight might make the difference. Your
> earlier 40-second stall may be the same thing.
>=20
> Differences from your setup that could matter: my host sets a channel
> classification (14 data channels) and a CE length of 3.75 ms, and my
> BlueZ does not request 2M. I can repeat the tests without these, or
> with a debug build if you have one, and I can share the captures.
>=20
> Thanks,
>=20
> Andrea
