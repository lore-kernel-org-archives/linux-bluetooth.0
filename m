Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797002936;
	b=4yg8sRY5wxX9MzEjSGJ0fMD/E7Pb+u+BIGnhcTlOiefVAU+POBInZJudyD1094X65rH+
	 KLkrYLd441co5w/OWJCBp8mEgzDYqVDNyEmDM0QiYK+gH0xFbLK0GjrASudXrQeksluld
	 03CqkdxziX+VOja52LpxjkaNM7b+UDS3xQmz4VVMLGyU6IWTSgWbNLh2GmKmH8eZLrBjR
	 NYbTBbf0dKQ2TfICyPEFjKp790QBdNEZCUDBun3QFwNn5TppBuKmk5UqFFL3G+2YYbOt1
	 JkGQJBMcibY/zIw48KpuO/BN46DnBBGOal7eo6TdCwVlFDf2SrY1lvedfpo5QvqZybQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cY04x37eU1GiyZa2HoW1lK0BBnr14Y2EWQMV2+v9M2U=;
	b=uYyJBctJ/T98lxVdJw1o0qn05x1K5dj/suOuZDTIw0CNORMH2TPf/r8VuklKOgf+pYNu
	 LyozHf2M0bxulCCwP6/AplB046aQKA8NoHzRN9fn8gYYfAqdmCUERqZw6H2lgC6izyA0x
	 r0iXMAsqtZ3Fo0M+LtlLF2wOSTgWLUjer5yiR7GJhcYjuehFuqYhSzNv7CinhtEgL5WR1
	 aTsgerjalCGX8wh6HJBKLixdT/UgbCMl2xle7xdMQzcZ9jiEcYQch84xKeXY7ggMBs1mP
	 N5EnAiwX5mtV5W1Fv1UyAlEOIj5z1g2f+mqebU/GoIJwT03EAqDGI5nkfR0csL9vPBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zXj1PYg4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CE9F606A325
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 15:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CE9F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zXj1PYg4
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b595601695so9595187b3.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 07:28:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797002935; cv=none;
        d=google.com; s=arc-20260327;
        b=Bk3U+SOXWNRBaBHDGRw8uc3CLQKavK9c0jLowNU3n4T7ULtzhKZDFhLJDUiqIReyGe
         UZ5S+x+ZDZLpIZZlUZFigk1229s1v86zKkTzcGYYl0yvNaakjHKebsF6t+2MD5XhGRR3
         H2yLU+xWZwZWSbn+7kF3zroM+RJurG4m0L+4Dl3SIFZhad1Sd++edINYOXaaojpGVhdB
         GQv86djZS9eaWxPHkLmjOS4/0WSCP4gGsBihyq8cbzyGZP5GoMhr0MDG4b5IeBYHuhR4
         ktNn+8tcUs3Ko838Sq2D4byOvKCv5a/0xoPfJjHn0AogMsCkOzyIeUvcVWFgdQmjvhzA
         /UXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cY04x37eU1GiyZa2HoW1lK0BBnr14Y2EWQMV2+v9M2U=;
        fh=1jW2O7TkIHZH3TzwS+UX0QvYlBxKgLx8+tEDSl+rqUE=;
        b=H8csTKujOBE4J27Jg2MPZ2lLtFYquB5j1+z++QLhfdFT5RD4//IgeFuYZ3+bsgWnlX
         Tk75CI37eHZFUUXT2Wyp1yYgZ3eSfLK5lw0gDtnYa+W0IT3P/Jv7e5wc3H/fcAvBhKGq
         2stsnYjFDQsSDw3bQhzJWnyavyZIiZUMddTeLh0oz4pq6RU9sCa9bkPf5KSlG+M4KbQv
         M6Gn1QjS7agoVUcfh02b6CgEMlgOUtN38yJ8O5aMs/U8ItGjALVRlftI3PSLQTQ0yF2+
         qcH66Vs4yI8Un7Zg10+sultZtvltKRRxrpkvVQUpsFeNjefYoVh+6QLV8vGm9gml8uql
         E5Lw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797002935; x=1797607735; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cY04x37eU1GiyZa2HoW1lK0BBnr14Y2EWQMV2+v9M2U=;
        b=zXj1PYg4Semua7g0Hutn91d4uofds9wrytGDo3adAfaVJXXRArBbqQWbAKM42FKIcm
         EMyAScoHiH3KFZA+SbXj0c08JMdy0V8VRF/IKxDxhmH91+Q1dHg18ws0i1aBr38/4Ka2
         CHO+QiBmLZV/q6GsmjE58BSS8oUJzq+SD2/GinFyWhrYHSrNNElhH+ATsO8eRRRJIKwm
         yDW0l8GS81YfFPU/X7SY0woaNzaybfKLG6b2u4zjSULHzlQL32Fe2ZIupHBa3I/x+4Cl
         +SEDzhl9XTCYJy/J+659cddD/M2swtXIMP4MnG+ywEHjcjRQYzNzJDJMCTTtTDETXtcd
         xDTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002935; x=1797607735;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cY04x37eU1GiyZa2HoW1lK0BBnr14Y2EWQMV2+v9M2U=;
        b=kn8jTV4heVD3ndwG5hKlraUdV8STOFfY+EZZJk7DW4H2DQByJg2FQzvtbz5lLQcm/6
         qg7aUkohnpcCGzK+dMFQ7jkwgQlfete5S6D/bzhk9IMHEdqiGgdTHzAVZ26lfdsLU6t2
         LUVPynAfRMzRmf1pbkRZ91IKUvF62DlVbfvMnZiTLVt5pMbGGYFeyziQchalDjuRJAlx
         TZFENegWKSy582ni/x50QGpwpwrVgM7WPKz3eGDz3MY5kNZ/FuL7rftQjYRN2I7EdA4c
         j96oOaAf1AYwWWdRIpy7LsU9u/CbeZv2MKLz0kq/NZeB/TIypom0+2Fz87slE5FwLpk/
         PknA==
X-Forwarded-Encrypted: i=1; AL+hErHp1npV1LqK+MErirxqYuc4jsEf4PBWHoWf8jg8EZpjtIApYsCBXXAKkNo2RqdYM7gR2vxRqyFLlFwSIleIF0I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJm1r9odE3mpWO2GjyPrVaNvMqfCRItAfzkifZbGRvafOu7nox
	A/jllahUQ9XdEUPAvJjJN155ceE0xT4WM5RIZcCTNOd4/kI1hSfVh+mdKvqJRXtNhsUHZqQU+Gf
	IPh25p5gD0lekWzHjYNkpiNFNUa/rFzw=
X-Gm-Gg: AZFdTZdf2/jgQ7e/pN7t15oB87+QO74oy1kQeejTrJYsb3XJWhAOBchX4w2z+43UgId
	vl5hHkQXdl54v56bkFRblTH2yXOTWdn5Ew/wAJ0YXTjxNDFfC22pzB9k6PQyNH7ZkhG/qYsTXtC
	ooTKLpYjjXb4dn8hRYZ/iHn7qYpuD33tki6oQXcQKDkr3EGEuwNWHoJ/p5iSXeyVWXpr/gT8YJE
	8Vg+vuv4hG4JurW+cIiQ4awLHW7sg1zgcq89aar7DqmnHx97Xv2hCzIjZWX0Tm8+PSXNqxwJYOo
	gFrTiAPUlqxy71kqpOCIiAQuCM6PhwJvbNMLWkQ47Xf2kKzLBWpSkWDlivhA0ArwzXrAEycFT4J
	2Im1PVWCevA9GHWe0Wk+Q9zyDbpGaPcaocX+sCC6B0E0Hw9xeJTw3rRMwrzUX3EZN3h8G/wZnHt
	yRdOw1cEslIZnDdQHW5M0Ercgc/ymjVoNEEjb5O1d1aD56vydcaDChJExh
X-Received: by 2002:a05:690c:f89:b0:8b4:e10f:bef6 with SMTP id
 00721157ae682-8b75eafed47mr15106117b3.43.1797002935076; Fri, 11 Dec 2026
 07:28:55 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-fix_hfp-v1-0-b1abf827d314@oss.qualcomm.com> <20261210-fix_hfp-v1-2-b1abf827d314@oss.qualcomm.com>
In-Reply-To: <20261210-fix_hfp-v1-2-b1abf827d314@oss.qualcomm.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Fri, 11 Dec 2026 10:28:43 -0500
X-Gm-Features: Aa3M54rvTE2vF66nsJd2Lh1WUM5rLC1ggfqsLYCydLoa68m774uD8ffunNlL5ws
Message-ID: <CABBYNZ+m3aWD3-XALg_XJt+zHF4symOyUXTvZ6T_2Z1gPVi9Ug@mail.gmail.com>
Subject: Re: [PATCH 2/2] Bluetooth: btusb: Fix broken HFP over HCI data path
 for Intel controllers
To: Zijun Hu <zijun.hu@oss.qualcomm.com>
Cc: Marcel Holtmann <marcel@holtmann.org>, Zijun Hu <zijun_hu@icloud.com>, 
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>, linux-bluetooth@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	regressions@lists.linux.dev, Kiran K <kiran.k@intel.com>, 
	Thomas Zeitlhofer <thomas.zeitlhofer+lkml@ze-it.at>, Marton Toth <marton@martontoth.dev>, 
	Jens <kessmeier@t-online.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Zihun,

On Fri, Dec 11, 2026 at 12:31=E2=80=AFAM Zijun Hu <zijun.hu@oss.qualcomm.co=
m> wrote:
>
> Broken HFP over HCI data path is reported for the Intel btusb
> controllers with the VID:PID below:
>
>   8087:0aa7
>   8087:0a2b
>
> Core spec requires [Input|Output]_Transport_Unit_Size of
> HCI_Enhanced_Setup_Synchronous_Connection to be 0 for HCI data path,
> but these controllers reject 0 with "Invalid HCI Command Parameters".
>
> Fix by setting HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE for all Intel
> btusb controllers, to avoid the same issue on other Intel btusb
> controllers.
>
> Fixes: 3efdadae3a25 ("Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Si=
ze for HCI data path")
> Cc: stable@vger.kernel.org
> Cc: regressions@lists.linux.dev
> Cc: Kiran K <kiran.k@intel.com>
> Reported-by: Thomas Zeitlhofer <thomas.zeitlhofer+lkml@ze-it.at>
> Closes: https://lore.kernel.org/all/2026120426-presume-haven-a398@gregkh/
> Reported-by: Marton Toth <marton@martontoth.dev>
> Closes: https://lore.kernel.org/all/1796755965.e9e408db17dc@martontoth.de=
v/
> Reported-by: Jens <kessmeier@t-online.de>
> Closes: https://lore.kernel.org/all/8ae088be-b298-4f6a-8919-ccf81ffe06aa@=
t-online.de/
> Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
> ---
>  drivers/bluetooth/btusb_main.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_mai=
n.c
> index c18844e3c5ab..0e4c42904f88 100644
> --- a/drivers/bluetooth/btusb_main.c
> +++ b/drivers/bluetooth/btusb_main.c
> @@ -4615,16 +4615,18 @@ static int btusb_probe(struct usb_interface *intf=
,
>                 err =3D btintel_configure_setup(hdev, btusb_driver.name);
>                 if (err)
>                         goto err_kill_tx_urbs;
>
>                 /* Transport specific configuration */
>                 hdev->send =3D btusb_send_frame_intel;
>                 hdev->reset =3D btusb_intel_reset;
>
> +               hci_set_quirk(hdev, HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_S=
IZE);

I don't think we need to set this for all Intel controllers, only for
the EOL ones which will never be fixed (if they not fixed already).

>                 if (id->driver_info & BTUSB_INTEL_NO_WBS_SUPPORT)
>                         btintel_set_flag(hdev, INTEL_ROM_LEGACY_NO_WBS_SU=
PPORT);
>
>                 if (id->driver_info & BTUSB_INTEL_BROKEN_INITIAL_NCMD)
>                         btintel_set_flag(hdev, INTEL_BROKEN_INITIAL_NCMD)=
;
>
>                 if (id->driver_info & BTUSB_INTEL_BROKEN_SHUTDOWN_LED)
>                         btintel_set_flag(hdev, INTEL_BROKEN_SHUTDOWN_LED)=
;
>
> --
> 2.34.1
>


--=20
Luiz Augusto von Dentz
