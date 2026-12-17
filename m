Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797533027;
	b=Qj78yctpUNNYVF6Tbuw5j5uB2cwSnpgA+mkkycDadrllX+5ozmxQHKMZgYc4Gir9MNsw
	 8pgNoaRmETGdxtcgEkAoMywgnLBP7l6hgdW67DyFSNy5JBcGp3uFIGxwCXM9U2xFS/HHs
	 0FIG2458SisQQj+wNHPxkBe/LUOkUxVTYGYTP28fne1l1PMrZ25DlcnOa9R4bmoHJ2FZh
	 GwwE1qCzq+EHEBosZq4Id9gBl/aYZq/ZkbiOqnno9ZIU/GdzjWuuLW95dTg4gm2gSJZZK
	 UJa5ycQ1XglUM85NtiWd1XYha0ONmsHkH9ufCOz6zGzedRWO77DCJPUPKpsuBrHyQjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SPfG3UgfubRbv0Xkr0ArALum9OeePgraTkNTNUQtPW4=;
	b=dHEBfulBX7pQ21o93lbakuyDHIWM9UaUoqlFcYb9FRkFGgxVuPuUEEcvN3wwfDssTxwk
	 Hbw7BMozGcocltjwKP40TZSfgkPojfY9OO2A1xg/rz4dyvqA9X1ZnwHG8nQG95FVm9KCO
	 ua1mEdZo4stVdp9rX1FY9IDLeUasPz2Ly0CjsBJ4x+dlW7sdcSddriZM3wXE6/+6DJHFZ
	 Y7v94k3I5IK2Kd/T2nmngvBy7z8tuwwpA7XFd3Mte/DytBPqrflV0O+DMB6VGgAjIGuZZ
	 4nCLD9RHDErCDTwl4DZTIE9Zc6h0grlHCYmTs1aoOVj9Kg5VzOlCNPBpWw+gVJexPuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EINikgLb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2421D606A6B0
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 18:43:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2421D606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EINikgLb
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b76a7ecf59so11397497b3.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 10:43:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797533026; cv=none;
        d=google.com; s=arc-20260327;
        b=skidDdl3+dWhnXGfvDDr3dGexIBeqz8qRbSdH0SGp7thHa40/ocYM7qFI5Y+CMW0Rx
         5jH0xyvFVSwy1N1cDcaVt2SuhsYYMRUmQRFpShe0h90TwR2v6JE+rVgfff1VDmKBS+3+
         cAJxi/96ZXtQuRxQWJaLlea8ADz9ybGPNFba+TyCR3cknp9HEY0NWt4ucQjPYN0XtCnw
         EJKG0B/yxO6K/9n39Lr3M/S2zt1xC+pefrsDblJjqoT1nYGm215ls1GioMQ79pbfLVsJ
         LPY+gHELGI9cA2BgUPnqLx4lv9mlM5fcJC9iq7qGm605d31xHLzHQzeTTJnBWSbDvPyB
         Wuuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SPfG3UgfubRbv0Xkr0ArALum9OeePgraTkNTNUQtPW4=;
        fh=jJKVJB658AbwhyuQe0YfVkT65edpIBTIGAA6SnBqTVw=;
        b=fYecHq2z44DgOKCSbXl24EcpCx2SSYjyuQxUI6v82yWsQTnjWqQ/wwH6RSIO0vPrk4
         Fy/JAj9x38RQcwNVz9/+gYxkoYFfAk6rUC7vJsKNUuqdDoaGAmLZVKISHnyNDRLE7S91
         uwCbNyIOQ4KMC1OYUlfo4QObFR/gPfuQIdFDsPI2oCF1Y6KJrGD87CIZ6Z1cG6vB8lxZ
         azUyJOV2a5qWiUx/YlkDMSDsc3LCfR7tnMUwDUGEyNcGV41XZm+ZYSbee2rip6HW/PWK
         XIQ/h8pW4/Oy7X9ZpSu4+1/HgfiDmeOVXVQqTWAcKuVU2GcpQGeBCszSHxzqZhE7a7r0
         20SA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533026; x=1798137826; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SPfG3UgfubRbv0Xkr0ArALum9OeePgraTkNTNUQtPW4=;
        b=EINikgLbb663+1oXXOnHl5/MU2WSzl2CX66tkpeABuaGgwPlYKXqkhPfxgxkg3VAJ5
         EBvapVZV19P1JIPwO+ab61t3t4TsI8sx5ebnR9rjvWRrL0FaCfuhS3aoVPD4zgg0p+IA
         xXH2tcNdt46YBYKAbb3q3HeZBR8coig0UBB6JpOyp5OQ516GYYVqUY64oxgzKThGP5Ei
         eDn9lcG98TiekPo6Ajb8HIwKswscdct8wCsfvs7j7ip4XokspL9+CDxeRXlj3nJ/lTOJ
         8LK53jDg6c7oQV1Ny8rjciyH29QSojqgBvZOcB+fQb136GFM6jEAEEgncF2KvIvRl/5J
         61Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533026; x=1798137826;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SPfG3UgfubRbv0Xkr0ArALum9OeePgraTkNTNUQtPW4=;
        b=rUdij28Nb00AE/X66wKvwDL3bWwAOofZNqhdbnVhh+CR42Rst3HEeCw80UFViu7C6u
         CcFKtiAlJk0CTCALnCwgY2JRvhRvM1RsJaohCHSJ64intA7lMHQPQRMGO600H2XpZ7V4
         Mnl1N9itBm7wHdQITK18ubdFhipcxj/KnJC9r5gastNFLkPCJAqOUOldrVGyJAoJFiiF
         5UUISA96+rkxaOb+e9CiiB5p+2OahLxzxQcY3tQbpn3nBPXJ9auMbWJYMDsa+mTFLWbi
         3Vlx/D7jRXHDZeErFcdJDxu9Tjg42uXpCvCBx9Xyt+4sAyAbdB0RkpVgGY2Ti18OXI62
         j/Ow==
X-Forwarded-Encrypted: i=1; AL+hErFHZ0m8hELupYDRRlq/QTF0bpBGsdPfQiU3/4mkX1XARJddy73Wa6yxgZaStnv8e0A7tKIN6Jzqqbhp/8Ku0pw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyiuPj3Z74GkooQ6ikrVITdPVJG90CifNHRUvGMXot/hSVomqg
	n191RLFQ1HL+Gcee9DEJ2Tb1PIwAWpADOyA+Om5s2qGgMjCeWCJA12NkTdyHXoQHfbrO000xg4z
	teu1IMgq8qDbvifQyIqn466GTGmcMi5w=
X-Gm-Gg: AZFdTZevo0I/ZX6coB7vHrfFZ2o1l+U77cRCgmVzn5pWv4Qzh/FFEPNOs96rwtx3nVw
	n63RjzxyFWJLqHxuqvtjo3H/zX+WpNjBfX1E+yUrW38pgzgymnVJZjZDX0H2SaX+5+JcMMxsv3j
	eruGOKdNESpN7YVPWiVOKK8pQzgc8PUDq40ehm3BnLjYbEaDb8wF8ZOOakiMVPOAOn+IqZ1Yd7I
	ePzOYV+vQj2EYVEoNZrVktEaZHnDm/MblmdB/Dk5v3opdBFui2bsgz/j5PG7kDUo8+j8oxFzzpX
	U/dBlr9GxyL0ykAhDunfhbTN3BD3CyKTcF71c5naJSm/PbWZYVMenxyCLM/CXLcYbi2gHjXcvGH
	WKEj7CQe3/1QI5SsM1Sd7/B7go3nZx7poBB1cHV89aHbegkZwxBcV45XkJ+pg7c6jOhDLMGPwtZ
	XnqBk+F+uM8wX50BnwZLuclKg2sPtxkqkSt/LhoDwQu11nbkXmwa0mrSJ/nDi+7ewMGOKP8YltL
	mfFbOS3ng==
X-Received: by 2002:a05:690e:803:20b0:67d:b66f:dc96 with SMTP id
 956f58d0204a3-680bd5f89efmr695889d50.118.1797533026007; Thu, 17 Dec 2026
 10:43:46 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-fix_hfp_0a2a-v1-1-c9462f4592d7@oss.qualcomm.com> <24b3c354-8d55-4d8d-98e3-1ce91e572f55@redhat.com>
In-Reply-To: <24b3c354-8d55-4d8d-98e3-1ce91e572f55@redhat.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Thu, 17 Dec 2026 13:43:33 -0500
X-Gm-Features: Aa3M54r39GFhLg_xAP4ARZBml6A64Mv2EdcJ3o21o7S5Lguc8NK_ULaoQ9zi8zc
Message-ID: <CABBYNZKUhAXdLTjNWDGbdAo43nD5=c_s+8HQ56LjRxoE_L-nxw@mail.gmail.com>
Subject: Re: [PATCH] Bluetooth: btusb: Fix broken HFP over HCI data path for
 Intel 8087:0a2a
To: Paolo Abeni <pabeni@redhat.com>
Cc: Zijun Hu <zijun_hu@icloud.com>, Zijun Hu <zijun.hu@oss.qualcomm.com>, 
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>, linux-bluetooth@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	Marcel Holtmann <marcel@holtmann.org>, regressions@lists.linux.dev, 
	Kiran K <kiran.k@intel.com>, Adam Reeve <adreeve@gmail.com>, Jakub Kicinski <kuba@kernel.org>, 
	Willem de Bruijn <willemb@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Paolo,

On Thu, Dec 17, 2026 at 1:37=E2=80=AFPM Paolo Abeni <pabeni@redhat.com> wro=
te:
>
> Hi Luiz,
>
> On 12/16/26 03:31, Zijun Hu wrote:
> > Broken HFP over HCI data path is also reported for the Intel btusb
> > controller 8087:0a2a
> >
> > Core spec requires [Input|Output]_Transport_Unit_Size of
> > HCI_Enhanced_Setup_Synchronous_Connection to be 0 for HCI data path,
> > but this controller rejects 0 with "Invalid HCI Command Parameters".
> >
> > Fix by setting HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE for this
> > controller.
> >
> > Fixes: 3efdadae3a25 ("Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_=
Size for HCI data path")
> > Cc: stable@vger.kernel.org
> > Cc: regressions@lists.linux.dev
> > Cc: Kiran K <kiran.k@intel.com>
> > Reported-by: Adam Reeve <adreeve@gmail.com>
> > Closes: https://lore.kernel.org/all/20261216005717.114512-1-adreeve@gma=
il.com/
> > Closes: https://bugzilla.redhat.com/show_bug.cgi?id=3D2596766
> > Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
> This fixes one of the few known 7.4 regressions. Since we are closing the=
 net-rc8 PR
> right now, do you have any objections if we pick the fix directly in the =
net tree,
> with your ack?

Ack, please go ahead and pick this one. I assume the one from the
Fixes tag has also been merged for 7.4, right?

> Thanks,
>
> Paolo



--=20
Luiz Augusto von Dentz
