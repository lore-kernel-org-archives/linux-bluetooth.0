Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796223273;
	b=t1BquUx4Y+r9t1Kd6MqnV5cTh0MRzxpl7XN5gJpmuyhtN7wqfTHm0sepW/1ptfT1TUbc
	 IU1IXjI3xhMVetChIIU2K8eL5Y0Gnr0p6CGzVmGnQEvLxZ4UmVe4wTdIxBoSx9aYyhLwn
	 qjy9yv2yAOmALe2yHz9Ly7RLH2fJOrem5wxdUHyzBcrudUfyGdFCvJ1T7CRO+c7A3Ho7l
	 E3FNolwhKs+/jiRcw31TQ4b2kB7nQ6B2NH3OkMyfgtMJvSgETyqQA649vrQQgyho4svFr
	 ZZPWF7US1UVXnVDLSs6cz6Pn1rdktHKfaCZbwxHgSu68PRaMAUUH2bKI6cOXFysPRNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=iGEPJPsZeDfnQLWpUwAWBboIon9r8KtODSU7Vf5SRg8=;
	b=5Vh7oF0lyh7Ucx1yElznceNiHBXZzUJ/iX/9XsGjF/+Jz9we6MjRVeKn6V+trg4IpFd4
	 2tlmwQyG0MmFKEprc00k48Oawx0c8cUMj0NZwzgiAu8hvyRh+9kUtdk+OTuqQt90SjSfZ
	 K4cg34fQjs4C7Pyp/Ws/1FfhehBhVtHdISfWZKYSN0bq0ea5YwnmraY4uv7fxD2oeOThk
	 vy1Xs+LtlsoxiwEQ3A6OPoFhrJRvjKTgwKC4b9gsQAxpYmyqbtXjeHNw7LdPASZj8czKf
	 hYuBQpp+LNFkFVjzAVqivtk6RPwc8LyXR3jh/N0dS8qIbFnQ3TMc9x6NDvNbl4xsyQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UiYpYAdI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7349606A68E
	for <linux-bluetooth@vger.kernel.org>; Wed,  2 Dec 2026 14:54:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7349606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UiYpYAdI
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-679aeeddc6bso13087448d50.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 02 Dec 2026 06:54:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796223272; cv=none;
        d=google.com; s=arc-20260327;
        b=him3O9De/pi6Zse4I7/8UpUrNuUiZOqnZjFsAlfkXcO7Tky+bAZjzRtiMx17Pukkoa
         IVNeMYL6H5XATEzMBlVPgTDrWa/PXFVbTx0xkd7ybvpaCRho239zHri6xGUgj8BfzmYR
         K2fOieNgbFwg+Ee9i08exlUATYVhBlXV/xh2tCkjpkMWf40bgPtvPKyfL38hZ9GKDQb+
         vO2YBfjCIJQCAL+ljbZtEhcRuYqefvo8sCILnCVHDZaEuGsM7wyfjseIoa63i+tJuNxc
         P3+KMxRfSgjhQ4FMUDra+T2w7S4Fmbl8oHLaLOzH8Z4/J+izMcJMTkbshhs0BpBO2X5D
         4Zzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iGEPJPsZeDfnQLWpUwAWBboIon9r8KtODSU7Vf5SRg8=;
        fh=kc5TcPwbtmAgYy0p6cYNmdWRet3Mr/mvpcm07F+9fs8=;
        b=YWDyNxn9045pLxUTDVq7RABRISMD49Rt4zGllRfSf6+5KJxtjnRUSpihj/LwKnMJkP
         GZm5dRh8YkdOct06bluM2+hfmEcZ1Un8zG1X6s3cTnNsSW3IyTIO8k5wRiBTDN90qOZF
         D88DqDpij3eIB8f2XbzaxDzWGabKfrMhu2nM5ewhPFzFMM8rR5uZ+teGpBkCssvkOGj8
         MUH8V7kJHzNJzMqfsuujTcYQEOwtn/AWFtKv6377kCXinH9bSfKnMtMaArf2UIHf1hzp
         6gehbAhUEp7UnjeJUF2YWL3R/Tjfl4CtR/wH7N7OYKZAAxVWthVDOpcsjbuVepQTjf7i
         yAiA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796223272; x=1796828072; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iGEPJPsZeDfnQLWpUwAWBboIon9r8KtODSU7Vf5SRg8=;
        b=UiYpYAdIu9ev8PuTtVEAOtPKaSdg+bvx0/IkAEfcdeRKKv7YgxL059ed5UD1zaXnro
         VAVMcsGA8WXtR1EdFG5j7BCRpQayJ1tDhceApNBGZaLgw7G3ZEHhGGolvmyW0fT3BDzn
         f628IcMbh2M+ZefVlIFRIVZWuJyk48VinTLs5dEoBmPP8nAdai5Osxty1a9WQPlhJp2m
         fae+8yZXZc14T8tZ57WUNe7kX8Ce6Okk6G+AFOMBfW8BqK5Uy5l1dCepm5jWTnIbLBm8
         +ISi4Y/kwghy5qgbBirugcOHU25O9oNEIQYlakaSXIpJbzoezyHbbmhb8I1KZnGrlR0n
         3FjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796223272; x=1796828072;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iGEPJPsZeDfnQLWpUwAWBboIon9r8KtODSU7Vf5SRg8=;
        b=e3s2wRkoEfmvP00SMN5NyLbbrPsvE5RSHTUZsAkeZ3CWDGpmvA6v+2I+XamW4OOPup
         dxG2k0sjoVi81suS+5/d07kfb3H3+m4I9pda+75IcBnphYJwyvOXckRg91XgzrS6u93D
         QMcj0oQqkuW11wf8ojaiDNjfwCvIYzT9WpJuxdqCjb8QFIqmHVl9+0IKPBgLpH4cXwmq
         XbVAKGJRgKAOJaGBPyFDB8QKAf3USMUqXoQ23St1cMnTAyKPygCNG0lR0bQOkHZ5ROHo
         qD9eneq5vPG6cg2vBn9Sa/X5f4UprvUdh70kImxin6YwRbiSWuM5AXIQe1ZmbOINKSGY
         33Xw==
X-Gm-Message-State: APuU4Z8+m3LdNN3tvIJ0HHPOqBGeWwPLGLT7e+MKaR0yK2BYrzSSfFL+
	RI/YFdJeO29E5enpW43lMhBroE6t8oy5x9jn51xcbYYFNnNe76HqTV1F4dep+qVsntAdToLNkxB
	PJ3oC493k+Zuw/sXWPrKt+BNWbqy9AIQ=
X-Gm-Gg: AZFdTZd/UbYeGRTExLf+Zb+1dGViQ2oEmHB7AvcSa1mrVxDjZhR18qo6Txi1qpEPdo7
	2D9jBT7K1crqyrS/3XR/RITkNrczuGv+ZwUvH0uUCwvuU4ZFAY6HbaIfFQ0cnFHd/Y8IdQrd45i
	VSX0Ab0NO96YcbWIHylmJj9GmaFsrbqjsLQN1NC4/GmJiX6wFlQrxNQs8FxjEjY9P/Ep5XmsDPW
	74qns3FDIcTztvexTXQwKI0c2TUQnNBODjNj8b2O2yevxxzGuX6oq9bibQSVMFCxzwRXu4nZwIy
	MlsunhB4hyPqhXMmBBl7n0ntACLS1YCtwO5TMvez876MKZGbdpV2mlGamunqKdqoVNgFcImJtsy
	hAFsJrNUloHKfKX8/V5CccizIQy5j+j6PnseTW7jNKawSJLAAYdOu3CSsnrzZs1Qr0JrNNR9eNX
	mONUVDmNE2XyujxNt0uUpVtgxhuy20S+n1OIJrOLqeW1JTy/3oCtV3SEbL
X-Received: by 2002:a05:690e:1918:b0:67d:e97e:323f with SMTP id
 956f58d0204a3-67df451a149mr16404006d50.102.1796223271614; Wed, 02 Dec 2026
 06:54:31 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202105538.974578-1-nithibert@gmail.com>
In-Reply-To: <20261202105538.974578-1-nithibert@gmail.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Wed, 2 Dec 2026 09:54:20 -0500
X-Gm-Features: Aa3M54pKFAwdnHXDxLY0rmMaMgBf2lav0c7cS198cBP3HZwXe7OXViwE11CnFIg
Message-ID: <CABBYNZLxADbWywxSr44dRKTb89tbbzUh-OspA2JufWEDWvmMLg@mail.gmail.com>
Subject: Re: [RESEND PATCH BlueZ v2] adapter/advertising: fix mgmt endian bug
To: Nicolas Thibert <nithibert@gmail.com>
Cc: linux-bluetooth@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Nicolas,

On Wed, Dec 2, 2026 at 5:55=E2=80=AFAM Nicolas Thibert <nithibert@gmail.com=
> wrote:
>
> Several places in adapter.c and advertising.c write a native-endian
> value directly into a __le16/__le32 field of an mgmt command struct,
> skipping the cpu_to_le16()/cpu_to_le32() conversion used everywhere
> else in this codebase for the same purpose. This is a no-op on
> little-endian hosts (where cpu_to_le16()/cpu_to_le32() are themselves
> no-ops), which is why it has gone unnoticed, but corrupts the value on
> big-endian hosts.
>
> Confirmed live on MIPS big-endian (OpenWrt/ath79): set_blocked_keys()
> sends key_count=3D2 (2 blocked keys), which the kernel's
> __le16_to_cpu() correctly interprets as 512 (0x0002 byte-swapped is
> 0x0200) since the wire bytes were never actually swapped to little-
> endian on the way out -- producing "expected 8706 bytes, got 36
> bytes" / "Failed to set blocked keys: Invalid Parameters" errors in
> dmesg/bluetoothd logs.
>
> add_advertising()'s cp->duration and refresh_extended_adv()'s
> cp.duration/cp.min_interval/cp.max_interval have the identical bug. It
> is inert with bluetoothctl's default (0) duration/interval values (0
> byte-swapped is still 0), but A/B tested live (patch removed vs.
> applied, bluetoothctl's advertise submenu "interval 100 100" set
> explicitly) confirms this is not just a theoretical correctness fix:
> with the bug present, the device stops being discoverable by a real
> BLE scanner the moment a non-default interval is requested, and
> becomes discoverable again immediately once patched. Any application
> that sets an explicit advertising interval or duration hits this.
>
> v2: use cpu_to_le16()/cpu_to_le32() instead of htobs()/htobl(), as
> requested by Luiz. Retested live on the same MIPS big-endian board
> (blocked keys + explicit advertising interval): behaves identically
> to the v1 fix, no regressions.
> ---
> Resend: v2 passed the CI but the CI pull request was closed after two
> weeks without the series being applied. Rebased on current master, no
> change since v2.
>
>  src/adapter.c     | 5 +++--
>  src/advertising.c | 8 ++++----
>  2 files changed, 7 insertions(+), 6 deletions(-)
>
> diff --git a/src/adapter.c b/src/adapter.c
> index 1ec1c70..7bdabf9 100644
> --- a/src/adapter.c
> +++ b/src/adapter.c
> @@ -10553,10 +10553,11 @@ static bool set_blocked_keys(struct btd_adapter=
 *adapter)
>                                         sizeof(blocked_keys)] =3D { 0 };
>         struct mgmt_cp_set_blocked_keys *cp =3D
>                                 (struct mgmt_cp_set_blocked_keys *)buffer=
;
> +       const uint16_t key_count =3D ARRAY_SIZE(blocked_keys);
>         int i;
>
> -       cp->key_count =3D ARRAY_SIZE(blocked_keys);
> -       for (i =3D 0; i < cp->key_count; ++i) {
> +       cp->key_count =3D cpu_to_le16(key_count);
> +       for (i =3D 0; i < key_count; ++i) {
>                 cp->keys[i].type =3D blocked_keys[i].type;
>                 memcpy(cp->keys[i].val, blocked_keys[i].val,
>                                                 sizeof(cp->keys[i].val));


This should go as its own fix since it is for a different command.

> diff --git a/src/advertising.c b/src/advertising.c
> index d07068c..ecb730c 100644
> --- a/src/advertising.c
> +++ b/src/advertising.c
> @@ -1060,7 +1060,7 @@ static int refresh_legacy_adv(struct btd_adv_client=
 *client,
>
>         cp->flags =3D htobl(flags);
>         cp->instance =3D client->instance;
> -       cp->duration =3D client->duration;
> +       cp->duration =3D cpu_to_le16(client->duration);
>         cp->adv_data_len =3D adv_data_len;
>         cp->scan_rsp_len =3D scan_rsp_len;
>         memcpy(cp->data, adv_data, adv_data_len);
> @@ -1111,13 +1111,13 @@ static int refresh_extended_adv(struct btd_adv_cl=
ient *client,
>          */
>
>         if (client->duration) {
> -               cp.duration =3D client->duration;
> +               cp.duration =3D cpu_to_le16(client->duration);
>                 flags |=3D MGMT_ADV_PARAM_DURATION;
>         }
>
>         if (client->min_interval && client->max_interval) {
> -               cp.min_interval =3D client->min_interval;
> -               cp.max_interval =3D client->max_interval;
> +               cp.min_interval =3D cpu_to_le32(client->min_interval);
> +               cp.max_interval =3D cpu_to_le32(client->max_interval);
>                 flags |=3D MGMT_ADV_PARAM_INTERVALS;
>         }
>
> --
> 2.34.1
--=20
Luiz Augusto von Dentz
