Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796315498;
	b=uSYDeY9vO+dGZAQXFhA9bAZWooVHW3G0zEyQwgbEHY1kvvLAkJaEhYoB92uQDbU+4huC
	 PP12Vm+OAVoHxbFMWFsgQ4BoYyhxhgWM2Snyx8LAQACLouQgeWKT6qIarQNZqyV5xV3dJ
	 I8LwJco1yk74Ok9U+7I7O6vjzqAFnSqkUaZy0QhKrRA3xfA8krJArJtxNEUgKHkx0i7lg
	 JBz35Y24qnvTdH6XNVChEixktvrN1lhSXvoE5cIdlllqadVoyth6AV29fFhntGaAkau2y
	 9zSCs33Bg8RU49Mmic0lrC3598ixa4H1YKoemAnYLkELjQTaDUClSVTPAtw33ftpAtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=gF4haY2GV+6iufz9STfQlAOSsDHLAw5pEZUtWv1sJoE=;
	b=0rmVCZeAFji9OQxxnwCMLWLACJeiHdYKtajrmYYKTyRupGyqz8nc2vjSxtJzp/sHnQW3
	 FHorQplpMbk8LmQEQB6TDRyElIcZnXVlid10XtGlKfvy+b20DgcOjG4kvjhjgi6m/jMrn
	 xdk2SKUnXQOtYPD1cIW93VJeXF3tTpZ/RDlnbXb6aK0PnaclovTYwMHtGpQGl1xE3a9oC
	 Rxzgjq4OYJi9/dTykT11+zLPZK9A4r7tvZqPuIEzYn+KMsouAz8L/gAhOy3VsIMe1S518
	 mVrnY5f74cjXmffC20RWplg0TnL1dYk+iRTbYZZTrr28jA+npFiuAFLcbc7lT6fEHoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yL8lyFpp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B292606A684
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 16:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B292606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yL8lyFpp
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4ea3c5afaso105100947b3.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 08:31:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796315497; cv=none;
        d=google.com; s=arc-20260327;
        b=cu8w+FJJGuRF7ypx4ChrAB8ZpRQuAumhZttt/kB3Cumen7d1niDjsU2q2cIM1rxhdR
         r49Gt8GvQmUBVvmXx2I6NU21/SJbg2m4cKhr/hdRn64IwV/+0Ng3eFYHGcNK82tTpkcL
         HrXYmL+pYKYekvnXiOWLr4PtbhDGF/ukAzr2QMQueJnM5fEi7xDkFr7vZg0OOl8RkPNR
         uLI6Mj5dWEDhIEmqtnVwUqJ6nirIS3PZja322MIia2NUOq1L6uYzSawYK5vVVoUuTV0z
         reF6+os3aMlb572cbN20XCIDrRADeWvRYwONI764E12N7Ofx77YxV27rQxu8Dkc4IV2l
         KbRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gF4haY2GV+6iufz9STfQlAOSsDHLAw5pEZUtWv1sJoE=;
        fh=+T8Y8ZHG2OUsRPXwrVnrxrGFR7Tl3/s1FpOtRRh+YLo=;
        b=e9JhzB/r9h4QGl4sqCvu0PW4Hoj/sjHOZhJ15W4dsrnlGiOhQ2qGDjNC7mhieQr9kI
         R2+JNGVnADZAZ0qj0ZKcwvHRTR2RvaXQrJLuoabVGnyUxSXUZbtSJwaNcnnNO2388aK4
         h2dGI/aimubWNnt8vkSRY0mYDNl+HyekPBPht1XbwdplT+Ej3RmohyX+tCeY7OZTFecs
         8LEO8wMt9lZ6nslOgzp4oTu9eSOeWtvyxYiebQLbd1yyXxBmJOI16sAROgh+XJ7H67sz
         A9gJH3nOyPPDctQLnNl9Avi/GfEN0hr0JcC/UdrrIN2hEfCAvaWJND4A3L1TFGhJG9he
         xrDQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796315497; x=1796920297; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gF4haY2GV+6iufz9STfQlAOSsDHLAw5pEZUtWv1sJoE=;
        b=yL8lyFpppxKcTAivZbsn7sQiY8npgPaA8pjt/EDUn6c9u2az4UeGyWZp2cPnqNaWAN
         KH5glWMHJSxVXlmSprRvtHEunKtRGSFScLfD+4CQM1plV1HZ3gRDqTgzFiFvSWA5qR4+
         uNjv/wFISFwWXi8tdEvEHia83LE3bhyDxUK2zokJ1mkBVh3g7GEEgP7dmu54x5l4MPpB
         2mscAIu8UDxEdMj0p22q3CV/83mPzdwqlERCkE4taaW3GqZvvOW9b+6zLBQeCziOM4hB
         oMFO+5PY2wmY5AdAriiathw5N1rVUdTzp6qFw6B6HgP9v4gKsS57wGdhhZoOQZPj3Vtl
         LK4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315497; x=1796920297;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gF4haY2GV+6iufz9STfQlAOSsDHLAw5pEZUtWv1sJoE=;
        b=CKvFb/u1wOEBmQVAE0vfUP4683nOgX/MUo3PtTHh5g/gZWf0fkqKgiaSV8+A6Hy6oo
         jjT/7H1gTzzTv6Y0vCPrSQqAcUwZXl84T2BoCjacfq75xAXMuohTnsp0fviHjeOBpwj1
         FLWRvfjKVBGmL4+Hbn9+2UUHXG2XSl/5XM8Npxs1yIOF/wTNM+epW2BvhJjT7d6jzQrh
         UuCeGrKsKKnapDARYd8ekc9vPKk82SoUKWuZ9KUzSJd6VHG3wt26E8qy/5duLdLYaowY
         d2YaQg5D0xZ5v8YHLJYnYvGgcPImLSaBaOsEHlKkRHnxx3CLhiwfB2syDaY6ldfIlpMX
         ISvA==
X-Gm-Message-State: APuU4Z+RyXdW36NxjzW41CkMzNz38xYE1KY7ss+A9DF4NBDSDQqlmt/S
	2xTvoxYNFjDEO9g/AuvIgiNta8elCEvzUqM366IN9fZmUSYk2U/HZ7Kq9fAL8shwcqJG4IMr2BN
	mzIcfciNQK3sh7LhcjzQqaH9TJCaE/PA=
X-Gm-Gg: AZFdTZe7SXXZrERANayAPQgfiRYZquCL5R9s86XJ0J2vgyqEE6MbV/8ngnZHdIXBfJp
	bMqqsqSQo6anfuOFfDnDG7eE1uFlf+IhLtrIPJPIE1Lr22QRzBA7QDBOV0S/B//x3iWGdvi1zKP
	vUphhfNMPfgovhtreL0k+WTn0ysyQat3CK2q2szwgPDTl1/ZJLU40bBzEij0u36FY1Vx+d//HuA
	8Mklp1ojcDc1hp3U4NJVBsoajmgccD8wNK3MV9XljPVzKna9CgcZESTVVTQxiRm2LMq3PEs9lHb
	ua6UhcdOLn3mMAltRRasu2htGe1a8ZGZVzUQ//lDdTTmQ5AOWZAArFcyKAhqEJYZpdkIW1jcRgf
	8gHC9L88mRhYAe1cRmDVWjvPcAcVJi1oJnqmUsViomyHVRUC4Cj3xi00FXmgWeqb93wwznS1qdD
	Gux/WWO2tHU7JDGgef7XXT7nEf4OkQjlSDzbK1M2zCUYIYUXIuTPD0wtrN
X-Received: by 2002:a05:690c:c9d:b0:8b3:25ea:62c9 with SMTP id
 00721157ae682-8b520506d59mr182680017b3.90.1796315497069; Thu, 03 Dec 2026
 08:31:37 -0800 (PST)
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
 <20261201022855.1483888-1-cochcoder@proton.me> <cc_eWVb52IQdXnxLLU41pTakc_Ai3MNl5GojHicsQXByqbzydkq3UIXxF1eGFyUCwYhqeLWwit5ZhvZoWkRNfh5EvN-RSR6QSMuus1jM7e4=@proton.me>
In-Reply-To: <cc_eWVb52IQdXnxLLU41pTakc_Ai3MNl5GojHicsQXByqbzydkq3UIXxF1eGFyUCwYhqeLWwit5ZhvZoWkRNfh5EvN-RSR6QSMuus1jM7e4=@proton.me>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Thu, 3 Dec 2026 11:31:25 -0500
X-Gm-Features: Aa3M54rbsRAjXjUOIZxUKQuJynMvDWB0c-lNhYLQNeBI7g3aCYzqD-XM7WeyVz0
Message-ID: <CABBYNZLbuKitjp7wbPAkQydrq8AprT2Cw=GYho608Kpo+W9FYw@mail.gmail.com>
Subject: Re: [PATCH v16 1/2] Bluetooth: L2CAP: Restrict LE credits to
 connected CoCs
To: cochcoder <cochcoder@proton.me>
Cc: linux-bluetooth@vger.kernel.org, marcel@holtmann.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Thu, Dec 3, 2026 at 11:23=E2=80=AFAM cochcoder <cochcoder@proton.me> wro=
te:
>
> Hi Luiz,
>
> Before I continue down the path of repeatedly trying
> to fix the security issues Sashiko finds. Is there anything
> you have a issue with how this patch series implements
> the changes? I'd love to hear your feedback.

I think I already commented that adding a work for security cfm is
going in the wrong direction, the premise that the credit update while
anything is pending is wrong, we shall only process credits if the
channel is established/BT_CONNECTED.

> Thanks,
> Kyle
>
>
>
>
> -------- Original Message --------
> On Monday, 11/30/26 at 21:29 Kyle Pepper <cochcoder@proton.me> wrote:
> Do not let credit indications change fixed channels or complete pending
> connection setup. Validate the channel state and mode before accounting
> credits, checking overflow or invoking its resume callback.
>
> AI assistance: Codex prepared this attribution revision and assisted
> with validation and commit text. Earlier revisions disclosed LLM
> assistance for the credit-state guard.
>
> Fixes: fad5fc89594d ("Bluetooth: Add LE flow control discipline")
> Signed-off-by: Kyle Pepper <cochcoder@proton.me>
> ---
> Local v16 validation (unsigned review only):
> - GCC/Clang ASan/UBSan: 172 expected outcomes, including
>   50 mutation controls.
> - GCC/Clang/ECRED-off W=3D1 objects and sparse pass.
> - Smatch retains two inherited diagnostics.
> - KASAN: focused 16/16; full 137/142, with all five failures
>   matching the preserved v14 baseline and no kernel alerts.
> - Strict KCSAN: 16/16 focused on the initial two images. First full
>   run panicked in move_linked_works / queue_work_on. The control
>   panicked in process_one_work / queue_work_on.
>   The second control passed 16/16 focused; its full run
>   panicked in skb_queue_tail / vhci_poll [hci_vhci].
> The sanitizer guests use separate test-only workqueue changes.
> No v16 remote CI, hardware or PTS result is claimed.
>
> Changes in v16:
> - Return EBUSY from BT_SECURITY until a latched SMP result, queued
>   confirmation or link requirement restore has been dispatched.
> - Return a deferred ECRED rejection from BT_SECURITY completion and
>   consume teardown's duplicate socket error.
> - Answer the whole deferred ECRED batch when the peer disconnects one
>   child, so an accepted sibling is not left without a response.
> - Count accepted-but-unanswered children when rejecting a reused ECRED
>   identifier.
> - Wrap validation notes to fix the v15 GitLint B1 failures in PR1250.
>   https://github.com/bluez/bluetooth-next/pull/1250
> - Rebase onto current bluetooth-next, preserving upstream ECRED
>   key-size validation and the MPS-adjustment removal.
>
> Previous v15: https://lore.kernel.org/linux-bluetooth/6aff9cb5ebb1f151273=
4d5ecdac876a2cc0c86bc.1795807576.git.github.filter194@slmail.me/
>
>  net/bluetooth/l2cap_core.c | 5 +++++
>  1 file changed, 5 insertions(+)
>
> diff --git a/net/bluetooth/l2cap_core.c b/net/bluetooth/l2cap_core.c
> index b8c85c478..6ee19d98f 100644
> --- a/net/bluetooth/l2cap_core.c
> +++ b/net/bluetooth/l2cap_core.c
> @@ -5469,6 +5469,11 @@ static inline int l2cap_le_credits(struct l2cap_co=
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
> base-commit: e0e943a9dbcd7675652e2900d09e8595f28f724e
>
>


--=20
Luiz Augusto von Dentz
