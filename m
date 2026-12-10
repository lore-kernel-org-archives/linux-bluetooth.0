Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926658;
	b=JEWZjbrNeFzwbGHUbu8q5WhXAvuUILa7KjjZlwCm23KEb/uEyO8ZOAh56JnhcvFd6Vq0
	 S/nihSYpcIIERPo3edUhmc0gzh7ZL48E7OwKm9xHUFCwkOZv6FqXcfzzauVrDHVHRh1/M
	 yD4yZKWTywnRyRh33sO407Po997xgG6L6xULnL5EpeAobk4QrrGtUhM/kmzuIlm9pe3++
	 M7KDJHucWu8g9yNG8CHShxgrLd6erToznGEUIleX8nzCKmfs56Ck+cwa9ZavsgrIrftof
	 JnICbxFPGKKZgteEbn+NylFj569BwhS224zG/2GOFgU8arZ1rOp8wst9k7R5OZ8qREQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926658;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=LcplqEASLAECnR+6LvTXrV3meEjhagRsDwflXcQ2Kfs=;
	b=ENHLLL407Xpj0ak0zpS3iQuPygswBWGEIJuH6M5ss/Uz+EM8Kc3cy7UnkIDz7VO7MFKV
	 C2n6rxL2kkBGztNAMuyjl9XSCNxPZfuO8Maa7E18S0qukaxMMozSTHAAG799VMQp5wprG
	 wytkNftfEH882gk0nUm+KYtGQcywsh7gFAA/oC9MNBpErZOdfF0ozqzqLLtN13Pxy9FcW
	 AQjM+HmaF+IkN5PIOXYEn7/bobgtOcizrABppvJfcYp+905fHeXCSQbDb0WtdxFEIKd6d
	 +ucnwIOa7/c1/OKFXdj4nJXgwTlUDsbafWzVDmDmV5mO5Rzfz04FWN3keKIiNLWqyZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=mCnfvo6X;
	arc=none smtp.remote-ip=185.70.43.103
Received: from mail-43103.protonmail.ch (mail-43103.protonmail.ch [185.70.43.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E4C6606A33F
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 18:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E4C6606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=mCnfvo6X
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796926646; x=1797185846;
	bh=LcplqEASLAECnR+6LvTXrV3meEjhagRsDwflXcQ2Kfs=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=mCnfvo6X9llIArk58BO9DreEpv6wxoaokCtbUfOB/YrwwMNY4BjQDMJbMuEjG8dVO
	 sxLvA6Adbv25FCD2TkdUxnXPw/XrdNcvcd2iAEKOju2KGfMhl0fYIcnlwLAlQjtXQJ
	 p4YKXNDvkspq55F/Rd5aJPlcC8yvR05FR9pOgbNhRkd7TF8cFEV4irFi1edJfj1hkB
	 gs/cToTshkluK8wCs59oaQ9sem39546Nsc2kLFsLcTsMqkAANnacbm9cAzF1mgQopZ
	 h4uvxfTGXpe4I5O1+bi09S44iXe2wuJjtyAqzEy9lOd+/Gcf7XB765O8IfY+6l8K3X
	 zqN+ZKJyQIOPQ==
Date: Thu, 10 Dec 2026 18:17:19 +0000
To: Andrea Mastellone <artu72@gmail.com>
From: cochcoder <cochcoder@proton.me>
Cc: linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, luiz.dentz@gmail.com, marcel@holtmann.org
Subject: Re: [PATCH v5 1/1] Bluetooth: btusb: support larger LE packets on TP-Link UB500
Message-ID: <XiL3WQgWHzF_iiLs_Hvc7z3tWgnABTsvWifshMmQpLNNZrXD0tH7BCizKQgIR2sgjygJ-Rfi1DOIUA0ph2wGVqiXNI533EBB9iTfHv-sgL0=@proton.me>
In-Reply-To: <282a1c09a1cf5f426d5bda333b39b3a1c3fc207b.camel@gmail.com>
References: <20261013032742.497402-1-cochcoder@proton.me> <20261029023235.1280321-1-cochcoder@proton.me> <20261029023235.1280321-2-cochcoder@proton.me> <7136cfd8f427b90d6d931a836e93dad5ea6164a0.1793296023.git.cochcoder@proton.me> <5a7311d6f4cc94931fd753e5fe0d54a2a65f631a.1793315289.git.cochcoder@proton.me> <282a1c09a1cf5f426d5bda333b39b3a1c3fc207b.camel@gmail.com>
Feedback-ID: 97716137:user:proton
X-Pm-Message-ID: e1ce1ba11f51b47eb26d944a75c8d6be31908618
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

Hi Andrea,
Thanks for testing this, I only recently gotten my second N8 so I'll defini=
tely look into this on my side as well and fix it when I get time.
Thanks,
Kyle

-------- Original Message --------
On Thursday, 12/10/26 at 11:30 Andrea Mastellone <artu72@gmail.com> wrote:
On Thu, 2026-10-29 at 23:08 +0000, Kyle Pepper wrote:
> The TP-Link UB500 (2357:0604) reports a 27-byte LE ACL packet length
> and
> eight LE packets, although its reported maximum LE TX data length is
> 251 bytes. The small HCI packet length fragments ASHA audio packets.
> Direct controller testing received 251-byte LE HCI packets intact.
>
> Set the host LE ACL MTU to the reported maximum after initialization
> for
> the observed 27/eight/eight-available/251 reports. Skip other reports
> without failing controller initialization.
>
> Keep the controller-reported packet count and available credits
> unchanged
> so transfers can use all eight credits. Leave BR/EDR accounting
> unchanged.
>
> Assisted-by: LLM
> Signed-off-by: Kyle Pepper <cochcoder@proton.me>
> ---
> v5:
> - Keep the reported eight LE packet credits instead of reducing them
> to
> =C2=A0 one, addressing Luiz's throughput concern.
> - Keep automatic MTU selection and nonfatal handling of mismatched
> reports.
>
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
>
> An earlier 251/eight trial sounded clear but stalled after about 40
> seconds
> of audio transmission and ended with HCI Connection Timeout (0x08),
> with seven
> completions pending. Restoration succeeded. Its cause remains
> unexplained;
> the successful comparison does not erase that failure.
>
> These are normal single-CI playback results. They do not establish
> eight
> physical 251-byte slots, mixed BR/EDR+LE capacity, bilateral
> recovery,
> exceptional congestion behavior, other firmware or long-duration
> reliability.
>
> =C2=A0drivers/bluetooth/btusb_main.c | 16 ++++++++++++++++
> =C2=A01 file changed, 16 insertions(+)
>
>
> base-commit: 1081a6ef8f1e0661fd52eb3f878691b0b96cdff9
>
> diff --git a/drivers/bluetooth/btusb_main.c
> b/drivers/bluetooth/btusb_main.c
> index 92a78a7e6..9cc3dd240 100644
> --- a/drivers/bluetooth/btusb_main.c
> +++ b/drivers/bluetooth/btusb_main.c
> @@ -2972,6 +2972,19 @@ static int btusb_setup_realtek(struct hci_dev
> *hdev)
> =C2=A0=09return ret;
> =C2=A0}
>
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

