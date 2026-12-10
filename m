Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796923544;
	b=0X3timHvLCWhMyCAxwBVvvZnOEqs5FYvfq4/s9/Nl+gQ9frTLg3+MXD3XYTD8GInpwcB
	 i+bczMvxPetigKzxyp018yanupvssDJqVdzsKcKFP4PmRPMGW1KY9fD6PJazw0r5byhoD
	 D16j2wDcZIUfSB2NDP4sFwySRwgsF55MQFcM+IcRbIm50bM6olYaJqgEJJnfsrhbH2S0l
	 Rik2+5gtqC6xew1y7beU6CgqjcM9Uspok7ulaaxEUPlYTawZ60WNdfTo2f4Bu6jnSXtHB
	 XlktZImlQ5iqlpTKHCf4IFVf8AXxR4IFPJ7iPQ6E5OP2MtWP0gxLAb8cIJySvNDVqdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=4EWxQ7+B4Q69awDxOW8UjvK8VN3b/rh/2MPZL3xqxjs=;
	b=oYEf8/Qa+KqWMTRUoUfqTR6Lf7aNx2evpZ563RZh8sfmqkPejGt1MyrZiRdRDAjeOPrd
	 ib6uc0ZWl/L7QpRGnhkVYbW8rjM0mBQyWIesqpYeS0Bnu/aswGbEVdg+jFKdJCNE61Y+M
	 H07Zp0HBFaX7F7k/qzFHjqPwTfhTBobSYXtIZMvfJRFoRJsXFtr7FOKlpAl2aqUaz2BRF
	 dfm0T7dvrgepjSuXPcJtuRhQ//P9SNCxCM18FoJom/zYez3gkQ5xzaAAcCdJvq6N7/DON
	 +5wSKJ97nl4uDyXxV0zZyYo40u8V1vigiGX1TuOW8pb7EnKHw2ml278B90FPkHR00mQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="L/fhYJM/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1FD2606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 17:25:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1FD2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L/fhYJM/
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b4d26094beso6827b3.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 09:25:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796923543; cv=none;
        d=google.com; s=arc-20260327;
        b=czTIdWiw0hvXNPZj6LJE8vp/RsH7H6L57s3UfqhiwR3SobV56R7wipjJylJ3RTBn7T
         X9bdrfRVt8J+bR1jYPUeT5Xl3ZwosbPfhCn8bsFgFEjvfE+W4zeVQ4pi+/x1F/+y8MnU
         YlvKyZ/FgY8BsVpY4pdTqfTaISu49NYx9XD/CaJrZVFUnb+82FLQO58dOaukwwtkfleh
         U0ABx59hQXrqwjZQn/OOxb/y8RO8OxZuuv608oeRAIz7wXL7NMFVouWuwTL30X2C9BXF
         oFiD+XpwSPSrCuetgGhDkjGhbnO1wfXVq2iInniVjt49TWPGyRUIIGof5lQvDtsuFEzg
         iO7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4EWxQ7+B4Q69awDxOW8UjvK8VN3b/rh/2MPZL3xqxjs=;
        fh=UA/cNErwqknDfefZj80dwpXzGaUZl6eKpR9TO5+4Joc=;
        b=cPHOByDP0NVxLzKfW3Cp5fUuakS8Wb7lDKgOy/Gx6qiGeHU37t3W0NVATSCn87nR7r
         1XD68Tptkho+82jONJ3Gu4Yr1z8kH/wkRDfMmXiztga8l0DtduHc6rznFCsJIVQjOyKz
         mKswdVuZ1ZKT13ouMlaZEwypsTvh037Gsprxs/Y6Z29JEKfCpcE0wnrV0IOkZ6j11Lri
         WjEyJhnf9TgHaJlqtWPhpDoifEp3W8R2aGnmLI7AZBpzoUZeS5Z9OEH2bWST9qbjsZBr
         Y/ZmEfSUYn9qxqkR3op51ei+MKzJn/kRaCMYrqxIkO9qbra72khKNKAe2Ju2WW/AxmMP
         p0fQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796923543; x=1797528343; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4EWxQ7+B4Q69awDxOW8UjvK8VN3b/rh/2MPZL3xqxjs=;
        b=L/fhYJM/243LH5fyd7BIUkxWoG9po+CFtDsTUv5QKkLg+nauqXKqy/IY9FBc3f6ika
         in++nWrh8RoO34MahKPbSaG/SmAQsUpRrTfAVberjYX3Msva//Ecr27yaWE1LZs3J1R/
         HUDQHBniJieBEqNdqNH5qhlBZ84Y4ghE9b/vPL4HAvkp+tCBoATJ1CsvKZmkgKLh7swa
         yj5ZFmk/kA34LWbF0VEsXvFhpwYiOyGqt/ENn3Jo/MnYgCfVYgGv+FxMjRD8eHWOZpSC
         qUy1lWwQnQCJ+z1204Rm8TrLe2pR+0pPDWwiC234j5WMC/nu3v42zX9hopjwN9zIUAAd
         d6Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796923543; x=1797528343;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4EWxQ7+B4Q69awDxOW8UjvK8VN3b/rh/2MPZL3xqxjs=;
        b=JmHeaYoLxkDXw1NXDpLpyQeY0xVfpBblH+eDfCbD4vac29NPb3B6w9/BEEGwCI4hrK
         M3OuVs7fHpxHgitBgLTJ6McANnF9q31G0Le+o34IpZrs0jEq/Odapml0ICuurEf4s/Sk
         HijwzV0lAGbVg4MGDoZFoIdlNXzBFOK+UcjkmQlT4u0locDiXcmQjQIyVFMXeVQXuV22
         ZPHJqfiarggENlzf6r55QHgvRapf3W9VY11T4n22wYGZ2ADcneCwhhfBxNAX2R9fXg6L
         EA+7yvCY4GIGUac314wC3fDkUU97qJJ4sfuaT5tV58vGz8q0wTR0Hub5/xKkDqM+Kksj
         oZtw==
X-Gm-Message-State: APuU4Z8YiK+GoDVdgB85g7Xf/vt2bmpyBaq9NffF7iAWOvTNNv8ku3Nl
	kcrMEDXNXqNy39HIlpKlDuAVX2CnHpIb561eekHpTfIeZprXnyJ5MKREESvkJ3GO2czgseBu0HH
	e6aaiYYaf3/q5V4VFqwknspm/oHQFJiM=
X-Gm-Gg: AZFdTZfrd6xpSjoMhe8bjG1kOjl8/Y9B8nKFUdWgqZIrC5dhKPfoQdhNOMLOynyEcnU
	CHZPth1ytvvb6FOUBs59dFub8+x3iTmh1ml3FH0xHdEU04K8R001oFoDsGefJkj/ldMP4QD9oKd
	l5HIo9yKIr7S7kzio9/JUhAoXqu1XGKzepON6l7mVgNhy3y30NMuU91S9sEJxY7j2iUJ8B74T8E
	hLTL3ch/auOXXwjOSJvCx92nTHPwhBZSam8mN5Iyuy0imSfYNB1aNGs0Q6Zn/vzxKOgtMBFQOIh
	TKHGeGQQC4NyyCvqNfX/nvSpPOioLcZaha93Bf+VelS1sZZc8jvM6tvFU5+lfCBiC8QMg005/AG
	aG6YyynDLy8zrlFKmlQciIYshtn4kPi37wz+jVmY1pr1wXOnGntIAhIWMqBfJU3YueoF9tQkEJz
	vfaspi55mQ8rWrpDYV62gWbg6JXckxYDEtJ9+ZgAg3wKFHoyR28dKXn8OuEQfr
X-Received: by 2002:a05:690c:60c3:b0:8b3:5f41:3c1e with SMTP id
 00721157ae682-8b735aa5e98mr32842077b3.15.1796923542618; Thu, 10 Dec 2026
 09:25:42 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210114038.698339-1-simon.mikuda@streamunlimited.com>
In-Reply-To: <20261210114038.698339-1-simon.mikuda@streamunlimited.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Thu, 10 Dec 2026 12:25:30 -0500
X-Gm-Features: Aa3M54oczvmEfx2sar4VRl94XHfK9-_t_rd0AJSsu7XK9-lwU5hQ67fuwtvzKbc
Message-ID: <CABBYNZJ5OVrg6b1Q7PHxiA6xSg9s4GhZQoHeUH-UjhG3c3zO2A@mail.gmail.com>
Subject: Re: [PATCH RESEND] Bluetooth: SMP: Pair without bonding when not bondable
To: Simon Mikuda <simon.mikuda@streamunlimited.com>
Cc: linux-bluetooth@vger.kernel.org, Marcel Holtmann <marcel@holtmann.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Simon,

On Thu, Dec 10, 2026 at 6:40=E2=80=AFAM Simon Mikuda
<simon.mikuda@streamunlimited.com> wrote:
>
> With HCI_BONDABLE cleared, a Pairing Request or Security Request that
> asks for bonding is rejected with Pairing Not Supported. A device in
> non-bondable mode should pair without bonding instead: answer with the
> bonding flag cleared and keep no keys.
>
> PTS test CAP/CL/ADV/BV-01-C fails on the rejection.
>
> Mask SMP_AUTH_BONDING out of the requested authentication, as SMP did
> before b3c6410b8c75.
>
> Fixes: b3c6410b8c75 ("Bluteooth: Reject SMP bonding if HCI_PAIRABLE is no=
t set")
> Signed-off-by: Simon Mikuda <simon.mikuda@streamunlimited.com>
> ---
>  net/bluetooth/smp.c | 10 ++++------
>  1 file changed, 4 insertions(+), 6 deletions(-)
>
> diff --git a/net/bluetooth/smp.c b/net/bluetooth/smp.c
> index 3d914da84d6f..970f7ca8c0c8 100644
> --- a/net/bluetooth/smp.c
> +++ b/net/bluetooth/smp.c
> @@ -1746,9 +1746,8 @@ static u8 smp_cmd_pairing_req(struct l2cap_conn *co=
nn, struct sk_buff *skb)
>         /* We didn't start the pairing, so match remote */
>         auth =3D req->auth_req & AUTH_REQ_MASK(hdev);
>
> -       if (!hci_dev_test_flag(hdev, HCI_BONDABLE) &&
> -           (auth & SMP_AUTH_BONDING))
> -               return SMP_PAIRING_NOTSUPP;
> +       if (!hci_dev_test_flag(hdev, HCI_BONDABLE))
> +               auth &=3D ~SMP_AUTH_BONDING;
>
>         if (hci_dev_test_flag(hdev, HCI_SC_ONLY) && !(auth & SMP_AUTH_SC)=
)
>                 return SMP_AUTH_REQUIREMENTS;
> @@ -2357,9 +2356,8 @@ static u8 smp_cmd_security_req(struct l2cap_conn *c=
onn, struct sk_buff *skb)
>         if (!smp)
>                 return SMP_UNSPECIFIED;
>
> -       if (!hci_dev_test_flag(hdev, HCI_BONDABLE) &&
> -           (auth & SMP_AUTH_BONDING))
> -               return SMP_PAIRING_NOTSUPP;
> +       if (!hci_dev_test_flag(hdev, HCI_BONDABLE))
> +               auth &=3D ~SMP_AUTH_BONDING;
>
>         skb_pull(skb, sizeof(*rp));
>
>
> base-commit: b8897792d795f804fd2ae4ebda050aa26ea99485
> --
> 2.43.0

Sashiko flagged some problems here:

https://sashiko.dev/#/patchset/20261210114038.698339-1-simon.mikuda%40strea=
munlimited.com

If we are not bonding, we probably shouldn't distribute keys either.
However, that breaks things like privacy if it is enabled on either
side. We need to understand if the test really intends this, otherwise
the device object is left at bluetoothd, which probably won't work a
second time since the IRK will not be distributed.

--=20
Luiz Augusto von Dentz
