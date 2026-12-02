Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229735;
	b=WFagpmhZbmc/qAue65gQegh65hGxldpegFCyfy+4+uWiaeZSLjyLTX4r4dtR8XNljTyy
	 l6rjQqim57CI0UNQJdKeKDuF4dqaM8HZDKQkjqKVGEWo0Xhor+Orp8Zs2HpqGHjBFrT0Y
	 Hz+8wXQfHNv6ect7OMoILNSlXCm8UxdXrh6p5Rs5DV8T8+me/OaRSM2BGZY+JLWX/ePVJ
	 NGvK2JvK77yBMgOe0tjptEpEYl0EMdeodcSnMuchycrmIEYx/MIavU8HvpvO8igkboyam
	 YdqkzCPnYWMwETRpfn3ERLKSJY1DsmWc8BT9JgOdIKljli9Dzk0wVe/4vUiESJZB2+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=1srhHPguLjcWHZt8gquahMCBiPHZ0xZzNJ+Lgpg01lI=;
	b=iKVlWIsIIjEHOczOBH/YKUVYSIPYKocgjL66Z+FsjbFd/Q9XnL4G8jmTm1dG7gYztIGQ
	 Vqe+ezrucYCsevYFzuiZvWf901i68t6ZFHpBPMtAg4JRB0OBCNS4qSWRcFKxSx8A0/EGG
	 sSJw/1a2gARpioWIsSDrvwKikHxzlR+JSgtH67Oeh9GooEIxK8W7NctTVR0Wpv7eGOBag
	 8/twZfqsrXFEsT1hJxGqV9UsllfyS2hweIsE40CEAV0GXH1XSij2NLT7qKreB0Zn9YLwW
	 3q03g4Dk+wj6NaU+QaFIiXhtEW/MRBLiavsdHI7lXk9UacfYNA0GB/1g2vWquEZ9q4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j+YstmOE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BE4F606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed,  2 Dec 2026 16:42:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BE4F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j+YstmOE
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b5c0d8a835so42709697b3.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 02 Dec 2026 08:42:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229734; cv=none;
        d=google.com; s=arc-20260327;
        b=eoqsJvRdSO9Fkgaez8gpnHp5QySJt5QJRFFDEJdjIU/kbeZ0ETxwD7QhELN0gU4tAo
         QdQ0+z4Gshz6VkMJSPM6x/GGyXoY6zib5pc3sMwtE76P/vese2wKL9OdzdW0jrX8E81A
         avfyquSWfbkI2pgjanITLXpSYFjBO1fUj8eJUwVIszCIRHRI3VLzOiCpyV45HlwLHRvp
         toSqgzRHG5pfsC06Z/V90NrdMep7fWrUihtNnoLPz2XAYPJCKLCG2vxhELygf4bMQVgk
         rvKog6u31bqWGSX/B1rQY96DAG45aYiBkRHDCYyov1L1wAWghO8lD2JysP22QLsKYAit
         1wvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1srhHPguLjcWHZt8gquahMCBiPHZ0xZzNJ+Lgpg01lI=;
        fh=XJYgDvkETP4e4OXOI39kHnN3Aa9uPpApAZWb5/OMrns=;
        b=HtgBr2gF9ziRmfLFSp3nbMdZ+nXKD1kdX7UqiGoKBycYF3dhucdZ+VRJ2bsJ5JWVV8
         GLqfTaMbDfpsn+c7SMa2m+qtR06Q+2GMtmD3laQUe8Wrjhf3+zLWvQ1tcCQ2ZxLKY/CM
         LcJ3CHD1xgbjpOOYuwmzdVkxLxXjdT6bmHtRw1Eny2QO5r2u3MkDYNAXuu8wP6UyFttP
         eVkOBu5iPXX/giGLOYOkyG1B1i1xOUqY2fGjGKjBi2rd3bV46QAApEFGH2Te5DmsC5Pi
         RrAbaU9V+kLp63XazJdUO4YvgosehV7WxYPq/cdG3Xl4LVdmXiRU5bIJZ3mHW8snr/aR
         Ol1g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796229734; x=1796834534; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1srhHPguLjcWHZt8gquahMCBiPHZ0xZzNJ+Lgpg01lI=;
        b=j+YstmOEUnILRRw939u4hkEAIL5PE5kf4JRZ3fyzXwLHww3TtT9j3bs/oaY8bmS6ey
         ze72JodD+sXdf8oAmGda6AbKQobgIkxcfh2Fa4R+OQ+3iwN8yfFW3jBxWmF1gFfIu4G2
         gk4hHsHspFZVaqH7CfIxByDnQwUzlXVel24u/FnuA3LrrA7bJ9sRy4aGIJoTe+ubB+yS
         jQp5RRgGAT3aeQG1vYvU+1rdCrQurRL1V4En47hvwS7WZcWriI+ip1wsK7Ly3+E2B0xG
         qyv0kTHjyKFbla+NGrfqlcvC8+DujvIXBIQF2vSKy7+Dyg1YSE1BKBxEuYmC1Y+c/7pJ
         h71Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229734; x=1796834534;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1srhHPguLjcWHZt8gquahMCBiPHZ0xZzNJ+Lgpg01lI=;
        b=oB4NfRc6MuFnMXsZReo0KH2fpamY1YyexiamRuA4SkAp9VpuzpegN9fdgvqeCBKQ+R
         AH6uG5KwWwC8+aPxT0YEwsPx8B8e90797JGWKk7DRRgBYZD1Ny2262Az7D8TfCjXJVZh
         h7CDaZsI5GtfrJyRoJnjSouCip/JJNwEbR1NNF0SSl7mHfTBhQayIeTlA5927LY+Jfvf
         Sx85LEhk0IrAkozGWh8bsN7hTjjzvA/0OPmZNKHNhbmuZ8PNrI74uCM1uncvB9xnq6DI
         2tMA2xw22R9vSnbkamZHnfSmfcnDuXu6ekkGGdUNvV/V7/9DBhCPnlQ/1hyu25EQB6bA
         G8Qg==
X-Gm-Message-State: APuU4Z+ffPvnxXDSDtmS4OeDDjhpKej8wwAihZpDFQeIZ01/UR76INXT
	wEv2VE1xU38qx9PgPSZgm9NT/3ltFccDcXSsVo/lZXagqG5Xvse9mJFczChNgPx4gkjpcYknCU7
	JEcRDXs8ZqnofWRza5Pcu0cNVioCchG1GUCHZTYQ=
X-Gm-Gg: AZFdTZeifLvFdLQ1TyOt9XkFp1Up1IbF23HSVvxP26kB13REch4GnSIItuTKIq6hqY/
	AmVei2MvYdPE0HzqZoT6jUXLvHwin0bWWrPq+K85/5RBjinAVxnxrj/EQyJLdrDxaG4ktzEATPt
	c1N3AElCOXE+5uBu0GcQeAn7UNzasGf6NLzddQRtO9uu/SvrpsXsj91dejnUmfLiicJnmcisdR/
	42XPA4NSacd59FWxdpLhGg0BL22FQ6JrLOpUqOBhCYIjPeeHjXg+U13J9sGPXa4i3TNyEt73Bw5
	BaKp+UGP5AfdKUwq3PENNguUeW7eOPJ6UfxovvoJcKhPFMn/Q0NbYV5rFzJFRKNkSOh0KdQs20b
	bCB2KbaFDsMgZANe7dveh966NkOOcMfd7eREOPgmon/L2FqU5T2dYlMifc8gN7PAlVAKzatsKF/
	aFpGeRK1ymZOHviHDJy7rk7ieOO9+u+uNjCSAx077cPDjjSXGW/H6JvoAw0n6zfCNb2Qn2MI6PA
	t39jA==
X-Received: by 2002:a05:690c:9a8f:b0:8b0:9def:97ff with SMTP id
 00721157ae682-8b5205179b6mr222117927b3.46.1796229734538; Wed, 02 Dec 2026
 08:42:14 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201195301.3564236-1-simon.mikuda@streamunlimited.com> <6b0ff111.98fc003c.2493ef.02f2@mx.google.com>
In-Reply-To: <6b0ff111.98fc003c.2493ef.02f2@mx.google.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Wed, 2 Dec 2026 11:42:03 -0500
X-Gm-Features: Aa3M54pkvpwaazMt3PCw-hZAl-OtNrW_pz7JAlknqFdwtIRjRGIyNFDcEY2lpws
Message-ID: <CABBYNZLOvQjtz8LphwrSmvROEsvQh7-FpZqgOykUFogsFxLYMg@mail.gmail.com>
Subject: Re: [BlueZ,v3,1/4] doc/org.bluez.MediaTransport: Add Mute property
To: linux-bluetooth@vger.kernel.org
Cc: simon.mikuda@streamunlimited.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Simon,

On Wed, Dec 2, 2026 at 5:24=E2=80=AFAM <bluez.test.bot@gmail.com> wrote:
>
> This is automated email and please do not reply to this email!
>
> Dear submitter,
>
> Thank you for submitting the patches to the linux bluetooth mailing list.
> This is a CI test results with your patch series:
> PW Link:https://patchwork.kernel.org/series/1228585/
>
> ---Test result---
>
> Test Summary:
> CheckPatch                    PASS      1.44 seconds
> GitLint                       PASS      0.79 seconds
> BuildEll                      PASS      18.18 seconds
> BluezMake                     PASS      273.55 seconds
> MakeCheck                     PASS      13.84 seconds
> MakeDistcheck                 PASS      137.30 seconds
> CheckValgrind                 PASS      332.07 seconds
> CheckSmatch                   PASS      249.63 seconds
> bluezmakeextell               PASS      90.12 seconds
> TestFunctional                FAIL      1166.40 seconds
> IncrementalBuild              PASS      301.71 seconds
> ScanBuild                     PASS      960.53 seconds
>
> Details
> ##############################
> Test: TestFunctional - FAIL
> Desc: Run test-functional
> Output:
> FAIL functional.test_bap::test_bass_past_earbuds_transport_acquire[hosts1=
1-vm3]: AssertionError: Failed to acquire: org.bluez.Error.Failed
>
>
> https://github.com/bluez/bluez/pull/2955

Copilot flagged a few problems:

https://github.com/bluez/bluez/pull/2955#pullrequestreview-6154745220

> ---
> Regards,
> Linux Bluetooth
>


--=20
Luiz Augusto von Dentz
