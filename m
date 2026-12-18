Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797627421;
	b=r1aQVqk2YTl+relgbWwkELi/KNGzHBMazX7hnkQ4xCcawmJQS8TrAbeT7Ytu2ds7JS0O
	 oF1ymZ4hdsMh5hpHcLUXztOkk0UukqGdYPW4+y82Skn6tUOguVxnp1wZWpV56YmdMYR0M
	 nRe9FuqbCxyv8sO9HphjR4Mqq6GwSj6WsSwfAVNZAc5+feN5jNDHB6azheN2wMYYrZfqz
	 DoRpumuIlo5+56X/ZsPOxJ2lbOCPeYsvbZs6MRB5TfNCQxNEtAtzaymyNcEIwOC9fOlhV
	 BSEK/IeQ5CWwCbmQsux/bNbN6Eseh2cC90LuAflbpIvbLfR5kLRSeQuZYH88+/zMEiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797627421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IMTfN8/Gz6BQQ9Hqb3acwl8r3kyGaIgGmhlT/Y2S+SA=;
	b=IUdvxiz+T5iBH7CV44reGZog6+GgPYNd/C1LYDVFmRtuwWf6f4sqRKKyVZc+cg3GLfL/
	 5UrRXLbLzAmnvYMGpAlwadg230N7ml7/4mart6ZrTjvQVS4jM4uCcw3x14xjhnOme5T1t
	 M7uV/I9W0inSOaSsGxUiAd/3OLP6HIDM3hM+V5piTAmXPKO7uYsoGf4fnQXf4MNEsmALy
	 oU2QXM6uuvBEsK6IVjsKUy9OnxVV9YGsj7Sa/EXI1vta99dd0j59X/ub+V/MFvkPJ93Li
	 dNTDDQbLg3kLQIIx5TBY5rcfR4aq/Sfudf+DbriI5Oui03fYIjuhK7RLWUEAYpyZkcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gaUWpDeZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 250BE606A331
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 20:57:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 250BE606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gaUWpDeZ
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-680956596cbso2082850d50.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 12:57:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797627420; cv=none;
        d=google.com; s=arc-20260327;
        b=hb8N8peyCNe+EqCGhSRFBS2csBsr0bMUuGrMvhbfm1pOs6zh3d8W/XiM9X2gECWIx6
         tEvZbHIdUYVdSgGp5s7yNTtmZRDO4A1AnZSeFIzHquusVxLqkBaS8RemCo+42pLE1qEy
         kOdmZMh9aqnvTkMWOAIZYsjgCSffcMR/z0qhqUsEEUHUalhcgbgGF8MHnkCpqR+83g3E
         3mGGYLAGJRjeF4NnW1laHkH/YYASIaO1KWPfY8pEvcX/rMTL4xk6IByydW/4PBYqC5uX
         Qnf9tOYvWjCt73mr/VyhpD9xAy/CquDssaxY4O0IBreIvEC/cNLn9z3cXYGmEhYidieD
         JbaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IMTfN8/Gz6BQQ9Hqb3acwl8r3kyGaIgGmhlT/Y2S+SA=;
        fh=JrKsK/qIG5Zy1z01vpK3mHaWiyRXzhXUYAdqtD1uESs=;
        b=dviLYbGzGRM1sumq7EwYWBxPWqJaJm6ehCF7lf4Vq22koAClOHYPA6dg9fypZJaMCr
         YXGd2tKGjx7BMkKFeZmsxM8r6x9Kr292CrLJOYu7AN44fTmDTfZ+tnk68OOrLiNSjODv
         x9w5vYy2/m9UhFGpxr5DRwT88RJHTQxHX8sIvK0QxmRAIFKef98Z7RWXAddZgS1+eix9
         UCe5hVB24mko/s/TW57/YD0sRVodZw5mEM9cPLTAdFZ3jtt/fFHHvgpClvEHocWLyKd9
         pi//Eoc3wzX4v9SbqvWFgqN5ve0uB36o214P5gbKf4Qplr43362qHPM9w3r+T3gXN0y4
         XnGw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797627420; x=1798232220; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IMTfN8/Gz6BQQ9Hqb3acwl8r3kyGaIgGmhlT/Y2S+SA=;
        b=gaUWpDeZ7BRXd/GWMrennS+SellpMZxurQtdNESKPn8mzlwhI+eIabtHtzCCUVO1Wa
         Ra434KtbRnucdFYoCAPO5PgkpNByoNy8zE5+hFYrrhEkWvOpSWt+7OERcaQyJXo9Hb7V
         QLpF3b3dGt5xMU88f1lnVDwZB64N5ASmRlZtxzqJlM4nMR+eS1lI4mA8XnJn51JT2N1j
         xOetDNZyF/ETsutx7J7t3tGoNLaxMIqksM5HOUwy6IC8YBy0oj2ks3+K+BE0Y/JWk0S2
         VSBmvWq/apuSiftj7ucYB5fJacmQnmowXrp6fkIEj3+satKL5O4caqkd7KWTmrq3VTA1
         ZcLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797627420; x=1798232220;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IMTfN8/Gz6BQQ9Hqb3acwl8r3kyGaIgGmhlT/Y2S+SA=;
        b=ops+HRvxwPPjsndWZzn9V1ApYi/iXSmv2ooxsInwrTQYCGieN8do3hwTB/YHv7hWIA
         iqaupIxz19k5w9MTun+au1Nt6FU26h7FYQH0Hb/L4b0Z22VIAKiKoS4bkytHrq6cnbH4
         LMdoDAp85d2Ryts1P7EKRM4cj+3JbpJJEnC7bnceIq0kr9M5sSgVq21LIa8Hlj+FkxEE
         WfpHsvfYbL7ZtL+USAHxQKz9pA0b8eu3ngVCzSrJmaKAR6m0pTQFy9JjwdLceXMs+Gw9
         1mdkJSs5SKfDYvRRlOx96v/pb9ojeDkmGOyWse01G7jL4HQOyR+K7n9haDuvey4uaQta
         VJyA==
X-Forwarded-Encrypted: i=1; AL+hErE5iK5AwKSB9K+SE6UUAU2wk1QogeLiuPC0dW9TRXgB+6S12bkr/dGM3Y/BOklMwMgDMEJwvV59HEbKfXX/jZQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZEyN4OfEhG9h9PhWcZNlzAR+iQHYlPGPVxYRJrHnlKZENTGqc
	4komLo6HeuaUky2emg/jprx205ZltIfW4O5/dEytEWEkRMRBpgPJ/ocgXyA3zIv7i8K68B7NfAL
	oQF3tz22/Q+bd1vHy6Cnr62KGcGDzLqc=
X-Gm-Gg: AZFdTZcihRx0Rl02IdhEVIWUWr5WX2apBB+7ScVFtNGE+vD0+zKkryDA4MFLwVY/Ubs
	ejuneDCeURDiECpzO8ZEmp+HFzIZycgbgsqcgWPTOLr3cWXIcj+XtDFQ5O6fww2UClvvK7MShgV
	xaNk+ENvkUbLRdRgAw40up9hPcMYFmXuqoX1Y6R7qRXOucaXPyqIxC/vxsgBl6/fKGpqDcY+Pv/
	LIG7U7QsCPzPAU8x+N9uon9x62QREjtX/q9XdqEBY8wkqQcQfAZ1oH8pG0ZNa7p0kXS93hTTEng
	IMqzVd2Yj9JN/gnsuGPjdpTtM3P98NrYCTMnSJrP4HH5tZTgeZ9GfdsB7jSbmOnBWspk1Wue7YM
	ybdg9/s4hOUB0mISuL/EJ7on7OW4Uv8SOa0lRum+2SbNQSEl7AwUX7bh1ApnbgkGLEeEfat170p
	FkTdLyDIRWDDyAtAu+888o0vDglx4ICpxJ4EAqjBYjWX5Tf291niivw5zFoNMH+YMY8SXJT4Ykk
	gFNDA==
X-Received: by 2002:a05:690e:1189:b0:680:b867:8068 with SMTP id
 956f58d0204a3-680cfac53e7mr1941787d50.108.1797627419957; Fri, 18 Dec 2026
 12:56:59 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218201927.1956829-1-christian.sagstetter@gmail.com>
In-Reply-To: <20261218201927.1956829-1-christian.sagstetter@gmail.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Fri, 18 Dec 2026 15:56:48 -0500
X-Gm-Features: Aa3M54rFxAz766GvZ-RbYlEb590jrftBMBrcfC8Nt6OR2sWs7p9f2DSSuOHxemo
Message-ID: <CABBYNZKz5Y12O2TCSz0EfSTGV9qA0YixbpF+KGxNvL73GMvKeg@mail.gmail.com>
Subject: Re: [RFC net-next v2 0/5] net: Typed peek and pull of linear skb headers
To: Christian Sagstetter <christian.sagstetter@gmail.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, David Heidelberg <david@ixit.cz>, 
	oe-linux-nfc@lists.linux.dev, Marcel Holtmann <marcel@holtmann.org>, 
	linux-bluetooth@vger.kernel.org, Kees Cook <kees@kernel.org>, 
	linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Fri, Dec 18, 2026 at 3:19=E2=80=AFPM Christian Sagstetter
<christian.sagstetter@gmail.com> wrote:
>
> Kees suggested adding a typed pull alongside the peek, with Bluetooth
> as the first user [1]. Both helpers derive the size and pointer type
> from one expression, as proposed in KSPP #140 [2].
>
> The NCI receive path can inspect a notification header with
>
>         ntf =3D skb_peek_linear_obj(skb, *ntf);
>
> and the Bluetooth HCI receive path can consume a data header with
>
>         hdr =3D skb_pull_linear_obj(skb, *hdr);
>
> Both return NULL and leave the skb unchanged if the complete object
> is unavailable in the linear head. A successful pull returns the
> original address and advances skb->data by sizeof(*hdr).
>
> The existing skb_pull_data() takes a byte count and checks skb->len.
> Patch 1 checks skb_headlen() there so that both the byte-count and
> typed interfaces enforce the same bound. Is that the right place for
> the check, and should that change go through net separately?
>
> Changes since v1 [4]
>
> - Add skb_pull_linear_obj() and use it for Bluetooth ACL, SCO and ISO
>   headers, as suggested by Kees.
> - Rename skb_peek_data() to skb_peek_linear_obj() to make the linear
>   restriction explicit after feedback from Sashiko [3]. Document how
>   callers can handle split headers.
> - Check the linear length in skb_pull_data() and extend the KUnit case
>   to cover the return value and skb state after a pull.
> - Rebase on net-next db491aea7cb9.
>
> All 32 net_core KUnit tests and all eight virtual NCI selftests passed
> on x86-64 User-Mode Linux. A virtual HCI controller exercised each
> receive handler with a one-byte-short and an exact-size header. Each
> handler rejected the short packet and decoded the expected handle
> from the complete header.
>
> With GCC 16.2 on UML, the .text of hci_core.o matched the explicit
> skb_pull_data(skb, sizeof(*hdr)) calls byte for byte. The same held
> for ntf.o compared with explicit skb_pointer_if_linear() calls. The
> comparison covers only the wrappers.
>
> The four affected objects built with W=3D1 on x86-64 under both
> allmodconfig and allyesconfig.
>
> I asked OpenAI Codex to extend the KSPP #140 RFC following Kees's
> review. It drafted the code, tests, documentation, changelogs and
> cover letter and ran the checks above.
>
> [1] https://lore.kernel.org/netdev/1797527797.ba561d51f620b906@kernel.org=
/
> [2] https://github.com/KSPP/linux/issues/140
> [3] https://sashiko.dev/#/patchset/20261217171114.1457818-1-christian.sag=
stetter%40gmail.com
> [4] https://lore.kernel.org/netdev/20261217171114.1457818-1-christian.sag=
stetter@gmail.com/
>
> Christian Sagstetter (5):
>   net: skbuff: Check the linear length in skb_pull_data()
>   net: skbuff: Add typed helpers to peek and pull linear objects
>   net: test: Check typed skb access at the linear data boundary
>   NFC: nci: Use skb_peek_linear_obj() for notification headers
>   Bluetooth: hci_core: Use skb_pull_linear_obj() for data headers
>
>  include/linux/skbuff.h   | 30 +++++++++++++++++++++++++
>  net/bluetooth/hci_core.c |  6 ++---
>  net/core/net_test.c      | 47 ++++++++++++++++++++++++++++++++++++++++
>  net/core/skbuff.c        | 12 +++++-----
>  net/nfc/nci/ntf.c        | 20 +++++++----------
>  5 files changed, 94 insertions(+), 21 deletions(-)
>
> base-commit: db491aea7cb921dce7a66e8442d50840eca041c9
> --
> 2.53.0

Looks like there is already something similar sent as an RFC.

--=20
Luiz Augusto von Dentz
