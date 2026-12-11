Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797015481;
	b=qSUpuzh1+IhVpuDjYcqvPruFchtd/7czu7ctocyQKGkj3/3PFTxj1KlOZGSwUcdgEcbN
	 VT5E6alxOGE1c4qk2r6q/M0gYyYjxQp/x/PHKQAu5sDV4QqsXB0FBF6iJKQn1sQRhOCOA
	 zDTjZEJAzXx/xUuFtSJIYy8AAiAkhBGp1lIlutUFShJtPPiNKn4VV/qVUiRSwvTuUOzyt
	 wg1hYW6YFIYTAipMqnOHxV7rxII26SYdTfVLuRPh5eCmeQOSBW4ANLDY0xL4iQgg8sZo9
	 qOWFFsaZd9/Yo2y9vwQNb3Z0vEQsTYWnA3cPjsE+Wi/lYPlDQjsZ0B4gGoPaqnvUDUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=y6jx++k/mhRF9vFrHCRztqAUNyiJ00dV5AY/mu4QgxQ=;
	b=NQF/FNTCIEKHicNHztvEMcd/RpIO6iiRnx2TCLpH6DXb26iO4ov1VDyTe4auXf9WTJ1D
	 UA0IPEQ1adMETKJU0Ih+btUSuyUAcI5u5+5urUETkpOEWPKvsuH1Ns5SU5fHC6Ft+xPjD
	 a4FE5Kf/3w/RtqbBm5QpVrEGsIVv8FkJ19NbLH6GP4wWeEH8uvAt/03kNu7RBY1Q9DmkU
	 feQtyKv771LE8ew4xDz3ZES7rYNxK0oBnmRaGf4NbTPv11k7rsmZH/gVLewbJrcHOl7m8
	 NUIq6lCzlmyiwxRgxtnAvILYdV36V0TW+eGHKtSuwBF3+X13LpRKMqpnBEw8+2AVMTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QobGt2g9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E04A5606A31A
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 18:58:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E04A5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QobGt2g9
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4d5e645d1so8870437b3.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 10:58:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797015480; cv=none;
        d=google.com; s=arc-20260327;
        b=rsvRJuK0CT4jALRo1fetpVPRkGlxDCK4JJuqewcbxgD6bFKBY0c2eyrIjOzzzWIec5
         mmntE6pSMvrxcFem7sGCjFyMfVbttQDMZ1M9Mg1CihHGYs0EaM4Hv8APhPw8gEPTZKgQ
         mSsFaHhnytucKMxPl1tkJbu/WECEKfLbB2A0QtrXVjGPnW7DLe2MQkM7SIrj09vbVNqb
         MGFGQzzwNSgAeMh/8YfYYVDPG5dMH/F965yx6NpV9rKjseV6iK45wAJjWiW5+5zhU5Jg
         PAvVAvLKeZFR+Ho0e/lYTJIckc7JYsHP5HVTa5sYOlvT4gThJnTE6ukK5cEpHlZGXE5J
         8Y9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=y6jx++k/mhRF9vFrHCRztqAUNyiJ00dV5AY/mu4QgxQ=;
        fh=34JG2OVXbji00uY9fxJs70yAwDgO7pfsVtxIpAcuvlw=;
        b=ehcWpQP92Dkz4B6NCAXv802dUi4vZ9Cykip3zCzlBGr8PudXQxm9rwoet+EooWxqLl
         UXOrt5fSY+AatukJlgurxak6sCEtf2wvAtDQQ9Z+pQSk+D4eT6iFKZhFIoWheIxy8wyh
         ZMKhYce/ApEwJB5F6P9XE+Db/Su8hpTV0MVaitPw2LB0xUGCu4L2btpfkx0ECUmDtzdB
         mXsxEVxPSUM7VfuoeMQRi99qm+Ar4vvrGX4BbUKkh0sfnCp160Jm1+2pYTJ5+SIU5UUX
         /hKX/H70/SCGEkQIZbrVzmM1vqub1R3Z1CiedcRIUYLLDQivyd2WrhaZTDolpDkV+LSU
         lRQA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797015480; x=1797620280; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y6jx++k/mhRF9vFrHCRztqAUNyiJ00dV5AY/mu4QgxQ=;
        b=QobGt2g9iSMM+X6KTZiodorinowDL/4hUrvNC012UHgl6mZ+/a4GFem5jJq3o95vU2
         qhF/CSngdvk97M6frDWkYFMQRFnTeug+/w+AMOVX5HzzJzJynrS4FIC9TfR/rLAKkO8d
         edcltw3vpNi1q0TKICV+mBxMb9FbgElVLBP9iHooELbIuiNXCC6iWWlQn5VDqh2ygH0y
         WbFbqc+P/vuE2/I7mTuJyGjoU4aL3wy8kdHccaWHtdBV65Ps2GF3N744p2vjnBRQiLil
         izcJOZCxaIyjEEoHeDwfh+z1WQ2qjaUbfuMzolpiFfvUY3tZaEr3B4CpP4XrpvbETxUl
         69XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015480; x=1797620280;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y6jx++k/mhRF9vFrHCRztqAUNyiJ00dV5AY/mu4QgxQ=;
        b=yFZ9RUlLwVW1IFgu9pxeMLpuE5Xrl6z8nThXUoeUl6xmngHeBBT3rPa4t3R2X4ez6I
         KnSwfTB4zrpQUogDALPObn54t4y05TlXOMVMtJlJYqFcN39q48ntf7SHZPx5PzP7kLVW
         TmjRS2M0EiEQOAAhDhrc3NrHjSpkP2RfakbZF64D/LyLaXyUzENAICm/U5ST594nHR5v
         GbBZRWBrgvl4uqpTLIoKSgZGMJ/m1v1Y8dFdxj6Bax+DG8G8ZJqAPmDZYuHK9/pMql11
         fUBdCbdP00LPgQT4afD3KNLSEFpYEZjZ9PMuR2DcRrZaNA+gzAwU5BbTrspDF8RvhAgX
         MGIw==
X-Gm-Message-State: AB4q+uHq36s2UFT7W2p2nvNKVwfV5wiccik1bTscYjHqsS2raJuyP1FF
	UaDXZKhOZmkEq4+M55HXf0KlVhb60NytPZ/LpYG9whiSVTaXkyKAnF3yMsBXCAsXjdKot+OjUIg
	4zzd9qnWPGYsUXCXU8McIXQZku2QpgmA=
X-Gm-Gg: AZFdTZfFewY9dK8tuP1kIuSlUVL3DLo1ThySW5rItcv2VkVr6vUrhXp56Oslbe8wRld
	FhEYs0jldet0CMRic5X8UYvOQFhPytrjhgrGHArmnZg21rVT5fuavExP3y0wgKW4qK9MknmmOn/
	pyYwNELsQRvcBrZ4nruhn2N3qbpvd+Pt+njAqtTxAVdejnh+0nXJ1B8XVC4plO5dDAdsYcFTUhS
	5riCJUbCftO6RfO5oHcbfkFDXrvjrieUCbbQZgahxjQ8F9sJSB/cirhjbrsOb4KOq32EqY6Csdt
	V0ASAggJdaQ8qLkU0ejgewNbjzUvFzIcOrITPjvsRZWsm7v/qmOoGW3gAOZQ6OsAat5geTG8McA
	oGY3Q+R8g3Hr9xe6az/DzbTBBgp1GYTx1To3MKzP3/ZgLVuNX7Wzlx9A1WGTSIa4Bdi77tp6glK
	z0gv7BAcwexIdrLcpV2Xa9Kq3S2b7idJF/gdEyWWQkHYyCc72REYJr4dqkT0DOgRw4ay56vp3VV
	GrrDw==
X-Received: by 2002:a05:690c:1c:b0:8a9:e801:231c with SMTP id
 00721157ae682-8b75ea7c9b0mr14970717b3.20.1797015479846; Fri, 11 Dec 2026
 10:57:59 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211062837.22768-1-cochcoder@proton.me>
In-Reply-To: <20261211062837.22768-1-cochcoder@proton.me>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Fri, 11 Dec 2026 13:57:48 -0500
X-Gm-Features: Aa3M54p823R0PiRif1eKsS3FZHsucIuePK97pyfH_B8msxR2HGbVHJ03DXaNIf4
Message-ID: <CABBYNZKiXzgaCd+-VK7YXx+Q_qW6NYCKHr_ya+fXwwfGoEwTLA@mail.gmail.com>
Subject: Re: [RFC PATCH BlueZ] profiles/audio: Request ASHA connection
 parameters at attach
To: Kyle Pepper <cochcoder@proton.me>
Cc: linux-bluetooth@vger.kernel.org, 
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>, Andrea Mastellone <artu72@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Kyle,

On Fri, Dec 11, 2026 at 1:29=E2=80=AFAM Kyle Pepper <cochcoder@proton.me> w=
rote:
>
> Request the streaming interval after ASHA attaches, before the audio
> client calls Acquire. This gives the controller time to settle the
> interval while the client prepares playback.
>
> Keep the Acquire request to handle interval changes after attach.
>
> Fixes: c26389c466a0 ("profiles/audio: Add an ASHA plugin")
> Assisted-by: Codex:gpt-6.2-sol
> ---
> Base: BlueZ 7059c22db485a2586c274a810df6489b011264b6.
>
> Observed on the same kernel and audio stack:
>
> Metric                         | Acquire-only | Early request
> ------------------------------ | ------------ | -------------------
> First 20 ms request            | At Acquire   | 6.1-11.3 s before Acquire
> STARTs after a 20 ms update    | 0/6          | 4/4
> Worst initial host packet gap  | 147.5 ms     | 40.3 ms
>
> The packet gap is measured within two seconds of each ear's first
> START. These are host-side measurements. The early-request build
> also gated START on the interval and retried interval changes.
>
>  profiles/audio/asha.c | 16 +++++++++++-----
>  1 file changed, 11 insertions(+), 5 deletions(-)
>
> diff --git a/profiles/audio/asha.c b/profiles/audio/asha.c
> index c593248..2d6840c 100644
> --- a/profiles/audio/asha.c
> +++ b/profiles/audio/asha.c
> @@ -65,6 +65,15 @@ struct bt_asha_device {
>         unsigned int resume_id;
>  };
>
> +static void asha_request_interval(struct bt_asha_device *dev)
> +{
> +       btd_device_set_conn_param(dev->device,
> +                       0x0010 /* min interval =3D 1.25ms intervals =3D> =
20ms */,
> +                       0x0010 /* max interval =3D 1.25ms intervals =3D> =
20ms */,
> +                       0x000A /* 10 events' latency */,
> +                       0x0064 /* 1s timeout */);
> +}
> +
>  static void asha_send_interval(struct bt_asha_device *asha_dev)
>  {
>         uint32_t interval;
> @@ -193,11 +202,7 @@ unsigned int bt_asha_device_start(struct bt_asha_dev=
ice *asha_dev,
>  {
>         int ret;
>
> -       btd_device_set_conn_param(asha_dev->device,
> -                       0x0010 /* min interval =3D 1.25ms intervals =3D> =
20ms */,
> -                       0x0010 /* max interval =3D 1.25ms intervals =3D> =
20ms */,
> -                       0x000A /* 10 events' latency */,
> -                       0x0064 /* 1s timeout */);
> +       asha_request_interval(asha_dev);
>
>         ret =3D asha_connect_socket(asha_dev, cb, user_data);
>
> @@ -500,6 +505,7 @@ static int asha_source_accept(struct btd_service *ser=
vice)
>                 return -1;
>         }
>
> +       asha_request_interval(asha_dev);

I would wait to change the interval after discovery is complete
otherwise that would take more time, perhaps bt_asha don't have a
callback saying when it is ready but you can check how it was done
with other profiles. That said, if the devices combine more services
and those services end up requesting different intervals they may undo
the intervals requested here. In short, this doesn't guarantee
intervals will remain the same for every ASHA device.

>         btd_service_connecting_complete(service, 0);
>
>         return 0;
> --
> 2.56.1
>
>
>


--=20
Luiz Augusto von Dentz
