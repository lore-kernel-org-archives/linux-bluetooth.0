Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797072811;
	b=Ug1rUJcwHjHOe7HXGjlDSWV9/3QDi0ugpUsQ7inKwMlNzu7Z2KBP0xmBtp/QuCRHjVsC
	 K1FvYITYqyy3XSVT4qoRpnmCti9polSxA/Qh6RrGD7cQaGbu2j5SnwjJOHeD2BoiRD0gJ
	 3WSWceSL9roSn8Xy4nCZWL0lQKaLtLwbRl6WB2CuSXN3nXqNo9wbkkwMxTXTY9dK5U84p
	 JLUnqNtaPGXAm2vGNNzeFVdRQ/o5QmHvPYUigN0h9PvEhrL19lZc5+RPLaw/UqFyKHGZe
	 mU9r046nR4wMpIHyDum2YLSP6wnrfmdwtqbYC9pNiWwQHRnZrI+Wl6PgHsHVRwr1AOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=DUlGizh7pnmUClTsfxOzaQ9h/wpSWPff3ggACoYjoag=;
	b=anXq2q4OF+x3cPEzcC+OHMG0CUNGMv15ThCX+93itm7uHqx7MJOmlc+wCK6Hk2xXkBs5
	 J+nq+pAwTjdBDFKtddlt7EfoUFrdd1qPp9rY9HORtS4HmqnAN+494oOIdFFTxbHaoqQLk
	 X6rScjN31IDGrwoMUyd/IFuiKmBa577d549oPpeepChsEjH9ySrxuD9PApNVyA2ZgovTu
	 A3BAcK5E8v0q9Q2XRp6gWv8zqu3IHxCAn6AVOupi+ZJZrux8In5/U75GUHUSLbZOajVPF
	 Jz41XLCKld5IaCL1GO39q5X4uqjKuW1UnMdll3eAz/xa6gT8nJ2x4P6WX/bvEo6XnkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TbiVFcbe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7311D606A31A
	for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 10:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7311D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TbiVFcbe
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so3413370c88.1
        for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 02:53:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797072809; cv=none;
        d=google.com; s=arc-20260327;
        b=TXcOEKWdFdSijnGj8lLj7g0PoaWvQfkdhuFFTq/JwWBazwG9byD1SCKlzFgbGDoBxE
         AtyUUat72ewJ0XaLCBvzSAbrBWBOL2LEmcnckiZGzgQHf+rz9kL0J3w8lNQyS8cYaSqp
         GPuswkX4Vk7URM2xHi+ruq9bVJDC0U0WKhJn+uBdRiOVNdHFLTFINpkjzI6UzTdRRKNq
         G8FYEt2eCc/2ekAHSTfT5iZE/nDNh6ML/wxvAl37j1UYyG/jkUQX+8J6PNWNyojrv05I
         dZUW7EerrwzB/aVTZOWC0W8MNaVkwUDvsXEPYaGIWs18hVnSkTga6je034uMSUjOvk3j
         wTZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=DUlGizh7pnmUClTsfxOzaQ9h/wpSWPff3ggACoYjoag=;
        fh=9hm2870T4MNwEDo3GdbcnUa3JIhIlerNFrCv2u/ERCs=;
        b=GH1yhkGtn7/gQWLZC5p/ctVAElJahwQFdnsaMPgbyOVkLGQoYDNwwfwfmhH4+fPpLd
         25DD0P6yPVI/L04728cZJvGHsctl1ax2lX7oawwFKpSFJ+MVeoQ+sBTnHiP71pWlo8e+
         moGBcTQtjW9capattOUwwZcYsK5j5j+uIqM/8kZ6dh2Ai1KPoobxgpBR4uk+EHF4rOXN
         ouDMFYX6g7ZOP2ZnJsHoFHOSvziZkdlFd6SZTb9zhettldteQC2V3cYQ2M7uHEx/UaE3
         tCUf0rWgRWKJRsrruka2sCe8vD6Dfpq7xqoChVQpcBYu3wtghMwDoIUK3Ph05x443k9b
         Yx5w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797072809; x=1797677609; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DUlGizh7pnmUClTsfxOzaQ9h/wpSWPff3ggACoYjoag=;
        b=TbiVFcbeWz3pAQ2P6YcQCDnPa97dGNb3Pk62q2IyBVX2qVDhtMruPZB0T/v4GG/36f
         MyFQ6MxWKl/as/aD6KLg3ksPtgE5d/GDWpAJmbpkGaNSr5mkQjD7voPN3Q9G/LC4JtEu
         iQKK16WEpWGehH08H2H+o2qgdd18AE7M4PxUUdEzbZDStlgaJzvaFUCnSo88ngUV2aCy
         0rmdGe9NMe7f3lu6v5ZjbzZvoUY7myjw6X7cZKq7fe/l1jr71BFfkCtg/vBLF9z1s/w1
         nYJK/DqxM/NfYBEbo5ZeCTyooiRCAJi4s6zq/zEq0c/bHu1jr/qxdg86lXmU+H2rTaoI
         tGiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797072809; x=1797677609;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DUlGizh7pnmUClTsfxOzaQ9h/wpSWPff3ggACoYjoag=;
        b=zCSPypm2SSxLIn7EyAj/lLKSFtRYl2xH8Q14Mxk9T1FeQS566bvn2kqoE+oW7Q3GBZ
         M5zbhJDYVcxr5sjE5fJf85bEJ9Ppw+u05H6zbPsuqJpmsPGjmUhALt/RxAyNA5w4MGJi
         kS0PiibWeBWY4D6GDzL4mRG5sAbypNAvuuXlwnNOY3+LHyAkol9MhPoPHol8dsRofR9Y
         2qF4iSELczIcEjdxMTVb21O3abMOKjScKxdQhnZspz75ITp5/e+XRdFfjPxT9lFtVlYe
         IG+qONoh4BgnnMOKDw4TEkf4U7YXT85YA4f50VyGRGWiMNGUr80K3kVlDxjpBBLxVdp1
         iLAw==
X-Forwarded-Encrypted: i=1; AL+hErHP3E23G7ujZPJFkABHkP5Ms+4y4EP3GmA2OK+6xWbomIOY2Ky7PHKM0DC5Kl7k88DQ/NcBXjlnkfQxnIIipOM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Zf6p2DStG860ThM4cpO8zvNqrYVuwpow1ru3BD8tZ7FNSGEv6
	ab+gF0e7OftVVVMhAYOxeSLXa0iopET/T2RsAO1X4DtycRzvmSq19Dca8fGUsKkZSuoYb5HE30o
	XbAi//dQQ7nJCt3I5HSFVD9I88kg6gn8=
X-Gm-Gg: AZFdTZeB+MH7Xyp9uK+HU+lCjeek8WWiM6Zos8FrzKhLMe2DicKkAbIFL1g4Uwig1h7
	xep9B4ed46gfkcVO2VG67qsJdSkzMPTiqb66tiH//hqJDYJtKtasqJwLv3IvXXs4esy3i0vdPVi
	edNfuTigHkCPS7gjwTzmp7TeNDq92QO4VM5gcDhKrWqodgTtKEK29Pb73zgVXOyyKhPW1NXxgaT
	pFF2pjtOftsox9RgwTaWC9+zPq4ios/wy61PaX6vUAXbtKCxpFJ6+fhRcPrrhcgjPC6D4dZF698
	7L26XapY5szp5N8sZ6XOsTaqL7TtBEyYUmSS/Z1EUc98Gh6a0X36H9kfO1hRcWYIAhYkqK73iKF
	tXoqY1EsKEtkUjTj8/y+lee2kXaJ6D2bH6/CVmG/PBtdNhqpD2eDjcUN9XP5obewLHKQIg1cwHw
	nXXP4iV/mU4Wwqjg2N6AXiinl+/8ija4Zvt+5iBwpRUprhkGnyWR9a1gP1L0G8+amXFs0ENaPBO
	LNPDcprrROJM98CEh4PZkY+hxHgekvvK+1aYKtRUeJ9WNqxL0HTkNzJfXLY8uzo/CfyX7TK
X-Received: by 2002:a05:701b:4c:10b0:141:5281:8a41 with SMTP id
 a92af1059eb24-1b6251901ccmr353175c88.9.1797072809380; Sat, 12 Dec 2026
 02:53:29 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261013032742.497402-1-cochcoder@proton.me> <20261029023235.1280321-1-cochcoder@proton.me>
 <20261029023235.1280321-2-cochcoder@proton.me> <7136cfd8f427b90d6d931a836e93dad5ea6164a0.1793296023.git.cochcoder@proton.me>
 <5a7311d6f4cc94931fd753e5fe0d54a2a65f631a.1793315289.git.cochcoder@proton.me>
 <282a1c09a1cf5f426d5bda333b39b3a1c3fc207b.camel@gmail.com>
 <XiL3WQgWHzF_iiLs_Hvc7z3tWgnABTsvWifshMmQpLNNZrXD0tH7BCizKQgIR2sgjygJ-Rfi1DOIUA0ph2wGVqiXNI533EBB9iTfHv-sgL0=@proton.me>
 <7036417aa17db628d7c1d4b877e10ba6b0bb5dee.camel@gmail.com>
In-Reply-To: <7036417aa17db628d7c1d4b877e10ba6b0bb5dee.camel@gmail.com>
From: "Colin 't Hart" <colinthart@gmail.com>
Date: Sat, 12 Dec 2026 11:53:17 +0100
X-Gm-Features: Aa3M54rSRkMHwg3Bd9FgMsyTniNiQzyvYxgkjkI58Q8dOE0UskAZxTH8qyFRcNM
Message-ID: <CAMon-aTHmS5fAF+JeCTftj0nyfrbNQJUQv7UqpfyXnhbXCVxiQ@mail.gmail.com>
Subject: Re: [PATCH v5 1/1] Bluetooth: btusb: support larger LE packets on
 TP-Link UB500
To: Andrea Mastellone <artu72@gmail.com>
Cc: cochcoder <cochcoder@proton.me>, linux-bluetooth@vger.kernel.org, 
	linux-kernel@vger.kernel.org, luiz.dentz@gmail.com, marcel@holtmann.org
Content-Type: text/plain; charset="UTF-8"

Hi Andreas, Kyle,

Thanks for looking into this. My AI-assisted diagnosis and report was
a bit unclear; the "good" line should read: Good: older fw 0x09a98a6b
(from the AUR rtl8761b-firmware package), zero disconnects

/Colin

On Sat, 12 Dec 2026 at 11:33, Andrea Mastellone <artu72@gmail.com> wrote:
>
>
> Hi Kyle,
>
> One more data point for when you get to this. Colin 't Hart reported
> yesterday that rtl8761bu_fw.bin 0xdfc6d922 (linux-firmware 20261124)
> makes a BLE mouse on the UB500 disconnect every 1-4 minutes with LL
> Response Timeout (0x22), while the older 0x09a98a6b is stable:
>
> https://lore.kernel.org/linux-bluetooth/CAMon-aSJKq--_0YtT3+ahOfcoLXzeqgZrdPL4VKq6Gk0a8qHoQ@mail.gmail.com/
>
> My UB500 test of v5 also ran on 0xdfc6d922. So the firmware version
> is worth recording in your N8 tests: part of what I saw (noise on
> one side, about 1.5 credits per packet) may come from the firmware
> and not only from the 27-byte buffers. I have not tried 0x09a98a6b.
>
> Colin, I added you for context: this thread is about sending LE ACL
> packets longer than the 27 bytes the UB500 reports, for hearing aid
> audio (ASHA).
>
> Thanks,
>
> Andrea
>
> On Thu, 2026-12-10 at 18:17 +0000, cochcoder wrote:
> > Hi Andrea,
> > Thanks for testing this, I only recently gotten my second N8 so I'll
> > definitely look into this on my side as well and fix it when I get
> > time.
> > Thanks,
> > Kyle
> >
> > -------- Original Message --------
> > On Thursday, 12/10/26 at 11:30 Andrea Mastellone <artu72@gmail.com>
> > wrote:
> > On Thu, 2026-10-29 at 23:08 +0000, Kyle Pepper wrote:
> > > The TP-Link UB500 (2357:0604) reports a 27-byte LE ACL packet
> > > length
> > > and
> > > eight LE packets, although its reported maximum LE TX data length
> > > is
> > > 251 bytes. The small HCI packet length fragments ASHA audio
> > > packets.
> > > Direct controller testing received 251-byte LE HCI packets intact.
> > >
> > > Set the host LE ACL MTU to the reported maximum after
> > > initialization
> > > for
> > > the observed 27/eight/eight-available/251 reports. Skip other
> > > reports
> > > without failing controller initialization.
> > >
> > > Keep the controller-reported packet count and available credits
> > > unchanged
> > > so transfers can use all eight credits. Leave BR/EDR accounting
> > > unchanged.
> > >
> > > Assisted-by: LLM
> > > Signed-off-by: Kyle Pepper <cochcoder@proton.me>
> > > ---
> > > v5:
> > > - Keep the reported eight LE packet credits instead of reducing
> > > them
> > > to
> > >   one, addressing Luiz's throughput concern.
> > > - Keep automatic MTU selection and nonfatal handling of mismatched
> > > reports.
> > >
> > > Matched 60-second single-N8 playback tests on the UB500 passed at
> > > host MTU
> > > 167/eight and 251/eight, with CLEAR listening and verified stock
> > > restoration
> > > between tests. The control had 3,236 complete audio SDUs and
> > > 3,262/3,262 HCI
> > > completions; the 251-byte setting had 3,234 SDUs and 3,260/3,260
> > > completions.
> > > Both used whole 167-byte HCI audio packets, reached three
> > > outstanding
> > > packets,
> > > returned all credits and had no socket EAGAIN or disconnection.
> > > PipeWire's
> > > actual SO_SNDBUF stayed 4608. Tests used the exact callback ported
> > > to
> > > the
> > > Arch-based ASHA 7.2.9 kernel; fresh upstream object builds run
> > > before
> > > sending.
> > >
> > > An earlier 251/eight trial sounded clear but stalled after about 40
> > > seconds
> > > of audio transmission and ended with HCI Connection Timeout (0x08),
> > > with seven
> > > completions pending. Restoration succeeded. Its cause remains
> > > unexplained;
> > > the successful comparison does not erase that failure.
> > >
> > > These are normal single-CI playback results. They do not establish
> > > eight
> > > physical 251-byte slots, mixed BR/EDR+LE capacity, bilateral
> > > recovery,
> > > exceptional congestion behavior, other firmware or long-duration
> > > reliability.
> > >
> > >  drivers/bluetooth/btusb_main.c | 16 ++++++++++++++++
> > >  1 file changed, 16 insertions(+)
> > >
> > >
> > > base-commit: 1081a6ef8f1e0661fd52eb3f878691b0b96cdff9
> > >
> > > diff --git a/drivers/bluetooth/btusb_main.c
> > > b/drivers/bluetooth/btusb_main.c
> > > index 92a78a7e6..9cc3dd240 100644
> > > --- a/drivers/bluetooth/btusb_main.c
> > > +++ b/drivers/bluetooth/btusb_main.c
> > > @@ -2972,6 +2972,19 @@ static int btusb_setup_realtek(struct
> > > hci_dev
> > > *hdev)
> > >     return ret;
> > >  }
> > >
> > > +static int btusb_ub500_post_init(struct hci_dev *hdev)
> > > +{
> > > +   if (hdev->le_mtu != 27 ||
> > > +       hdev->le_pkts != 8 || hdev->le_cnt != 8 ||
> > > +       hdev->le_max_tx_len != 251)
> > > +           return 0;
> > > +
> > > +   bt_dev_info(hdev, "LE ACL MTU 27 -> %u; LE packets 8
> > > unchanged",
> > > +               hdev->le_max_tx_len);
> > > +   hdev->le_mtu = hdev->le_max_tx_len;
> > > +   return 0;
> > > +}
> > > +
> > >  static int btusb_recv_event_realtek(struct hci_dev *hdev, struct
> > > sk_buff *skb)
> > >  {
> > >     if (skb->len >= HCI_EVENT_HDR_SIZE + 1 &&
> > > @@ -4715,6 +4728,9 @@ static int btusb_probe(struct usb_interface
> > > *intf,
> > >         (id->driver_info & BTUSB_REALTEK)) {
> > >             btrtl_set_driver_name(hdev, btusb_driver.name);
> > >             hdev->setup = btusb_setup_realtek;
> > > +           if (le16_to_cpu(data->udev->descriptor.idVendor)
> > > ==
> > > 0x2357 &&
> > > +               le16_to_cpu(data->udev->descriptor.idProduct)
> > > ==
> > > 0x0604)
> > > +                   hdev->post_init = btusb_ub500_post_init;
> > >             hdev->shutdown = btrtl_shutdown_realtek;
> > >             hdev->reset = btusb_rtl_reset;
> > >             hdev->hw_error = btusb_rtl_hw_error;
> >
> > Hi Kyle,
> >
> > I tested v5 on a UB500 with a binaural pair (Cochlear Nucleus 7 left,
> > Nucleus 8 right). On the host side the patch does what it says, but
> > with this unit the audio did not come through clean, so I cannot give
> > a Tested-by. Details below in case they help.
> >
> > Setup: Fedora 45, Linux 7.3.8 with btusb rebuilt with v5 (and my
> > bluetooth.ko with the ident-0 fix and a CE length of 3.75 ms), BlueZ
> > 5.88, PipeWire 1.6.12 with the ASHA code of master and !3234. The
> > UB500 was on a USB extension cable about 30 cm from my head, RSSI
> > -50..-56 dBm. The internal AX210 was powered off. The same devices on
> > the AX210 run at 50 packets/s per side with clean audio.
> >
> > Controller: RTL8761BU, fw 0xdfc6d922. LE Read Buffer Size returned
> > 27 x 8 and LE Read Maximum Data Length 251/251, so the patch applied:
> > "hci1: LE ACL MTU 27 -> 251; LE packets 8 unchanged".
> >
> > Results (btmon, bpftrace on the L2CAP credits, listening):
> >
> > 1. N7 + N8: every audio packet went out as one 167-byte ACL packet,
> >    so no fragmentation any more. The N8 dropped with 0x08 one second
> >    after the stream started. It was still on LE 1M, the same case as
> >    the first-stream failure I described in PipeWire !3234, so not
> >    related to this patch. The N7 ran at 50 packets/s with 50
> >    completions and 50 credits returned per second, but I heard only
> >    noise on that side.
> >
> > 2. N7 alone (1M, it has no 2M): 50/50/50 for the whole test, no
> >    expired packets, no EAGAIN. Speech was audible but very metallic.
> >
> > 3. N8 alone, moved to 2M by hand with LE Set PHY before playing: no
> >    disconnection, but only 30-34 packets/s were sent and completed
> >    (every third packet expired in PipeWire), and the N8 returned 45-
> > 51
> >    credits per second, about 1.5 credits per packet sent. On the
> > AX210
> >    credits always equal packets. Audio: a little noise, then silence.
> >
> > Also, with the UB500 the second LE connection did not come up while
> > the first was active: the N8 stayed in LE Create Connection
> > indefinitely while the N7 was connected, and connected as soon as I
> > blocked the N7.
> >
> > So the link layer looks healthy and the host no longer fragments, but
> > what reaches the devices seems damaged, and the N8 counts more L2CAP
> > PDUs than were sent. This would fit the firmware still using 27-byte
> > LE buffers for host data. I cannot see the air side, so that is only
> > a
> > guess. With more than one packet in flight, consecutive packets would
> > then overwrite each other, which could explain why two devices were
> > worse than one. Your single-N8 runs sounded clear, so firmware
> > version
> > or the number of packets in flight might make the difference. Your
> > earlier 40-second stall may be the same thing.
> >
> > Differences from your setup that could matter: my host sets a channel
> > classification (14 data channels) and a CE length of 3.75 ms, and my
> > BlueZ does not request 2M. I can repeat the tests without these, or
> > with a debug build if you have one, and I can share the captures.
> >
> > Thanks,
> >
> > Andrea
