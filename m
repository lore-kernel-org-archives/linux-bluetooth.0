Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797006102;
	b=SkMOgzz7vYoSuRvGMYFPMXGlnP4w1RXGzCRIgagEO+nCoaZVG9XnpFWLaxiTCQC2nXMJ
	 ADtPAEoszhIr2Y/Q6CRoOVJiVtWh1Zj5PwZuAsaC1cKV3rTu0arRr0euvymjFO75LdeGR
	 b6xDbTZHrHOl0vvvib7fQVQ6okGR+bR7NWDQDdUcnZFRFhO+EiI/Lr93WTtp0iQAmIDTF
	 WX4nWQSfr+TgvMwFdA2B2xHQ1LS5f7atI3gxIN33hErPUorsiy72GBuUdO9beNnOFZMCZ
	 XoDP4qWnc7ihn3g0fbwWQOWrmUM12pjGvEpIp/7w1eE7J2F2JC9e0b9Lh7XnXypu8Og==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ecO11dDg5iAV/yB7GiSfT+wS1RbY04FwBgvnsyEv+6o=;
	b=p4NI7G4UucVOd17EHRoaOZDg/iVP4YXvBdjuNvRcAxRwU9D/6mPPvpUPFKFktA1cnAgi
	 AUaQy56kGV+p8QcDI4m63vmTkAmbOfPzWTWEoxdXJAnD64xKzXie3fbRyXaqYMUuStYay
	 1ivbD1DoTZ0z8QWeW9SFYsbuh4/X9myLZl411FS41kpUJ+ryBg2CJKeD4qPX+s5pkxQww
	 IMPCwRjveBP3HrxOtF94FfiiAePfTaf0KF5yG/8i8UgxWaJVEvbusYTugpNDFcF4lcA2D
	 3xe/3QTL8pNC/H96v5qw2+BXRt0Y1WL6DPzHBjYexO6fzyjdj9JOyrLGJBQ78EhtX1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IHnm5j7m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34D75606A330
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:21:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34D75606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IHnm5j7m
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b502b9b702so12001647b3.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:21:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797006101; cv=none;
        d=google.com; s=arc-20260327;
        b=ryYOCMrVh7c8m9GGdyhnNSBZW7OxbHJsB9/qtjTXF4n/q+Mpcek2NFAQj8iRJyvARv
         NI0oY66hHEF/qwfYyUOx5AHOfYND9z7U0EI6EfP7UaQRgwaNRn/Q97BfUGy2shguU7x1
         Lxxu4NR3jm5eIztYqIGiDb/FfPjCOdPpR4KKcQVoZyqHiEx7uBufmKtJkm+vLab3aKfG
         4J71SwRD54ehrxPhu7bKCluErSRbekcom67fEa7Z6U0Px36O8rjVhjdZfEAfV+c5Q+zc
         su8OayvenA/huQWFyjCdtV9mZdNa//5NmnCCe+NglGTggUc9uG5LFj89LQeyCtj4dlfb
         u8YA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ecO11dDg5iAV/yB7GiSfT+wS1RbY04FwBgvnsyEv+6o=;
        fh=gtfQ6qknAtzuUafmy1PqijBlyoKUnKfBY+mDISjhFGA=;
        b=fBcIIRYdaNpj4UdahQNuQf2Vq4DIktLm4cT/fx03LYmXjUBfM8dx/HxR/+42pcZT1Q
         P5OtQN5+O459pMOWugWAatTZlm7TXYvDOU3GyltAfQcxNSyIauU0ysk0zhq3E1RCh3bj
         V90b7vZ8e/aO/pRwmfcyFcUn7HlOsjrmoOJQdTj54Bh+MhmnOdEI3Ke2/gg0+/9NLNmN
         Xz0vSWebT1cL2/UaHnfFtWdah2kAy355Nj5Nx+/o0Ul2KpV8vfKaRN2NnV8OIv0Kx1pv
         esk5K9GXs41oct4NFVcS99IKocCEfRcCsWhdWbBOtiRaSlT1KAEbH6JhgapQUk9nrqJX
         c0Ag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006101; x=1797610901; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ecO11dDg5iAV/yB7GiSfT+wS1RbY04FwBgvnsyEv+6o=;
        b=IHnm5j7mtuz5egnGYpYF4cXiZpDGtMIonrOFHN8m+WezxSLTtlQOzYbNvnANkM3xl2
         aevF7oKrxBPWx01Cn0ZJ5ARdBh3xMkbq4/YuaABCo5tn+HPlvYoMqkMek9r7+Ed5Av/l
         9+a3W//7/VZgB5Cza2Kv47MuB5AAD2IpgabZAw46zXLG+2wxWvv0t0ecmwub5N/aTUVS
         z/6QFNGF901W7ziA3Od96pmaFJ9+MebnR+9L2F/4ARlxkWNXc+zot1PQgOfy49mFYZAP
         wh+Acj3uI466ZWssb8PXqcKGBqyMkA+WIh3tXZdcPNDSDR08cfchOsJ6zwTZdq/iqbR7
         yEmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006101; x=1797610901;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ecO11dDg5iAV/yB7GiSfT+wS1RbY04FwBgvnsyEv+6o=;
        b=ZTQFC3XdUoASYldCuMf/5++7B+caTorCvRIOnMJdt+TvmBJ4jbmGN3av5K52ywoxMW
         WSf3IcNIS+1RYh3Xb8iCBfI/hdLFqCK0LpQOBGy7icICdfpDVvtaM43AB2NfA6OuaAoF
         RKiHoeXpkOf69H5U2JblHsXhii/6eP+cjUSmY6Wz8vdGsSisGcdI+myS+qiFqDYietVQ
         GAGZ3Ura2pps7UcTMquo5yRNarRRQ7csbj1ozTCYAYCkYeie+Wblm2A3mUfzeByOqxPj
         O/IzFNMGc2V/XWb6vWew87Zzka96tA61gURPa67wMrbp8n21CcskolFSBs+zl/jJsBmr
         CdgA==
X-Gm-Message-State: AB4q+uGnSeeelLcoh8v1WjALGLCq5hBGcjOt92dPv+t5o+Vl2GEefYl/
	c1MNB5zJiGmHZAAGcpUW7iMXhdd9Jy3OZRz/uetoqU50HTU4OQvqTQlhxWOuetBdKkp34Ov71fQ
	jpWEV0HbCUq+m0Q4qOaStL1FHbykW4zeGNaoPlBc=
X-Gm-Gg: AZFdTZeWhrMuBPgR6lZ7YKLXJ1X3Aw/PyXJ8kAQ9fTD5lSAHdnh7YN+yKEdFvT+UW+O
	GAJS0pfb1LolGZJtDsbBKQ5EXetPh4EUh7FqBJr7tupUMrUp3RsKox+j0No2aEFTtoZykgFQllg
	cWAcNSfasJLOWMgBVEDW0jX3eErsgxavloBPwf5l7UpBUNGx4J7GQugI5WBJN+/LzmBgzNB+bNk
	xWBkiyr9EJxFwJYe6FQRnWo8J1d/jLbIspiBf6FYdg2Kd1bnvkYavdQR7NK/nm7u56nHatvsR5o
	i4g2fY5AGtMrQ972nQ5sBkgyUuO8WUorMGdENAXCbnVy6BpSBvErZD7BUadPbQkdx+S4Y5HJd1z
	rPtthUFmM9j36sHW19V229ShFaZBcDHiqFfPGEVh8BDo46Ck1OTIZlEgrf8yRiC50sI2NOAsVs3
	WFVOrnEjQ3T4pfB/cIMAy90ThGZg7I50LX8xJCePoaiDd5XZ8Xoy5xM0jCFI++uholZO8eApC92
	7+Zhncz
X-Received: by 2002:a05:690c:f09:b0:8b3:4598:315 with SMTP id
 00721157ae682-8b75eb07f0amr14426867b3.55.1797006101052; Fri, 11 Dec 2026
 08:21:41 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210105654.51212-1-js.shirin@gmail.com> <6b1b5d42.8d4db4dd.193d39.aad3@mx.google.com>
In-Reply-To: <6b1b5d42.8d4db4dd.193d39.aad3@mx.google.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Fri, 11 Dec 2026 11:21:29 -0500
X-Gm-Features: Aa3M54r0MukuLRyGBdUSM3jNLcFdolfyrJbc5etLdddJNSubnNeHE2xtQLgGEgA
Message-ID: <CABBYNZ+OTVktCoUOzL-QcpK3m9AoWjwbh7hZiXuw-Pn4oywMkg@mail.gmail.com>
Subject: Re: [BlueZ] policy: Keep AVRCP connected while either A2DP role is connected
To: linux-bluetooth@vger.kernel.org
Cc: js.shirin@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Joshua.

On Thu, Dec 10, 2026 at 9:17=E2=80=AFPM <bluez.test.bot@gmail.com> wrote:
>
> This is automated email and please do not reply to this email!
>
> Dear submitter,
>
> Thank you for submitting the patches to the linux bluetooth mailing list.
> This is a CI test results with your patch series:
> PW Link:https://patchwork.kernel.org/series/1238162/
>
> ---Test result---
>
> Test Summary:
> CheckPatch                    PASS      0.47 seconds
> GitLint                       PASS      0.32 seconds
> BuildEll                      PASS      20.33 seconds
> BluezMake                     PASS      311.08 seconds
> CheckSmatch                   PASS      320.16 seconds
> bluezmakeextell               PASS      100.60 seconds
> TestFunctional                PASS      1242.68 seconds
> IncrementalBuild              PASS      311.44 seconds
> ScanBuild                     PASS      1196.06 seconds
>
>
>
> https://github.com/bluez/bluez/pull/3021
>
> ---
> Regards,
> Linux Bluetooth

Copilot flagged a problem with these changes:

https://github.com/bluez/bluez/pull/3021#pullrequestreview-6301685489

--=20
Luiz Augusto von Dentz
