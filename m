Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323969;
	b=peWk5jkdH1yKsthpHfGSEnbsh+/Pv/HgC6PxlXMesmOczzu7D4RFKCukwG1wKsX3CDCN
	 ih6Xe01RHhkid2WXZmlngoDhihW3GJDmb9+HvInM+ixltSzttV25jtD8HkpsU/h0AkjNi
	 nERUhK3DJO5SV65fbOOOEIBwej8DmL/8qwZtkKzDc2WGKzmthDryTl28zf9eeWCi+bOg5
	 64cVJJZxAvXHE38JzQFDxj15uBM9ZKRMevjrgo5qKpTJs7BMsSZ6gFu+H7rIAjjCtAwaZ
	 woh0GrDZS5ukd5jHkzf8qftFtYZKYxlqyXrOnTu4ntBFKf4Da45KJhbCx/A507bw3hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323969;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=pxVRUAtZQ5xMfL8FUDgU5Ycb5bF3qCNkGJmyYl3OSuk=;
	b=bnb1InpGIUcwNVOMCkT2SllRIo+AF1YhF023JA1T2P9pKkSYiMeM6EsRVvw5HgZisd1R
	 zYg/ybsHE6imtJm+sNM/maovk514dUoX3oQcL/HP013b+eEBu3F7XaKTRQOGpu7Jgaa6T
	 mhWjpl9uaf8D871c8ZCampxpG5ColVF8wjfy3fFbxO4vDfd6Gnu2VAEGPJhSh+OnecP0U
	 XRgPrn/zbuU/L1naQsV+0sxX0w4q50tPKkQI9bsGJIwJNV5+yDQmsbTFK4Asak2fJnTLS
	 ZqLhHn3qtMD4b80k5KQev0f24iYeZuEuMMJyYGOhN6HuMb2L7HkyDbd8emVRwJxd4BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=YT6jnsiU;
	arc=none smtp.remote-ip=109.224.244.121
Received: from mail-244121.protonmail.ch (mail-244121.protonmail.ch [109.224.244.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FDFA606A322
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 18:52:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FDFA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=YT6jnsiU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796323966; x=1796583166;
	bh=pxVRUAtZQ5xMfL8FUDgU5Ycb5bF3qCNkGJmyYl3OSuk=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=YT6jnsiUp9DW99H3k5yLLdGt77sgygZUzDBkvzvya1EOxrg1Ce1rQXa1WGktSTgkq
	 uaWMUhQO6MwQEQ8+ZTl2+pJH/DFApINGKvcI7p9YoJg+3hKhB//A6nToSwUPppykhY
	 lawEeeIfUiF34/ObkMI2fa/obCFoqlzVTyDFifZ/F0FIeUme0wGf0TvHbZMXfWPDWf
	 bI4zWTCSLwB/dlYDhu0fwoNWhJZPUCoK4liWTzkTm75U3Rpq4OZ/Bb5xE9zlpPnPBu
	 LgOs+6XaJ+6OPVOOSki3I0pSFByAWaWBgUdSV1nfkZygJr9BVynFjYgI27lTZLPE4p
	 czKXjg5ifqtRA==
Date: Thu, 03 Dec 2026 18:52:41 +0000
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
From: cochcoder <cochcoder@proton.me>
Cc: linux-bluetooth@vger.kernel.org, marcel@holtmann.org
Subject: Re: [PATCH v17] Bluetooth: L2CAP: Restrict LE credits to connected CoCs
Message-ID: <kXib5g2BYqcrkWOFcDgy1Jkd1b0Q4Qapr4ZqxRsnz71wzKvq0gyMqBRej5SThIs_yBI0b8fzaxDq_oCLqvgK_UGtO8XsNU_SqBD5D6NS0xE=@proton.me>
In-Reply-To: <CABBYNZ+F7MKR2ZKePww=iRCgk92m37QwYWFRyJFRfx0b+KOAeQ@mail.gmail.com>
References: <20261113030556.75484-1-cochcoder@proton.me> <4278a9caf4dc8e949092452c141a5be465ec77e1.1794550328.git.github.filter194@slmail.me> <4278a9caf4dc8e949092452c141a5be465ec77e1.1794617024.git.github.filter194@slmail.me> <9d9d37680044266dbd1d6919b08564026afcd87d.1795528595.git.github.filter194@slmail.me> <6aff9cb5ebb1f1512734d5ecdac876a2cc0c86bc.1795650070.git.github.filter194@slmail.me> <6aff9cb5ebb1f1512734d5ecdac876a2cc0c86bc.1795807576.git.github.filter194@slmail.me> <20261201022855.1483888-1-cochcoder@proton.me> <20261203183345.111691-1-cochcoder@proton.me> <CABBYNZ+F7MKR2ZKePww=iRCgk92m37QwYWFRyJFRfx0b+KOAeQ@mail.gmail.com>
Feedback-ID: 97716137:user:proton
X-Pm-Message-ID: aca494d9bbeae2e5dbe56376b71cdeb7e07c1ae8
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

Hi Luiz,=20

I didn't see that, thanks for letting me know.

Thanks,
Kyle




On Thursday, December 3rd, 2026 at 1:39 PM, Luiz Augusto von Dentz <luiz.de=
ntz@gmail.com> wrote:

> Hi Kyle,
>=20
> On Thu, Dec 3, 2026 at 1:34=E2=80=AFPM Kyle Pepper <cochcoder@proton.me> =
wrote:
> >
> > Only established LE credit-based channels can use a credit indication.
> > Check the channel state and mode under the channel lock before checking
> > for credit overflow, adding credits, or resuming transmission. Ignore
> > credits for other channels instead of acting on them or saving them.
> >
> > AI assistance: gpt-6.2-sol
> >
> > Fixes: fad5fc89594d ("Bluetooth: Add LE flow control discipline")
> > Signed-off-by: Kyle Pepper <cochcoder@proton.me>
> > ---
> > Changes in v17:
> > - Keep the state/mode guard as a standalone patch.
> > - Drop v16 patch 2/2. Do not add security-confirmation work or change
> >   security completion.
> > - Rebase onto bluetooth-next at 738af1958d2e.
>=20
>=20
> In case you didn't realize it yet, I've sent a v17 with the changes
> myself and changes to l2cap-tester adding test to cover the interation
> of BT_SECURITY with credit updates.
>=20
> > Validation: exact-base replay and warning-free GCC W=3D1 compilation of
> > l2cap_core.o passed. Strict CheckPatch passed with the commit lookup
> > and sign-off checks excluded for the unsigned archive-based review.
> > No runtime testing.
> >
> > v16:
> > https://lore.kernel.org/linux-bluetooth/20261201022855.1483888-1-cochco=
der@proton.me/
> >
> >  net/bluetooth/l2cap_core.c | 5 +++++
> >  1 file changed, 5 insertions(+)
> >
> > diff --git a/net/bluetooth/l2cap_core.c b/net/bluetooth/l2cap_core.c
> > --- a/net/bluetooth/l2cap_core.c
> > +++ b/net/bluetooth/l2cap_core.c
> > @@ -5572,6 +5572,11 @@ static inline int l2cap_le_credits(struct l2cap_=
conn *conn,
> >
> >         l2cap_chan_lock(chan);
> >
> > +       if (chan->state !=3D BT_CONNECTED ||
> > +           (chan->mode !=3D L2CAP_MODE_LE_FLOWCTL &&
> > +            chan->mode !=3D L2CAP_MODE_EXT_FLOWCTL))
> > +               goto unlock;
> > +
> >         max_credits =3D LE_FLOWCTL_MAX_CREDITS - chan->tx_credits;
> >         if (credits > max_credits) {
> >                 BT_ERR("LE credits overflow");
> >
>=20
>=20
> --
> Luiz Augusto von Dentz
> 
