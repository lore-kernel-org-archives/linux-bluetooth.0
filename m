Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796678984;
	b=VJX0BXl42ctFYroSVZR2BgoJX4dWVioaaglEo0luz6tEvkWAng07Zx3hJQYR35NHtP9H
	 ILSaYj29ifANTsn54Od+IOuu1LpVBSCU9wGimIwTWItiteQLO0aFcq0hGfcED6ywdW0JN
	 0OCpSFuDykxy0RG8KkarTu9ZNtlTBknXW+hY9LdqwbujHxe6kpUOXXxGA9vHnUSO6nZKz
	 2jDDokZXLmS7rcmf8B5SssLWKr4q58Amg3DLZmnuZAfnqGz6gdokSZyR6SkdGDAZJFomB
	 nLqv/ssbHgCGXQ0I8Qc9q7uJzImhR/gZgJ+mD9QQ8pZGslDGRHBhD6NrXpBsSs5/rtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jT3DVM4RpDReY2jfQKXjwM1COw7PH/0wSGZ6bJbYdKM=;
	b=jCYXTrQM559JsRqiw+8juzcPPdXXJ/J08wNNvX9tdhuEYHrr6VfYnEYYX8wTaNS+m7+R
	 l4ubbFHEILf+VpYH8K5dnyp8+xekIH6PdXduQZ/Arg8SrLbOMQNZ5H/0dyAtb+HZln26k
	 wiR45+fW/fgX9IG4FvGoDBO1+xJBCPKiHndS0Aweja2GC9GRaU0ZyQBGi1eGJlFROGYci
	 14udRt1D7OfxB/+NcO9PkEnfJvwIlRYw1rykiVEa0d5FhDJw4ZDngh575q0OMKS5KEH2c
	 2VNGpvcilwZswmTTEG+lqsBHUsqwf5PpaKYUiK+TDz6LgqSXiC4QK+EX5HX2A1JeNVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SYLK6zAQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E328606A31C
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 21:29:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E328606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SYLK6zAQ
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b4dd5cb4f6so1002807b3.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 13:29:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796678983; cv=none;
        d=google.com; s=arc-20260327;
        b=JyxAMCjMfIqC+y2yE8+GJuJjEZdV9YDj6tZD1Ib1MNdmf3G6YlhlKIh3KXy83PnH1I
         X2CVJTUU0xKQWeHm6FiATrAZt78XtubQZDV/OWr+ij4O6Z7nGDOP8+8ESjaghBDP9vuV
         rZoBGB7zsebrh9Dko94l21aX0ibc/ONEkjhrcqAiAT25xN9wUZo3dtiCTxXENcXjdWFE
         rMK3jIEc2vklhpfaWNKV0kaFG8dZyyx2Cr3m4f9YYg/ukVHpVcxJWuMgWpSTXbK6Avsz
         shk0bB1el2sAoBUDalxOsUPsU0bE/vQ6RPoBHYb/pTpOav/SlRP/Aq6Hls8UovRLsHfd
         X2zQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jT3DVM4RpDReY2jfQKXjwM1COw7PH/0wSGZ6bJbYdKM=;
        fh=Qgb3LbvutqZ0AZ4eA2KwZhcoNbn45y/MYc0mLEUMNds=;
        b=E+Gzjw7u/AAt7++E18dbxGBF9Wn2jfme7w+wN8HuXQ9+BWBgrAtNsvRr8HHZFTRSzG
         iPpr6lSIE/iZznF7Onz8TeRdQObM90K9XiirQvc+S5X7v+/ANWNJsgXaKUgCHH6U4MRF
         MdSAPk3q1ePAH8gz46vWc8v4eZsQVJEnDtjiXn+lm69wygNmPjeiHgHoF5i1RuBY5wRe
         ShjkWTVJedvTeHn4wNuz4oBZEE+NnItwUPfcVe4uAKma65qav+E4lvm0l7vOshNKFC1e
         MMavWUppAntPMqFrtOf432RbA34fLF1FEgOIDt9I+wkz+IY0pGYBpKXqhfxvb/yXhKTH
         jlXQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796678983; x=1797283783; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jT3DVM4RpDReY2jfQKXjwM1COw7PH/0wSGZ6bJbYdKM=;
        b=SYLK6zAQ0PFQVC1+SbniRPy/GYie/uuUimEK9jwb/PvNytryfldOMVqMnB0PxkGsbB
         ajwQQf3weFfTi6R4ImpOgcVhoxFkyrDTWYZcPjeXJRa3TgUmbVQpzrxhKp78vhEOITUQ
         usTR2jVh0QUFEODizyVkL2cj+y4KoUEoFIci2UEd5CG8I9WxzaEdGwoUlOnJDKmUghzQ
         2Jyl1EPqWTg8s2Rj4pmh0/jrShqXp7DH6UHdcv2zMYnhp1kZciCEwPYiN3LHEeqzmhx+
         4C6oeqdcefrAzYysAk7Pvv5yD1AqeSxpWJ/BO3sS8H2hy63D9aCvp+X68mwpa8M7Yrov
         iSAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678983; x=1797283783;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jT3DVM4RpDReY2jfQKXjwM1COw7PH/0wSGZ6bJbYdKM=;
        b=PCfTvSkCIG64fukW6atjapi6VPiXbJE180yim2Xo7+FlhqNYiXb4ENn1wGdSbXkmYY
         nc8DfTYOny4UroE2Pvob/Cyl8wFF5waPY75Q8k8Q3dFiDkQvUGyGSIfdukxSK03e/dQC
         bFWx93bKx0jQQJCx5xtVYFVQphVO2F+DpUEb0mv3ytqNQrOj0vIEEQoDp01Q4sQMWWjS
         KGXR+he05H+ZAyoGuJIuLZAYzaTGK2jlgsx7gVxYU1It1+yOONFXGz+tPplSv6E8FAJ7
         Xez8+SfGs9IDizGvcRR0GH6L+qfYM6vA0Jar/5aKTgCfIzBwlj7hYaTy7Kvrwc4uhnJ7
         WIFg==
X-Forwarded-Encrypted: i=1; AL+hErGU0mSLcLM3r3X4DYSX6hJNFNNgGRBncBd0xnlq/FKiTUU8YGOG2SSdEOPipfxqsBmJGs2Za2WODVOX02IXr1c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGn6P9Wy9kdG1XxLi9Tf31b3hezLT6D3XlNJ9U8eOts9S0fimqf
	gprfupuIJNgweEfuGgoMoVU/7uZKAUAU6bkrgJNm/cb9D3/ApfyMFq6I5rM5E2tpIiqHzzR0xnF
	YOgCrG82X01tFv+c60nrv3KLOraroWjA=
X-Gm-Gg: AZFdTZd4ma6S7bRf14kPZDVSnRQu/GIzkw/xoS6nWnbC9WTpqQ5eq4Ysj/43XPqbyLJ
	qjiJeG//Wc5OPFC+YLAxx7agIUBwkrqTHWAxirIzZMN6mEEH1/vFNQmKG5qXTc6UEsQ8fV0SnWe
	+ZGwc2btVA0hsMpeuRhwNdW8OQwsQ9wVPE57E3HF0HKoY6y3uqfl1u2U5KXBn1GDZ7JvVO0dL9H
	mWHU4RpocehYO3EEEZhuvBeGWFKVW/gnXPGr3Y8TVgxYOgqtMjwa13JHqgC60qZN67J/oe8V3Ji
	bXYP6os0S0sPEKuTK+SDTk6t7dNky1qxjWDVDl6e2+66fz8er8vL6spjdxxPZCWjxVylj8hS0v1
	q9OTxXYxZ8PjwAQ+tPybmucLknk7HuyJtE5EgUhZd4/ZsgLOuboAwaMiArh3FweY+a7vAZu7I6x
	3i47XRpt6JsdIv1B8dGXoeFVl5eSX79ea6ELlVQGciWE3YC9ZROkFK6OR3TK4=
X-Received: by 2002:a05:690c:740a:b0:8b5:e22e:49ef with SMTP id
 00721157ae682-8b659dc8f69mr56755967b3.5.1796678983382; Mon, 07 Dec 2026
 13:29:43 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207020345.22917-1-chris.lu@mediatek.com>
In-Reply-To: <20261207020345.22917-1-chris.lu@mediatek.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Mon, 7 Dec 2026 16:29:31 -0500
X-Gm-Features: Aa3M54ryU0-vIO6D0QFSTEt8NXDrusfClR2hoI3eJlcQGJBcf68KL5xQQUM_Mpg
Message-ID: <CABBYNZJTZeFoud7mRU3As51XiGwSwdCafkVzENbxpZRR5hweTg@mail.gmail.com>
Subject: Re: [PATCH RESEND] Bluetooth: btusb: Add USB ID 0e8d:e028 for
 MediaTek MT7928
To: Chris Lu <chris.lu@mediatek.com>
Cc: Marcel Holtmann <marcel@holtmann.org>, Johan Hedberg <johan.hedberg@gmail.com>, 
	Hao Qin <hao.qin@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
	Will Lee <will-cy.Lee@mediatek.com>, SS Wu <ss.wu@mediatek.com>, 
	linux-bluetooth <linux-bluetooth@vger.kernel.org>, 
	linux-kernel <linux-kernel@vger.kernel.org>, 
	linux-mediatek <linux-mediatek@lists.infradead.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Chris,

On Sun, Dec 6, 2026 at 9:03=E2=80=AFPM Chris Lu <chris.lu@mediatek.com> wro=
te:
>
> Add the USB device ID of the MediaTek MT7928 Bluetooth controller.
> MT7928 is the marketing name of the chip, which identifies itself as
> MT7935 (chip ID 0x7935) in hardware.
>
> The hardware ID of the Bluetooth interface is:
>
> USB\VID_0E8D&PID_E028&MI_00

We normally require the contents of /sys/kernel/debug/usb/devices to
attest that the hardware exists.

>
> Signed-off-by: Chris Lu <chris.lu@mediatek.com>
> ---
>  drivers/bluetooth/btusb_main.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_mai=
n.c
> index 7d510c399ec3..349a41b8a48f 100644
> --- a/drivers/bluetooth/btusb_main.c
> +++ b/drivers/bluetooth/btusb_main.c
> @@ -850,6 +850,10 @@ static const struct usb_device_id quirks_table[] =3D=
 {
>         { USB_DEVICE(0x2c7c, 0x7009), .driver_info =3D BTUSB_MEDIATEK |
>                                                      BTUSB_WIDEBAND_SPEEC=
H },
>
> +       /* MediaTek MT7928 (MT7935) Bluetooth devices */
> +       { USB_DEVICE(0x0e8d, 0xe028), .driver_info =3D BTUSB_MEDIATEK |
> +                                                    BTUSB_WIDEBAND_SPEEC=
H },
> +
>         /* Additional Realtek 8723AE Bluetooth devices */
>         { USB_DEVICE(0x0930, 0x021d), .driver_info =3D BTUSB_REALTEK },
>         { USB_DEVICE(0x13d3, 0x3394), .driver_info =3D BTUSB_REALTEK },
> --
> 2.45.2
>


--=20
Luiz Augusto von Dentz
