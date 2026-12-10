Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796931737;
	b=QlfRRTeDL7/Oa3H3drfdbgAoC3mrb6kxO/2c0oncrzq7Xn+YJ2+srB7Mhpn23wun+QUx
	 DQfL6Z3DDJZAuAWM0WQymCFrrGrT5J8oi32o1k1qS/OphcVZzXy2M3N/XjiNMHKcx/7e2
	 59wdG3rHj/TJABfLlD48lXHilO6grFha/Z6nzjVeHVwQfGVJsqT6IXS5Umj64gm1u/dMF
	 E9+IP3eoXGTHafjmY8AlZRjE6Dji/SFLWA7iUNvMtlMip76MJ5WTpBEwYpg2rgMaDEuXo
	 qRmTTCM5msznZmml0+o/3YaiLg/GmEYDQPy6ftq5x1P3GSAtJ/FjH6bd+AR9hr+mHlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=/zv1t0VSHTN6sRv/j/bh6G05PMSL7iZXGgbHcgLoQd8=;
	b=CYJQzJRQmP6Ydc9leyHDAbRZ+dBzKHOprbdHygH6UYy8btLs+Kj9WL8zyyI0230emOGW
	 kc+xZQFiwP5mwNsmvoq7yedH85UVar26AAC7dwZOFXLq/SKz1DmKvtQbUIeQDdKfw1S00
	 3ijX9cCCn7BiOYQdsOku4BEm9MryhPdKtYHIZSFub4db7s0KgCUYpJVNcEx5GF68mNfgN
	 VG2zHONp1C/Rj3iCUKdBGAc+HNwNqLYwaNX46ZkwhXdK2v2I2jeJingo3ZBNfEm8geez5
	 z747OkZz3afgQ9REy0XNNf2IIxHI+Uu3ACDud3Yt9MgGZJDxIe6to5lhw9z5rYbLhBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jH1snMmb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B08C4606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 19:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B08C4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jH1snMmb
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b32daac9d7so1346917b3.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 11:42:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796931735; cv=none;
        d=google.com; s=arc-20260327;
        b=AJLLQweYw1ZIAXqcmYe+fU4eUBrlY+snK7C6kneW91fyH4GgPhD5SKTY5x140Q3t6y
         tZxaKZx29ZrSVhyd5mxPAssbaIJFufd0vQfkX9AbPAlsXOYdRwbvjlPgSdUr+L17sBlk
         RLRQIMqH5UQkIf5m94Zw7Q6X2zUyokID15qyfvcnTJ/i89kJ8GHJCPYw1pD60if3+hFa
         TSz79Q4EkyNgm2LTMU1GuYS9eWH5r+th5hTVCqSnZ5qcya+b1hjGhlCyTXAh65AP1wQH
         so96dLRV2dLJ18Kuv/A06UWezFDhXXEVIi/YfRpmSbvV/4nmg1ZrAk7o9tnQwCkKVCsm
         DSoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/zv1t0VSHTN6sRv/j/bh6G05PMSL7iZXGgbHcgLoQd8=;
        fh=zg9dr/LYQCFaH/mL62ETs9UZrKxQ+GIhe+DYcSwCetk=;
        b=ZnKWTN1fhy5+dGYhZQGcjWbV4c+MVfje4Gbm38codT9Cv114MNoT0B0V7bAxtptY23
         iJQK9wMW6rmJYoqzUNQMjw5PgI3XgZp8r0dCRBF6liEMBIqq0jH5zkBIy2PBOYg5Xegf
         zGGRi3QOhj69HZ9vlkI3fiIymVG+SWyparBqT3xd/YYVmeMiA+T2B7Q7nbMVbQkGqtns
         rxX0yUI/dr1WL5VZK9+A1SI8xF0EnVzwacnjVel1v4S7Fs5Y+ckOdr+AX7HDw014g4Ij
         uRNCCHSUXR0NC41NY+/Oz3GAqFC725zx3QW48qtKs+stSOC7529/lJDME/wSopAaXzSR
         6aNA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796931735; x=1797536535; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/zv1t0VSHTN6sRv/j/bh6G05PMSL7iZXGgbHcgLoQd8=;
        b=jH1snMmb/3Y7asCFbxnMmZGRY0a/mwXr3m09I6tPP4g6+WLA5D7SsuAIsFsdGCyu1+
         xiNKA+RIoy/IM5qvr+5+AJISxcegENF6swfd1f64XmMpxKTGbwjjOwepN7QrNzebUxGj
         awADkNOLcfQj6CNoe5cuUccFfXVrb73FH4A22ZculnZBDmi7Phlp0Qrjbxx44RkSLJCd
         q+H4YO68sqPCBM5Llc1cWRGWx7B+TVMnPd8cH422jbXYqc5nHKDtkNactrG7r5f9tDg5
         AJ/inwsuMDZNbHlJSC5PJ8T/d+D1uSM80zN9M7ftLcWkSmDxaGJ91jf35UrnsgOY3dxB
         KG/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796931735; x=1797536535;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/zv1t0VSHTN6sRv/j/bh6G05PMSL7iZXGgbHcgLoQd8=;
        b=m+Hmsw0SyCZS4e/A+fvy0X01l9onxUO3FWrKOgevsZRHCYHV3hSgxRA/tvTLjrQKa7
         3KDYE+L1ocxNkFn6AZrfWPRjRM/Y1ulk0zwXr1IGEsBwuI8YM2cEO20jwQepxwTY9FBe
         zPTUc4PMRZPqH8MNTW8pj9DFtJsHCoJdVX9URMVXe5w3/Bz9fqAQK9p9MX3dCnv6zdwX
         g5HUsv63jZxsQPKOa1rUU5bZGm0IKROaP3wpnq4kDV+qvaoB36i1JGhihpFHCrwITi05
         4hUg4LU0fy+rBtF+GdsELGbJoyi+S1pwbFcgI+HH8dkgnP2rFBx7gvpnLKUBrZJs/kAb
         glOw==
X-Gm-Message-State: APuU4Z81c8IvZCL59n5BuBCTY7+W7Gk+yCTOS7hbyD8+ylFma0O1Aa3C
	OpN8sPBxCNg9/yN24mpD8Zj85M3gKt8a4eL3eTtuPaBukgBJbg/xTzuz341U/j1B+lcCHmwNFaf
	L91FDxUGLt1Vm+FvJpzXOzbhgJ39xBxw=
X-Gm-Gg: AZFdTZdJDbryNJqNKtEfTYJqB+GJgOFER4nctDA37ofU/mPDy/dZVhQ2Crm+abRKF8v
	DryrauC7g/wy8YozxqY2eaM7G2+rhnU5TFLI6eoILbu5tsMxCKwnOuH3a1LWBsuauTFtkc2wat0
	w+3coFMq6ZMVedDsw08C+MDX9U1D961t43q0yx8aJm2rAep1LHIw2Uy4MGTecysX4pddiFD8cRQ
	0H5X99Otzi1CAeF7klMj2UDMUMVFANIH6T6PYc0emIBtMqeD0niuR2PjRWJPLrx28a9JQxnPUbM
	XNuSdcgcpQLS47rV1tFoMZaOHZFlFOSVyIPO3GHgRpF2kqTXyv+jLu2vtlD/CpiZJ2PiGW3XeQ+
	e7sY42WQ6j5503Y9U1vclmPVAjfHJEdZqSPDcL0uTo0ilAze/1KqMaNsADETnDGRX6c26mEE/44
	T9CEBDxYlw788fIBoByogVmn1NBFx8MZkyPEn7FRc4cwwSXq2g5SuR750astQ=
X-Received: by 2002:a05:690c:e3cb:b0:895:8474:3c6f with SMTP id
 00721157ae682-8b75e8c0341mr1166007b3.0.1796931735578; Thu, 10 Dec 2026
 11:42:15 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210164906.11827-1-simongomezarango123@gmail.com>
In-Reply-To: <20261210164906.11827-1-simongomezarango123@gmail.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Thu, 10 Dec 2026 14:42:04 -0500
X-Gm-Features: Aa3M54o_hFACoyRU6JcBLapP5UwB7W7fu_8Fp28yvsb3E7STTTW8F1GmV7r8krE
Message-ID: <CABBYNZKsR8ycvJtyGhGGPQ_enNr2pMTh-btB8szB+vNd6JX_HA@mail.gmail.com>
Subject: Re: [PATCH] Bluetooth: btusb: Set HCI_QUIRK_BROKEN_ENHANCED_SETUP_SYNC_CONN
 for Intel 3168
To: Simon Gomez Arango <simongomezarango123@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, Marcel Holtmann <marcel@holtmann.org>, 
	Kiran K <kiran.k@intel.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Simon,

On Thu, Dec 10, 2026 at 11:49=E2=80=AFAM Simon Gomez Arango
<simongomezarango123@gmail.com> wrote:
>
> The Intel Wireless-AC 3168 (8087:0aa7, Legacy ROM 2.x revision 5.0
> build 25 week 20 2015) advertises HCI_Enhanced_Setup_Synchronous_Connecti=
on
> in its supported commands, but rejects every invocation with "Invalid HCI
> Command Parameters" (0x12). This happens for both CVSD and transparent
> (mSBC) air modes, so no SCO/eSCO link can be established and HSP/HFP
> headset microphones are unusable. Userspace (PipeWire) sees EINVAL on
> the SCO socket:
>
>   < HCI Command: Enhanced Setup Synch.. (0x01|0x003d) plen 59
>           Handle: 256
>           Transmit bandwidth: 8000
>           Receive bandwidth: 8000
>           Transmit Coding Format:
>             Codec: CVSD (0x02)
>           ...
>           Input Data Path: HCI
>           Output Data Path: HCI
>           Input Transport Unit Size: 0
>           Output Transport Unit Size: 0
>           Max latency: 10
>           Packet type: 0x0380
>           Retransmission effort: Optimize for power consumption (0x01)
>   > HCI Event: Command Status (0x0f) plen 4
>         Enhanced Setup Synchronous Connection (0x01|0x003d) ncmd 1
>           Status: Invalid HCI Command Parameters (0x12)
>
> The same failure occurs with the transparent coding format used for
> mSBC. The transport unit sizes are already 0 here, so commit
> 3efdadae3a25 ("Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Size for
> HCI data path") does not help this controller.
>
> The same headset works with this adapter on Windows, and with the legacy
> HCI_Setup_Synchronous_Connection command on Linux. Set
> HCI_QUIRK_BROKEN_ENHANCED_SETUP_SYNC_CONN for this device, as is already
> done for QCA and MediaTek controllers, so the core falls back to the
> legacy command.
>
> Tested on 6.18.67 with a Soundcore Life Q30 headset: with the quirk
> set, both the CVSD and mSBC HFP profiles establish SCO and capture audio
> from the headset microphone.
>
> The failure was diagnosed (btmon trace above) and this patch drafted with
> the help of an AI coding assistant (Claude, claude-opus-5-5). I reviewed
> the change and tested the result on my hardware.
>
> Fixes: b2af264ad3af ("Bluetooth: Add support for HCI_Enhanced_Setup_Synch=
ronous_Connection command")
> Cc: stable@vger.kernel.org
> Signed-off-by: Simon Gomez Arango <simongomezarango123@gmail.com>
> ---
>
> Notes:
>     Testing note: the identical quirk was tested as an out-of-tree btusb =
build on
>     6.18.67 (Arch linux-lts), where it fixes SCO for both CVSD and mSBC. =
This
>     exact patch against bluetooth-next has not been build-tested locally;=
 it
>     only touches the Intel quirks table and probe flags in btusb_main.c.
>
>  drivers/bluetooth/btusb_main.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_mai=
n.c
> index c18844e..1747ee3 100644
> --- a/drivers/bluetooth/btusb_main.c
> +++ b/drivers/bluetooth/btusb_main.c
> @@ -70,6 +70,7 @@ static struct usb_driver btusb_driver;
>  #define BTUSB_INTEL_NO_WBS_SUPPORT     BIT(26)
>  #define BTUSB_ACTIONS_SEMI             BIT(27)
>  #define BTUSB_BARROT                   BIT(28)
> +#define BTUSB_INTEL_BROKEN_ENH_SCO     BIT(29)
>  #define BTUSB_QUALCOMM                 BIT(30)
>
>  static const struct usb_device_id btusb_table[] =3D {
> @@ -530,7 +531,8 @@ static const struct usb_device_id quirks_table[] =3D =
{
>                                                      BTUSB_INTEL_BROKEN_S=
HUTDOWN_LED },
>         { USB_DEVICE(0x8087, 0x0a2b), .driver_info =3D BTUSB_INTEL_COMBIN=
ED },
>         { USB_DEVICE(0x8087, 0x0aa7), .driver_info =3D BTUSB_INTEL_COMBIN=
ED |
> -                                                    BTUSB_INTEL_BROKEN_S=
HUTDOWN_LED },
> +                                                    BTUSB_INTEL_BROKEN_S=
HUTDOWN_LED |
> +                                                    BTUSB_INTEL_BROKEN_E=
NH_SCO },
>         { USB_DEVICE(0x8087, 0x0aaa), .driver_info =3D BTUSB_INTEL_COMBIN=
ED },
>
>         /* Other Intel Bluetooth devices */
> @@ -4628,6 +4630,10 @@ static int btusb_probe(struct usb_interface *intf,
>
>                 if (id->driver_info & BTUSB_INTEL_BROKEN_SHUTDOWN_LED)
>                         btintel_set_flag(hdev, INTEL_BROKEN_SHUTDOWN_LED)=
;
> +
> +               if (id->driver_info & BTUSB_INTEL_BROKEN_ENH_SCO)
> +                       hci_set_quirk(hdev,
> +                                     HCI_QUIRK_BROKEN_ENHANCED_SETUP_SYN=
C_CONN);
>         }
>
>         if (id->driver_info & BTUSB_MARVELL)
> --
> 2.56.1

Sashiko flagged the following problem:

https://sashiko.dev/#/patchset/20261210164906.11827-1-simongomezarango123%4=
0gmail.com

And I have to agree, we can use the likes of
INTEL_ROM_LEGACY_NO_WBS_SUPPORT to set
HCI_QUIRK_BROKEN_ENHANCED_SETUP_SYNC_CONN as well.

--=20
Luiz Augusto von Dentz
