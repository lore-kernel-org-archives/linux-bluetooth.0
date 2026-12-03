Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796323141;
	b=C+eb9zbmTbhTC1glmLBdfZKqasKotkKp+1qcsCLU7XaQXn9+VtfCpBUfGBPFsSwsRbDF
	 4MevyAa6/wta2svMz22qI5vWMOWUyqAkArfL9ADP4LwZPKAGcp8K4O3ipV05+ZUPzOzYM
	 k2SbfXcIgrWyDvfiUu4iBzombhZmcgMhTOmfj+b+lL/x301Lpf+NtDT1iMxbrk9SonQDM
	 YUCpaWRQqhpnRpupwtu8Ws0s5QC1r2moAOjNauv6mjo7EVOjdG2j/UM0KpH/Ka05amszS
	 2YGWVCwXDF/3Vs9yynbIioX1xJzqdTeTh1NFLUfmOhbTLjK+xxHMeh/uHJVqfZlxyQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=APelVCz3tTgDmBFNuxStnpdrWJtoz3IpTaNmhFJJRn8=;
	b=T5TJPQmi2b8VyMQcUDPSEmPnyWV1bJP7Zuw/VZkS9lyYVNQYjrCpfCMGiTeCLy4nglz7
	 9Clpf723q0A2yfqXWrLa1zcrtuudv5iy4pYHQiTbT37n19p0RTpmlkUi8LA+Lhkex9jRc
	 /VLQvOPF4k5XNz5qgKY9LcINnHVR1la2NfasHbe8eNuanbHPu+5v9ysFrkT1y6T27u83+
	 MUWANAC85JHV3ABd7XeSgXVYnmXUwZ10p27OOhuOjHyPdiF+jBUuDPIvIjJEwdjT0zhyH
	 fEgAKHfj+p0nSn1QCxOwmD6umXwfJydZtTXaRrueKRneQJe9zPAv5EajavNk+TmJZxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MXotNy4V;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3E3B606A322
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 18:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3E3B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MXotNy4V
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b4f4095a7aso1121567b3.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 10:39:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796323140; cv=none;
        d=google.com; s=arc-20260327;
        b=JxHmgTffNVx2YdDdoVF4yInlqEbLqDuaDS9aX11xpo+iOG8dxSMUFXO/RuUuGbHt8r
         2tCvKiSTnKyKYTiJelvf4Qz4rsKGPh5X8fPEx5fRNp+A3z3h7twSgjjhTgEF3utpynrG
         NFPxXtTGTnz2OF1cQUdERLkgNrXsdDHdz85eHdqgMoU3htyxnlrg/9DzP3d1FaeG5J9V
         NkAY208YlBizjDa163Wm4BmLpEKWWQ1QBAHsLy5FwioyWcvJBhXZ98/VC8lfpNcyhfWz
         XG0PjKfkn5t5qwbCVeKHRaNqUluLNqwaRXTgn8PUmUWzcjez+EgtE8cT++FwzaGy50gr
         dpnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=APelVCz3tTgDmBFNuxStnpdrWJtoz3IpTaNmhFJJRn8=;
        fh=LUWgbrUuhMtahyXO6QT454ErJE9yEFx36d0SI3GxXhQ=;
        b=Zbus2Lu5HuZUo+RRok+ydR0Y/XyIeSdUIIn72uKH/15HksUxIT5Fn+ImSDWPGI6Dka
         Gy60tcaCRR6AYqUjFfcO9/REx1kGMnoSelH1fARlh/t3alSP88nBGzk5mWGX8P42Y2vU
         sbhEp9D9xjPmVriuN25BgpX6QpuG9FV7WJ6AYADX2VuVIm0EXeUMb3mgRRq6bL77OrJA
         jxr+PcDLi3tkSbAojPHfiYVjMLH73G09eJ+qV+cXRCzqDUXVQqeBfyhlauKBNq1NANSw
         hIqqwl+wSyOral/wW/+coGQDPMrJqCDqN0XOw4MAmFI9ONDsEhybcrkKP9unxLzrCq9N
         nQHg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796323140; x=1796927940; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=APelVCz3tTgDmBFNuxStnpdrWJtoz3IpTaNmhFJJRn8=;
        b=MXotNy4V/jx0xcabvF7Fo4WiVKdwLqvwG51pYmF6qCFYMdQe5LjUngCuSU+T5CKDQy
         PeldSlLWQ7e0/WYvtMiSuGuiazmyvhvv5jsK0qjD+6pchdj4LlHR1O5+zuOXXsKUpbeq
         6NOjcBLwowUup9cugbn/LZSuUY/1vSQd3uNU/MvQZWvyGoV74hTsk32IcrZ0W3zeaVZQ
         gAPQFU98pMVefRrTBaRr6r1JQMutaG5nZRmoZiII+vhneew9obWO/T/lkP72H90RONBM
         4gWIKT6yIYaOVTtU4NyFeMvOmED6lXxSK2MNuD8aVmoe604gyr7nzvagsKfQDXIcbP4h
         ojiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796323140; x=1796927940;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=APelVCz3tTgDmBFNuxStnpdrWJtoz3IpTaNmhFJJRn8=;
        b=PBV/Ww0P9fxoeAUE+wkGqyH9MSMCqwXITjV9k5GZeK6yFL9Ibsuc5EWZvJyzHmW9mp
         qBAsyZSL9lV0gCJaJskcC4uJmpzZa4H9h/EVgLP/LCKWSRZPlBkrEDKqI6B/aIdM4iAp
         rOgODEgYDRU9cI/frLGn6NXR6iEEKxaA8PLVSg8qL6ObajeCEKUDUFCBPNyFhPInN3fT
         JwYkKFJyLz3H9MIXTgP1RP5T5ZQzEma5LmgIHsf5WQGMWKQAZQzkF1OztLClvKr2Ip+V
         OWx/Om+heL5boxLhig0gWOECIXyr0cgUsVg9c+rdCgM62wHiI1oyi1hY8DJzPx5HNpce
         N6Iw==
X-Gm-Message-State: APuU4Z/RDKawNkc+VQHYO7pe81O+zX0B03tybxxu3gbSv8fGgfSGiRWH
	hbJ5oluvvdStu6EFhsj0xARMjzYbEllls5htNA4PRGRFhSA7mGQqsraNOMQGaOUzHZ2OpbGB96o
	kyQMrNLphwuxoaJlnEAbl4aW/drSyAVk=
X-Gm-Gg: AZFdTZcv3EeBZnzBD2jXEEQXscGySyDNAa7cTJpNJVMyIQYLlxMXoPDzHegqrOLCgES
	SGgWWjdyKqGlX588hhjLPKtcXECgoQiyIuDlSmGrpxvJGXszhhR350FduLfAbb9jpNH9PbeZ0/K
	9ANjzjiXJlvrZCkGBIjWLHaS7CI1ZIMNDQdPoHbw1iYXv+aJeOWWW5PY/jzsl9oEUpUexsLNTEf
	0rnS8KnKLCjXsQGnAdyD6iEwk2OpTT3eu8/It1ierNVxVqw/UuRQLNdy2FE01UyCucScxG92HNC
	Qwy7Z9MACB5UF6ksKYSoUxSbEJMYivDkl0A4YdMoEu7szKCpFTzxcpgYbtodM2AfA+epndIWSdH
	KoCXAfFB/uzvtYUJqcHq9mDW3u661dj8TOI76kvZjWL90mafL6hsHhyUwoxMJGe/Y9hb+lKoGlw
	eGuYBE/VzBPFbX9bjQQWfcZnH69m0Md0uWhNq3v4s67W9O9GGUEvVu/siHs/pWVOS1V/Vrutr2D
	VSYPm/s
X-Received: by 2002:a05:690c:93:b0:8b3:3956:6f9a with SMTP id
 00721157ae682-8b5205495e2mr217903287b3.52.1796323139702; Thu, 03 Dec 2026
 10:38:59 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261113030556.75484-1-cochcoder@proton.me> <4278a9caf4dc8e949092452c141a5be465ec77e1.1794550328.git.github.filter194@slmail.me>
 <4278a9caf4dc8e949092452c141a5be465ec77e1.1794617024.git.github.filter194@slmail.me>
 <9d9d37680044266dbd1d6919b08564026afcd87d.1795528595.git.github.filter194@slmail.me>
 <6aff9cb5ebb1f1512734d5ecdac876a2cc0c86bc.1795650070.git.github.filter194@slmail.me>
 <6aff9cb5ebb1f1512734d5ecdac876a2cc0c86bc.1795807576.git.github.filter194@slmail.me>
 <20261201022855.1483888-1-cochcoder@proton.me> <20261203183345.111691-1-cochcoder@proton.me>
In-Reply-To: <20261203183345.111691-1-cochcoder@proton.me>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Thu, 3 Dec 2026 13:38:47 -0500
X-Gm-Features: Aa3M54p-W8RqtTGXagp3F0JjaTlelETMaw1uuOQYDe1JrGAbnRNnuMOoeutKox8
Message-ID: <CABBYNZ+F7MKR2ZKePww=iRCgk92m37QwYWFRyJFRfx0b+KOAeQ@mail.gmail.com>
Subject: Re: [PATCH v17] Bluetooth: L2CAP: Restrict LE credits to connected CoCs
To: Kyle Pepper <cochcoder@proton.me>
Cc: linux-bluetooth@vger.kernel.org, marcel@holtmann.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Kyle,

On Thu, Dec 3, 2026 at 1:34=E2=80=AFPM Kyle Pepper <cochcoder@proton.me> wr=
ote:
>
> Only established LE credit-based channels can use a credit indication.
> Check the channel state and mode under the channel lock before checking
> for credit overflow, adding credits, or resuming transmission. Ignore
> credits for other channels instead of acting on them or saving them.
>
> AI assistance: gpt-6.2-sol
>
> Fixes: fad5fc89594d ("Bluetooth: Add LE flow control discipline")
> Signed-off-by: Kyle Pepper <cochcoder@proton.me>
> ---
> Changes in v17:
> - Keep the state/mode guard as a standalone patch.
> - Drop v16 patch 2/2. Do not add security-confirmation work or change
>   security completion.
> - Rebase onto bluetooth-next at 738af1958d2e.


In case you didn't realize it yet, I've sent a v17 with the changes
myself and changes to l2cap-tester adding test to cover the interation
of BT_SECURITY with credit updates.

> Validation: exact-base replay and warning-free GCC W=3D1 compilation of
> l2cap_core.o passed. Strict CheckPatch passed with the commit lookup
> and sign-off checks excluded for the unsigned archive-based review.
> No runtime testing.
>
> v16:
> https://lore.kernel.org/linux-bluetooth/20261201022855.1483888-1-cochcode=
r@proton.me/
>
>  net/bluetooth/l2cap_core.c | 5 +++++
>  1 file changed, 5 insertions(+)
>
> diff --git a/net/bluetooth/l2cap_core.c b/net/bluetooth/l2cap_core.c
> --- a/net/bluetooth/l2cap_core.c
> +++ b/net/bluetooth/l2cap_core.c
> @@ -5572,6 +5572,11 @@ static inline int l2cap_le_credits(struct l2cap_co=
nn *conn,
>
>         l2cap_chan_lock(chan);
>
> +       if (chan->state !=3D BT_CONNECTED ||
> +           (chan->mode !=3D L2CAP_MODE_LE_FLOWCTL &&
> +            chan->mode !=3D L2CAP_MODE_EXT_FLOWCTL))
> +               goto unlock;
> +
>         max_credits =3D LE_FLOWCTL_MAX_CREDITS - chan->tx_credits;
>         if (credits > max_credits) {
>                 BT_ERR("LE credits overflow");
>


--=20
Luiz Augusto von Dentz
