Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.108
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796213626;
	b=FdbyTPGu2YyAz3qsfip9JKBJ1gzz4sDedZ618fK+vh7iP5VZO9+ZfnSHLl1tFoPBdxD8
	 yH4cnrHf6IAA097H4Y9bVgyTJkkpOfg/rtCpVz+0i/12rAnY6Pc3vGYvN4QXqYvq+GomZ
	 zHxwjakz/rH34K4LXOVKErVG6owRX9B+93b6HPTX8p2YC5BtVFeGQbyw7LwXrFGypQ/CI
	 a08ktD1uDKK+Jr3qJwWQj8WJD9GL0GfsRTQOrLWBFq/Yy/f9bXgBRE812jE6qD27lGTs/
	 yFfU0u4Ra59+bkWTUtwjvUk20Oo0tSR9JGQByS4Ej8SrsadHF8YH8Q5KEGqumOo0Bzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213626;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=2k2inkxxFRPS8iLnCd40qrwV3LOhg91OEDoQh91lwtw=;
	b=CKxuABiOK4tzovsUdu5k7yTBt/bv0DjcivmcbKLcULw1dJhd5ZvTWWygeNNpvWijOmlW
	 Ol9kqn4l1Kgh91CtHM0DGFyJ8E1m9RR2QF5ZNYuAFsgaUjDnOBv2iFIqtxVjIWXq5IP7U
	 6ZLsonl2rBpJDAsHHZvjgNRJswqesFEuXbY3GUCreY9or2iDoVAKNu/q6DxLEqTFXRYwa
	 mxfdbD6aQc7klP77oW841PdEzMqiyWVpnvHpKR988SVX2z5NUj906F5080PyOnib1hdk4
	 t82fiAFFGC4ozpi3rXs+KzBr1JEzQWMPbxdrON40dEY2Ohzu9uRdKYCco3UAnY3tJTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=f6TCd2eE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.108
Received: from sender5-pp-e108.zoho.com (sender5-pp-e108.zoho.com [165.173.182.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61D2A606A31A;
	Wed,  2 Dec 2026 12:13:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61D2A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=f6TCd2eE
ARC-Seal: i=1; a=rsa-sha256; t=1796213607; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=TdSTCOubg1aHcRxB47tkh8ZMjyUbZwnbidPq/W6cJdIM+Xmk+W7gXx31q7/siGybkLXpaQfrIZB3PPnQKImwVJbvoIkJ+UHh0HtHYafmGLSQV5NBsVwySwan++wZKXgLsIf5z7e5A4G81TTF7kJ+NZBHPZ95u5GvjPu2ljTYHI4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796213607; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=2k2inkxxFRPS8iLnCd40qrwV3LOhg91OEDoQh91lwtw=; 
	b=YnOE3nzGjnEGcpyBYaDEQBoKnaHslEj6plMIO51JobJoQMrH1rDDX6Eon8RfqJBx0X7XSmq/uT/OPeBCbOMX+lIK/Qq5HMLh7D87ptxd4hPyblPm/MHsZP92F3e0lj8ao5CTWn3RWfLLj9tnNvIuQAYWUW0V4saPy28Y7BaP7M8=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=f6TCd2eEaIPqzNDIGvvGfNzBT6as9viFFEUWcvOIGrk9hGjkXCCgg6jco76sj8QBPeuMlz1HaobL7aMpQLoHqCvU5EAkQA2dgjlVj/YzRHSDBPJjbv0mK5vm1IyO6dymDZC9Uadga8my6bSTXnPfEgpmhaR6J5YgA9MIHIqm3mh7yrg+PatfRT0AZDSSwsgsGYKAm114mBV5jtfv9Ep5ZvSMUmF31dGS2Qn8AvgJ13zkyM2mxtHPOWLPbbXsG6S/1KTPAAUHpZ0oBXB/eYvgHD9S+r1SW+IHoKSYSZ+gDDOIXAi0mAb/0+HjCqer9eTQwjJ8QX+0Me7ORiar8wUlSA==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=2k2inkxxFRPS8iLnCd40qrwV3LOhg91OEDoQh91lwtw=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796213605392950.9505658492594;
	Wed, 2 Dec 2026 04:13:25 -0800 (PST)
Message-ID: <7a6452df304dda35d2f3224f59c9b6c8f15e4303.camel@rong.moe>
Subject: Re: [PATCH v2] Bluetooth: Properly disable remote wakeup for
 MT7922/MT7925 on Ryzen platform
From: Rong Zhang <i@rong.moe>
To: Chris Lu =?Big5?Q?=28=B3=B0=B8X=AAl=29?= <Chris.Lu@mediatek.com>, 
 Rafael Passos <rafael@rcpassos.me>, Luiz Augusto von Dentz
 <luiz.dentz@gmail.com>
Cc: "luiz.von.dentz@intel.com" <luiz.von.dentz@intel.com>, Will-CY Lee
 =?Big5?Q?=28=A7=F5=ACF=BFo=29?=	 <Will-CY.Lee@mediatek.com>,
 "marcel@holtmann.org" <marcel@holtmann.org>,  AngeloGioacchino Del Regno
 <angelogioacchino.delregno@collabora.com>, SS Wu
 =?Big5?Q?=28=A7=C5=BE=CB=AAY=29?= <ss.wu@mediatek.com>, 
 "linux-kernel@vger.kernel.org"	 <linux-kernel@vger.kernel.org>,
 "linux-arm-kernel@lists.infradead.org"	
 <linux-arm-kernel@lists.infradead.org>, "linux-bluetooth@vger.kernel.org"	
 <linux-bluetooth@vger.kernel.org>, "matthias.bgg@gmail.com"	
 <matthias.bgg@gmail.com>, "linux-mediatek@lists.infradead.org"	
 <linux-mediatek@lists.infradead.org>
In-Reply-To: <9f0eae65e94ab8296bef2e663854f6bc7f150d70.camel@mediatek.com>
References: <20260701-btmtk-ryzen-remote-wakeup-v2-1-767ac7907472@rong.moe>
			 <b1ad06c9585707688445c11d47067580fc17c8b8.camel@rong.moe>
		 <9f0eae65e94ab8296bef2e663854f6bc7f150d70.camel@mediatek.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 20:07:21 +0800
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Evolution 3.62.1-4 
X-ZohoMailClient: External

Hi Chris, Rafael, Luiz,

On Fri, 2026-07-24 at 09:54 +0000, Chris Lu (=E9=99=B8=E7=A8=9A=E6=B3=93) w=
rote:
> Hi Rong,
>=20
> Sorry for not getting back you sooner,
> MediaTek BT team is currently looking for an AMD platform that can
> reproduce this issue, but we haven't found a environment which has
> similar problem.

I did some more experiments about the issue. Now I really believe the
issue has nothing to do with AMD's root hubs.

I bought a M.2 Key M to Key E adapter to connect the exact same NIC via a
Thunderbolt to NVMe adapter (JHL7440 based), so that I don't need to
power cycle the whole platform to make it recover.

The Key M to Key E adapter provides a dedicated USB cable for Bluetooth.
In this case I am able to physically replug the Bluetooth interface.

Bluetooth on the SoC's USB root hub
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

The issue can be reliably reproduced in this setup, no matter whether the
WLAN interface (i.e., PCIe) is enabled.

+--------+  Thunderbolt  +-----------+  PCIe  +-----------+  PCIe, 3V3  +--=
-------+
| Laptop | =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D | M.2 Key M | =3D=3D=3D=
=3D=3D=3D | M.2 Key E | =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D | MT7925e |
+--------+       5V      +-----------+  3V3   +-----------+   USB 2.0   +--=
-------+
    ||                                             ||
    ++=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D++
                          USB 2.0

Once the Bluetooth interface is dead, physically replugging the USB cable
or connecting it to an external hub makes no difference, i.e., leads to
enumeration failure again. The USB port/hub itself works totally fine
when plugging other devices.

The only way to make it recover is to power cycle the MT7925e. This can
be done by replugging the Thunderbolt to NVMe adapter.


Bluetooth on the PCH's USB root hub
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

I have an AMD Promontory 21 chipset (i.e., the PCH of B650/X670/X870
motherboards) add-in card [1], and I successfully reproduced the same
issue on its USB root hub, with completely the same symptoms.

[1]: https://oshwhub.com/wesd/b650

                                                                           =
          +-----------------+
                                                                           =
     ++=3D=3D | AHCI controller |
                                                                           =
     ||   +-----------------+
                                                                           =
     ||
+------------+                  12V                                        =
     ||   +-----------------+
| AC adapter | =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D++                         =
  ++=3D=3D | xHCI controller | =3D=3D++
+------------+                                     ||             internal =
PCIe ||   +-----------------+   ||
                                                   ||                      =
     ||                         ||
+--------+  Thunderbolt  +-----------+  PCIe  +-----------+    PCIe    +---=
----------------------------+   ||
| Laptop | =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D | M.2 Key M | =3D=3D=3D=
=3D=3D=3D | PCIe slot | =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D | AMD Promontory 21 =
add-in card |   ||
+--------+      5V       +-----------+  3V3   +-----------+  3V3, 12V  +---=
----------------------------+   ||
                                                                           =
    PCIe || 3V3                 ||
                                                                           =
         ||                     ||
                                                                        ++=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D++=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D++         ||=
 USB 2.0
                                                                        || =
                     ||         ||
                                                                   +-------=
----+           +-----------+   ||
                                                                   | M.2 Ke=
y M |           | M.2 Key M |   ||
                                                                   +-------=
----+           +-----------+   ||
                                                                           =
                PCIe || 3V3     ||
                                                                           =
                     ||         ||
                                                                           =
                +-----------+   ||
                                                                           =
                | M.2 Key E | =3D=3D++
                                                                           =
                +-----------+
                                                                           =
                PCIe || USB 2.0
                                                                           =
                 3V3 ||
                                                                           =
                 +---------+
                                                                           =
                 | MT9725e |
                                                                           =
                 +---------+

Bluetooth on an external USB HS hub
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

By inserting an external USB HS hub (or a chain of multiple hubs) to both
setups above, the issue can still be reproducible reliably with
completely the same symptoms.

However, as long as the last hub connects to at least one HS device other
than MT7925e, the issue becomes hardly reproducible. Having other LS/FS
devices makes no difference, i.e., still reliably reproducible.

In short, when the last hub connects to

- only MT7925e:=09=09=09reproducible
- MT7925e + FS/LS device(s):=09reproducible
- MT7925e + HS device(s):=09irreproducible
- MT7925e + HS + FS/LS:=09=09irreproducible

This matches my daily setup in office exactly. My laptop's M.2 Key E
slot's USB shares the same root hub with all external USB ports, except
for the Thunderbolt port.

My setup in office is MT7925e + an FS device:

- USB root hub
  - MT7925e
  - Logitecc Unifying Receiver (FS)

- Thunderbolt port (w/ dedicated USB root hub)
  - Thunderbolt dock
    - ...

My setup at home is MT7925e + HS + FS:

- USB root hub
  - MT7925e
  - Logitecc Unifying Receiver (FS)
  - USB dock (SS + HS)
    - ...

- Thunderbolt port (w/ dedicated USB root hub)
  - nothing

I assume this is one of the reasons why the same device behaves
differently in office and at home.

Inspecting with oscilloscope and logic analyzer
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

Once I triggered the issue, I replugged the device with an oscilloscope
or logic analyzer attached.

The oscilloscope showed that MT7925e successfully finished the HS
negotiation, so the device's USB PHY have nothing to do with the failure.

My oscilloscope and logic analyzer don't have enough bandwidth to capture
HS signals, so I must downgrade the speed to FS to capture USB signals.

xHCI manages HS/FS/LS in hardware, so downgrading to FS in software is
impossible and an FS hub is needed.

It's hard to find USB FS hubs nowadays but some manufacturers are still
producing them, so I managed to buy a new one. It was surprisingly cheap,
i.e., less than $1. With it, I was able to force the device to run in FS
mode, so that I could attach a logic analyzer.

Surprisingly, the device's SIE was also functioning. It ACKed every SETUP
request (GET_DESCRIPTOR), but NAKed every IN request (to read the
descriptor).

I also successfully reproduced the autosuspend issue on this hub, with
only MT7925e plugged to the hub. I haven't tried plugging other device to
the same hub though.

Conclusion
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

The issue is reproducible on AMD's root hub and external SS/HS/FS hubs.
The USB PHY and SIE still functions properly, so it's very likely a
firmware or MCU issue.

It's irreproducible when the same hub connects to other HS devices, so I
recommend MediaTek folks to try to reproduce the issue without any other
device on the same hub, i.e., ensure MT7925e is the only device on the
hub.

Still, it remains unclear whether the issue exists on other USB
controllers. Unfortunately, I don't have any Intel platform or
xHCI/EHCI/OHCI add-in card for the time being, but I believe the USB root
hub should be anyway irrelevant to the issue as long as the issue is
reproducible when chaining a lot of external hubs.

Thanks,
Rong

>=20
> About the patch, LGTM.
> Your change can limit setting wakeup up capable to false to platform
> with X86_FEATURE_ZEN. I also tried this patch locally with Arm-based
> platform and it successfully avoids the issue of incorrectly disable BT
> wakeup.
>=20
> Thanks,
> Chris Lu
>=20
> On Thu, 2026-07-23 at 21:38 +0800, Rong Zhang wrote:
> >=20
> > External email : Please do not click links or open attachments until
> > you have verified the sender or the content.
> >=20
> >=20
> > Hi Luiz, Chris,
> >=20
> > Could you kindly take a look at the patch?
> >=20
> > Thanks,
> > Rong
> >=20
> > On Wed, 2026-07-01 at 23:43 +0800, Rong Zhang wrote:
> > > It is reported that a remote wakeup could cause MT7922/MT7925's
> > > btusb
> > > interface completely unresponsive. Resetting the xHCI root hub
> > > doesn't
> > > help at all, and recovering from such a state needs a power cycle.
> > >=20
> > > All reports seen to be relevant to Ryzen-based laptops. These NICs
> > > are
> > > usually used as OEM components thanks to some sort of reference
> > > designs.
> > > Their popularity on other platforms is unclear. While there is
> > > still a
> > > chance that the quirk may exist on other platforms, be cautious and
> > > only
> > > apply the quirk to direct children of Ryzen platforms's root hubs
> > > for
> > > the time being. In most cases the root hub is on the SoC or PCH,
> > > which
> > > needs the quirk. Unfortunately, this can't distinguish root hubs on
> > > PCIe
> > > add-in cards. Such roughness should be acceptable, as PCIe USB
> > > controller add-in cards are less commonly used nowadays. On the
> > > other
> > > hand, applying the quirk doesn't hurt any functionalities either,
> > > as the
> > > device can still be used as a wakeup source if desired.
> > > Theoretically,
> > > we could retrieve the root hub's PCI vendor ID with some hierarchy
> > > magic, but that's too intrusive...
> > >=20
> > > Meanwhile, though device_set_wakeup_capable(false) is the correct
> > > fix
> > > for other NICs with fake remote wakeup capabilities, doing so for
> > > MT7922/MT7925 effectively prevents it from being used as wakeup
> > > sources as per userspace requests. Hence, return -EBUSY on runtime
> > > suspend to prevent the interface from being autosuspended while
> > > it's
> > > still opened, which has the same effect as
> > > device_set_wakeup_capable(false), since disabling remote wakeup
> > > simply
> > > causes the USB core to gate runtime autosuspend as well due to
> > > needs_remote_wakeup =3D=3D 1. The interface can be safely autosuspend=
ed
> > > as
> > > long as remote wakeup is disabled, i.e., after closing the HCI
> > > device.
> > >=20
> > > Specifically, the interface may still take the advantage of remote
> > > wakeup in order to wake up the system from sleep if userspace has
> > > enabled it as a wakeup source.
> > >=20
> > > Fixes: e31d761628ad ("Bluetooth: btmtk: Disable remote wakeup for
> > > MT7922/MT7925")
> > > Signed-off-by: Rong Zhang <i@rong.moe>
> > > ---
> > > Changes in v2:
> > > - Only apply the quirk to to direct children of Ryzen platforms's
> > > root
> > > =C2=A0 hubs
> > > =C2=A0 - Theoretically, we could retrieve the root hub's PCI vendor I=
D
> > > with
> > > =C2=A0=C2=A0=C2=A0 some hierarchy magic to further limit the range do=
wn to only
> > > root
> > > =C2=A0=C2=A0=C2=A0 hubs on the SoC or PCH, but that's too intrusive -=
- the
> > > hierarchy
> > > =C2=A0=C2=A0=C2=A0 magic really made me nervous once I saw what I hav=
e wrote, so I
> > > gave
> > > =C2=A0=C2=A0=C2=A0 it up
> > > - Link to v1:
> > > https://urldefense.com/v3/__https://patch.msgid.link/20260629-btmtk-r=
yzen-remote-wakeup-v1-1-1d2f1cee6d22@rong.moe__;!!CTRNKA9wMg0ARbw!iS1xt56ho=
l42azIYmHUZP_NI-N6WX6yn7_A1lf72MMvo1ZG_CNJRRSLgAbMx_AWK4kGyC2yBMQ$
> > > ---
> > > =C2=A0drivers/bluetooth/btmtk.c | 10 -------
> > > =C2=A0drivers/bluetooth/btusb.c | 73
> > > ++++++++++++++++++++++++++++++++++++++++++++---
> > > =C2=A02 files changed, 69 insertions(+), 14 deletions(-)
> > >=20
> > > diff --git a/drivers/bluetooth/btmtk.c b/drivers/bluetooth/btmtk.c
> > > index 02a96342e964..4614434dd57b 100644
> > > --- a/drivers/bluetooth/btmtk.c
> > > +++ b/drivers/bluetooth/btmtk.c
> > > @@ -1381,16 +1381,6 @@ int btmtk_usb_setup(struct hci_dev *hdev)
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 break;
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 case 0x7922:
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 case 0x7925:
> > > -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 /*
> > > -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 * A remote wakeup could cause the device completely
> > > unresponsive, and
> > > -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 * recovering from such a state needs a power cycle.
> > > -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 *
> > > -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 * Since the remote wakeup capability is super
> > > broken, just disable it
> > > -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 * to get rid of the troubles. The device can still
> > > be autosuspended
> > > -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 * when the bluetooth interface is closed.
> > > -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 */
> > > -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 device_set_wakeup_capable(&btmtk_data->udev->dev,
> > > false);
> > > -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 fallthrough;
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 case 0x7961:
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 case 0x7902:
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 case 0x6639:
> > > diff --git a/drivers/bluetooth/btusb.c b/drivers/bluetooth/btusb.c
> > > index 08c0a99a62c5..eef6e3b43bf9 100644
> > > --- a/drivers/bluetooth/btusb.c
> > > +++ b/drivers/bluetooth/btusb.c
> > > @@ -6,6 +6,7 @@
> > > =C2=A0 *=C2=A0 Copyright (C) 2005-2008=C2=A0 Marcel Holtmann <marcel@=
holtmann.org>
> > > =C2=A0 */
> > >=20
> > > +#include <linux/cpufeature.h>
> > > =C2=A0#include <linux/dmi.h>
> > > =C2=A0#include <linux/module.h>
> > > =C2=A0#include <linux/usb.h>
> > > @@ -957,6 +958,7 @@ struct qca_dump_info {
> > > =C2=A0#define BTUSB_USE_ALT3_FOR_WBS=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0 15
> > > =C2=A0#define BTUSB_ALT6_CONTINUOUS_TX=C2=A0=C2=A0=C2=A0=C2=A0 16
> > > =C2=A0#define BTUSB_HW_SSR_ACTIVE=C2=A0 17
> > > +#define BTUSB_WAKEUP_BROKEN=C2=A0 18
> > >=20
> > > =C2=A0struct btusb_data {
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct hci_dev=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 *hdev;
> > > @@ -2936,10 +2938,25 @@ static int btusb_send_frame_mtk(struct
> > > hci_dev *hdev, struct sk_buff *skb)
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 }
> > > =C2=A0}
> > >=20
> > > +static inline bool platform_is_ryzen(void)
> > > +{
> > > +#ifdef CONFIG_X86
> > > +=C2=A0=C2=A0=C2=A0=C2=A0 return boot_cpu_has(X86_FEATURE_ZEN);
> > > +#else
> > > +=C2=A0=C2=A0=C2=A0=C2=A0 return false;
> > > +#endif
> > > +}
> > > +
> > > +static inline bool is_direct_child_of_root_hub(struct usb_device
> > > *udev)
> > > +{
> > > +=C2=A0=C2=A0=C2=A0=C2=A0 return udev->parent =3D=3D udev->bus->root_=
hub;
> > > +}
> > > +
> > > =C2=A0static int btusb_mtk_setup(struct hci_dev *hdev)
> > > =C2=A0{
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct btusb_data *data =3D hci_get_dr=
vdata(hdev);
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct btmtk_data *btmtk_data =3D hci_=
get_priv(hdev);
> > > +=C2=A0=C2=A0=C2=A0=C2=A0 int err;
> > >=20
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* MediaTek WMT vendor cmd requiring b=
elow USB resources to
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * complete the handshake.
> > > @@ -2956,7 +2973,40 @@ static int btusb_mtk_setup(struct hci_dev
> > > *hdev)
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 btusb_mtk_claim_iso_intf(data);
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 }
> > >=20
> > > -=C2=A0=C2=A0=C2=A0=C2=A0 return btmtk_usb_setup(hdev);
> > > +=C2=A0=C2=A0=C2=A0=C2=A0 err =3D btmtk_usb_setup(hdev);
> > > +=C2=A0=C2=A0=C2=A0=C2=A0 if (err)
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 return err;
> > > +
> > > +=C2=A0=C2=A0=C2=A0=C2=A0 switch (btmtk_data->dev_id) {
> > > +=C2=A0=C2=A0=C2=A0=C2=A0 case 0x7922:
> > > +=C2=A0=C2=A0=C2=A0=C2=A0 case 0x7925:
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 /*
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 * All reports seen to be relevant to Ryzen-based
> > > laptops. These
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 * NICs are usually used as OEM components thanks to
> > > some sort
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 * of reference designs.
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 *
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 * Their popularity on other platforms is unclear.
> > > While there
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 * is still a chance that the quirk may exist on
> > > other
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 * platforms, be cautious and only apply the quirk to
> > > direct
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 * children of Ryzen platforms's root hubs for the
> > > time being.
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 *
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 * In most cases the root hub is on the SoC or PCH,
> > > which needs
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 * the quirk. Unfortunately, this can't distinguish
> > > root hubs on
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 * PCIe add-in cards. Such roughness should be
> > > acceptable, as
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 * PCIe USB controller add-in cards are less commonly
> > > used
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 * nowadays. On the other hand, applying the quirk
> > > doesn't hurt
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 * any functionalities either, as the device can
> > > still be used
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 * as a wakeup source if desired.
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 *
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 * Theoretically, we could retrieve the root hub's
> > > PCI vendor ID
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 * with some hierarchy magic, but that's too
> > > intrusive...
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 */
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 if (platform_is_ryzen() &&
> > > is_direct_child_of_root_hub(data->udev))
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 set_bit(BTUSB_WAKEUP=
_BROKEN, &data->flags);
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 break;
> > > +=C2=A0=C2=A0=C2=A0=C2=A0 }
> > > +
> > > +=C2=A0=C2=A0=C2=A0=C2=A0 return 0;
> > > =C2=A0}
> > >=20
> > > =C2=A0static int btusb_mtk_shutdown(struct hci_dev *hdev)
> > > @@ -4532,11 +4582,26 @@ static int btusb_suspend(struct
> > > usb_interface *intf, pm_message_t message)
> > >=20
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 BT_DBG("intf %p", intf);
> > >=20
> > > -=C2=A0=C2=A0=C2=A0=C2=A0 /* Don't auto-suspend if there are connecti=
ons or discovery
> > > in
> > > -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * progress; external suspend calls sh=
all never fail.
> > > +=C2=A0=C2=A0=C2=A0=C2=A0 /*
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * It is reported that remote wakeup e=
vents could sometimes
> > > cause some
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * adapters completely unresponsive. R=
esetting the xHCI root
> > > hub doesn't
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * help at all, and recovering from su=
ch a state needs a
> > > power cycle.
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * Since disabling remote wakeup simpl=
y causes the USB core
> > > to gate
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * runtime autosuspend as well due to =
needs_remote_wakeup =3D=3D
> > > 1, let's do
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * this ourselves to make our life eas=
ier. The interface can
> > > be safely
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * autosuspended as long as remote wak=
eup is disabled, i.e.,
> > > after
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * closing the HCI device.
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 *
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * Don't auto-suspend if there are con=
nections or discovery
> > > in progress.
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 *
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * External suspend calls shall never =
fail. Specifically, a
> > > device with
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * broken remote wakeup may still take=
 the advantage of
> > > remote wakeup in
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * order to wake up the system from sl=
eep if userspace has
> > > enabled it as
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * a wakeup source.
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 */
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (PMSG_IS_AUTO(message) &&
> > > -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 (hci_conn_count(dat=
a->hdev) || hci_discovery_active(data-
> > > > hdev)))
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ((test_bit(BTUSB_WA=
KEUP_BROKEN, &data->flags) && data-
> > > > intf->needs_remote_wakeup) ||
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 hci_conn_coun=
t(data->hdev) || hci_discovery_active(data-
> > > > hdev)))
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 return -EBUSY;
> > >=20
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (data->suspend_count++)
> > >=20
> > > ---
> > > base-commit: dc59e4fea9d83f03bad6bddf3fa2e52491777482
> > > change-id: 230ba8c9-btmtk-ryzen-remote-wakeup-055a407682ef
> > >=20
> > > Thanks,
> > > Rong
