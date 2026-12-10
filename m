Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920245;
	b=p9Xw3eg+qZyWwnhJXEuVTk/DLcBpEP7XW5GVoLQ+iGHPG8swHPwJzqTcYgGxP8PcU/gZ
	 p7rNtKv9N38gizaS7UHBOHZv7jwX+tRO0vuQrDsu6oQjkzWKebSsFc6V9eHq0GeiQZR4z
	 qP3cCyOxAK9A86xpT6a9hxG/qrRWAcPy2YGi/Mp4e1XVs08aHML4wOCm+n4pd87awnM8c
	 /7XXFXZnWlbDALBAiwq1GzNINxY6B9MQw/4tBl4StzkrI0zBcLuC6XfEZ0r6f1nBlp/x4
	 bUwnx0rJBP4Yj8s13OE/K4Dggt1rwjzeRQzLgDShO4EZz035NJueixrq9v2Y7YLPPbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=5vj2SUtubFUFlu8NVG2trrW+zhdtg4wWFvS6Y/FiRwg=;
	b=x0jIY/LR/4IkQecWlKEQxygpzDrJkIx1aP0cLMuCEJDMFuCDNpYSNiquawnz4UNDlh75
	 YYq3gsZTck/NfDi2YTfxM35KZGqeoK0DZB1IWQqXh/c/zGWXniDnZbsXqaxJAh0S00gvo
	 xU8aWVOiItXflyFqGyuMC5o/Fv3gAFr8lWVljEvdtjc/wWijvbqSy9iClR5QgvFb57py/
	 JKsE6x1nCyHVvoiU9NPyNgmKGbPfTmwv4z6O5fpnGYDknj6IxLeeIvhHCuj+Csi4Kn0NS
	 L01fUyIAdQVo9vnGqJpUx3nWBWXsAIWxp5+6w1I0qSe0TeobaMimfWKwttusO9x+XTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N0ss+nX1;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F3DE606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:30:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F3DE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N0ss+nX1
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so19632715e9.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:30:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796920243; x=1797525043; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=5vj2SUtubFUFlu8NVG2trrW+zhdtg4wWFvS6Y/FiRwg=;
        b=N0ss+nX1Uy7kwSrVSGKjthzE6pZswPlwN4DcwIOCPiMs8H2YzxL9IKBIRDy1ljYvqJ
         4I3fZyigac5qJbhmlHeWJZO1HXBmjCiYoCzlfzliEO2PUV3/y9ZAuGvZZCiWRo4prqCm
         Z1mWkEbMPsAxRIkXBg76jweHQpIy5LLGQ5GcIedRN20Lhv2PvG/eBq1WaUmuxpBTIqtA
         ipvoY4spm2Lw44xVzqlBNNy+ZGy/T5baRxQpLdEH5Yn2pm/IqVEVgd7ipwhVfucs9yWF
         FQEafjxrQe/L0ZAHJhtZtOwHAfqV2EbLcK1SxKHQZM5xK+VaL/4jwT33br1CnEKNQ02V
         2XQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920243; x=1797525043;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5vj2SUtubFUFlu8NVG2trrW+zhdtg4wWFvS6Y/FiRwg=;
        b=n9fldljtI+KOMFdXojJRgwceJZkhx/TK0Qr/bBW+Vr5l5bObyiUtN3O6ToHyJejGu7
         nrfztc5fgRHjMb7KAtPUXpYcRyJdC2QgecUOoTRD4Qw/kKntgXe+BaADBM9mROmhAdAq
         XlNxsFtg8NVUgEaQrc9FNzMLSiywC54iGhc5bYDVyMXNo5zBAuTnuZ+RYOJfqmlbKIAH
         B3UuOVlecxDSN2uuvRJJP7mrGTNwv9mrMxURl2okajBuYk6FBUQ9U8u2taI5+NLhfmCI
         eqlU7lI/Qq19w+offzIR2gorpkj/nZPPvZ/8M5P9BrJXJdM4EM+GvVmiK1hKJpcIO0L0
         9pZA==
X-Forwarded-Encrypted: i=1; AL+hErGuJ76pLn4V1gDgmFqEbNTqd6kNovTL1MYuWmE6iL7hLTKR1+IIIcQL71l+FHyYhBk8CHIVRYQoiiJUiFWPjNE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+VvMldGylaGUKrVwdhssFglEGsuMwCoQRACAlJk7EN6liwvKJY
	KkfNyR5jVVI5gW5AdUse5G/nDASE3P6nIlGNEV2RCuoIe9y1kCYRGjMV
X-Gm-Gg: AZFdTZeygCISiRbhiUNGFFYqT2VemlPjah08fg/g0OSqKKuU2wV42Vjf8s+E2ovBVid
	r9cJvSGwjwXe0cES6qQ2zs2gA7uAHO0eBzAXrZg6WJd7RLAPF47hoHokn0nIb4htppfb+W0ldy7
	i5B+Y0M6tU6zc5nNUVQLOurMAc9aNBZC9Yx+hVpzEb9ymw+mGyFOATwHTA+tOd2pcxt2JUmA4nf
	hOZ+uOQC27AMURb/bCs5b2ccC/9413uO5sGFM4kfFX/O7XH+ge7lUzu5jT8oYM8BPZnS+Sc2Nov
	cPASUuby4VdsH6PJ2JdXX4k1ovdr8K4r+uDC9PgJi4kiFN1ZT9c25ygxuqBRdXn1BB3LQ6jDCFw
	PPHevvxd1KdHDrRQA/UNrYrQTC3FQvEO2cRNGmcJaBupiOVZjdNYxmnP0mxMl5nLImD0KHkXQLP
	lMwXHB2jC0g1jPlL5Hk50/C4m8xKGig5xEKn0co3+Qy6YycZJwPl7zfFq/Bxws9AZcyN+/f3+5K
	QgqgUM0rkOIzmbYr9hGlbO0kPPlW1CHZXr7Kx1VWP5fjpRSgl5/1b5fTRLNcRovefWt+MblnXji
	3GODNqQV4rpwqgaOcWzG4wYv/DcGbAfeUA/a9FF1DHoHodTqfZTRhkMZWJ0W8Fifa7+EqgxM2Ho
	BYzQNDvquRztztEGfM/JGU+B8t63mxHNWXrnROLLl0d0I
X-Received: by 2002:a05:600c:3b07:b0:4bb:a5e1:720a with SMTP id 5b1f17b1804b1-4bc0ed1901emr124115885e9.15.1796920242487;
        Thu, 10 Dec 2026 08:30:42 -0800 (PST)
Received: from ?IPv6:2a07:7e87:399d:0:3f95:6cc9:d6ee:70ab? ([2a07:7e87:399d:0:3f95:6cc9:d6ee:70ab])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm15083297f8f.46.2026.12.10.08.30.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:30:42 -0800 (PST)
Message-ID: <282a1c09a1cf5f426d5bda333b39b3a1c3fc207b.camel@gmail.com>
Subject: Re: [PATCH v5 1/1] Bluetooth: btusb: support larger LE packets on
 TP-Link UB500
From: Andrea Mastellone <artu72@gmail.com>
To: Kyle Pepper <cochcoder@proton.me>, linux-bluetooth@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, luiz.dentz@gmail.com, marcel@holtmann.org
Date: Thu, 10 Dec 2026 17:30:41 +0100
In-Reply-To: <5a7311d6f4cc94931fd753e5fe0d54a2a65f631a.1793315289.git.cochcoder@proton.me>
References: <20261013032742.497402-1-cochcoder@proton.me>
	 <20261029023235.1280321-1-cochcoder@proton.me>
	 <20261029023235.1280321-2-cochcoder@proton.me>
	 <7136cfd8f427b90d6d931a836e93dad5ea6164a0.1793296023.git.cochcoder@proton.me>
	 <5a7311d6f4cc94931fd753e5fe0d54a2a65f631a.1793315289.git.cochcoder@proton.me>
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

On Thu, 2026-10-29 at 23:08 +0000, Kyle Pepper wrote:
> The TP-Link UB500 (2357:0604) reports a 27-byte LE ACL packet length
> and
> eight LE packets, although its reported maximum LE TX data length is
> 251 bytes. The small HCI packet length fragments ASHA audio packets.
> Direct controller testing received 251-byte LE HCI packets intact.
>=20
> Set the host LE ACL MTU to the reported maximum after initialization
> for
> the observed 27/eight/eight-available/251 reports. Skip other reports
> without failing controller initialization.
>=20
> Keep the controller-reported packet count and available credits
> unchanged
> so transfers can use all eight credits. Leave BR/EDR accounting
> unchanged.
>=20
> Assisted-by: LLM
> Signed-off-by: Kyle Pepper <cochcoder@proton.me>
> ---
> v5:
> - Keep the reported eight LE packet credits instead of reducing them
> to
> =C2=A0 one, addressing Luiz's throughput concern.
> - Keep automatic MTU selection and nonfatal handling of mismatched
> reports.
>=20
> Matched 60-second single-N8 playback tests on the UB500 passed at
> host MTU
> 167/eight and 251/eight, with CLEAR listening and verified stock
> restoration
> between tests. The control had 3,236 complete audio SDUs and
> 3,262/3,262 HCI
> completions; the 251-byte setting had 3,234 SDUs and 3,260/3,260
> completions.
> Both used whole 167-byte HCI audio packets, reached three outstanding
> packets,
> returned all credits and had no socket EAGAIN or disconnection.
> PipeWire's
> actual SO_SNDBUF stayed 4608. Tests used the exact callback ported to
> the
> Arch-based ASHA 7.2.9 kernel; fresh upstream object builds run before
> sending.
>=20
> An earlier 251/eight trial sounded clear but stalled after about 40
> seconds
> of audio transmission and ended with HCI Connection Timeout (0x08),
> with seven
> completions pending. Restoration succeeded. Its cause remains
> unexplained;
> the successful comparison does not erase that failure.
>=20
> These are normal single-CI playback results. They do not establish
> eight
> physical 251-byte slots, mixed BR/EDR+LE capacity, bilateral
> recovery,
> exceptional congestion behavior, other firmware or long-duration
> reliability.
>=20
> =C2=A0drivers/bluetooth/btusb_main.c | 16 ++++++++++++++++
> =C2=A01 file changed, 16 insertions(+)
>=20
>=20
> base-commit: 1081a6ef8f1e0661fd52eb3f878691b0b96cdff9
>=20
> diff --git a/drivers/bluetooth/btusb_main.c
> b/drivers/bluetooth/btusb_main.c
> index 92a78a7e6..9cc3dd240 100644
> --- a/drivers/bluetooth/btusb_main.c
> +++ b/drivers/bluetooth/btusb_main.c
> @@ -2972,6 +2972,19 @@ static int btusb_setup_realtek(struct hci_dev
> *hdev)
> =C2=A0=09return ret;
> =C2=A0}
> =C2=A0
> +static int btusb_ub500_post_init(struct hci_dev *hdev)
> +{
> +=09if (hdev->le_mtu !=3D 27 ||
> +=09=C2=A0=C2=A0=C2=A0 hdev->le_pkts !=3D 8 || hdev->le_cnt !=3D 8 ||
> +=09=C2=A0=C2=A0=C2=A0 hdev->le_max_tx_len !=3D 251)
> +=09=09return 0;
> +
> +=09bt_dev_info(hdev, "LE ACL MTU 27 -> %u; LE packets 8
> unchanged",
> +=09=09=C2=A0=C2=A0=C2=A0 hdev->le_max_tx_len);
> +=09hdev->le_mtu =3D hdev->le_max_tx_len;
> +=09return 0;
> +}
> +
> =C2=A0static int btusb_recv_event_realtek(struct hci_dev *hdev, struct
> sk_buff *skb)
> =C2=A0{
> =C2=A0=09if (skb->len >=3D HCI_EVENT_HDR_SIZE + 1 &&
> @@ -4715,6 +4728,9 @@ static int btusb_probe(struct usb_interface
> *intf,
> =C2=A0=09=C2=A0=C2=A0=C2=A0 (id->driver_info & BTUSB_REALTEK)) {
> =C2=A0=09=09btrtl_set_driver_name(hdev, btusb_driver.name);
> =C2=A0=09=09hdev->setup =3D btusb_setup_realtek;
> +=09=09if (le16_to_cpu(data->udev->descriptor.idVendor) =3D=3D
> 0x2357 &&
> +=09=09=C2=A0=C2=A0=C2=A0 le16_to_cpu(data->udev->descriptor.idProduct) =
=3D=3D
> 0x0604)
> +=09=09=09hdev->post_init =3D btusb_ub500_post_init;
> =C2=A0=09=09hdev->shutdown =3D btrtl_shutdown_realtek;
> =C2=A0=09=09hdev->reset =3D btusb_rtl_reset;
> =C2=A0=09=09hdev->hw_error =3D btusb_rtl_hw_error;

Hi Kyle,

I tested v5 on a UB500 with a binaural pair (Cochlear Nucleus 7 left,
Nucleus 8 right). On the host side the patch does what it says, but
with this unit the audio did not come through clean, so I cannot give
a Tested-by. Details below in case they help.

Setup: Fedora 45, Linux 7.3.8 with btusb rebuilt with v5 (and my
bluetooth.ko with the ident-0 fix and a CE length of 3.75 ms), BlueZ
5.88, PipeWire 1.6.12 with the ASHA code of master and !3234. The
UB500 was on a USB extension cable about 30 cm from my head, RSSI
-50..-56 dBm. The internal AX210 was powered off. The same devices on
the AX210 run at 50 packets/s per side with clean audio.

Controller: RTL8761BU, fw 0xdfc6d922. LE Read Buffer Size returned
27 x 8 and LE Read Maximum Data Length 251/251, so the patch applied:
"hci1: LE ACL MTU 27 -> 251; LE packets 8 unchanged".

Results (btmon, bpftrace on the L2CAP credits, listening):

1. N7 + N8: every audio packet went out as one 167-byte ACL packet,
   so no fragmentation any more. The N8 dropped with 0x08 one second
   after the stream started. It was still on LE 1M, the same case as
   the first-stream failure I described in PipeWire !3234, so not
   related to this patch. The N7 ran at 50 packets/s with 50
   completions and 50 credits returned per second, but I heard only
   noise on that side.

2. N7 alone (1M, it has no 2M): 50/50/50 for the whole test, no
   expired packets, no EAGAIN. Speech was audible but very metallic.

3. N8 alone, moved to 2M by hand with LE Set PHY before playing: no
   disconnection, but only 30-34 packets/s were sent and completed
   (every third packet expired in PipeWire), and the N8 returned 45-51
   credits per second, about 1.5 credits per packet sent. On the AX210
   credits always equal packets. Audio: a little noise, then silence.

Also, with the UB500 the second LE connection did not come up while
the first was active: the N8 stayed in LE Create Connection
indefinitely while the N7 was connected, and connected as soon as I
blocked the N7.

So the link layer looks healthy and the host no longer fragments, but
what reaches the devices seems damaged, and the N8 counts more L2CAP
PDUs than were sent. This would fit the firmware still using 27-byte
LE buffers for host data. I cannot see the air side, so that is only a
guess. With more than one packet in flight, consecutive packets would
then overwrite each other, which could explain why two devices were
worse than one. Your single-N8 runs sounded clear, so firmware version
or the number of packets in flight might make the difference. Your
earlier 40-second stall may be the same thing.

Differences from your setup that could matter: my host sets a channel
classification (14 data channels) and a CE length of 3.75 ms, and my
BlueZ does not request 2M. I can repeat the tests without these, or
with a debug build if you have one, and I can share the captures.

Thanks,

Andrea
