Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796761529;
	b=G9Yb0SSMFsEpTRVWWFNXCFANspLtTSXhN4Pv13NbvPU4jCRmuO1cc39kSiBVIMwO4rQ9
	 xQc9w1F/6JJI2DMTBwzZIulNPrO7s3t0m2zpaAdXIVKwSY/AYg6PZjioc6zlUwPdJ1l/Z
	 hGyABiqP56IApxz9/czNrragABtEcXLh/BCnEY8H2Qoj/5VdzKeW6YSV412kfXQLd+P23
	 cLzvokbZIqjmeNtS6TWArTnEFHVnkVCo7/dl59sLYKlfYzbgaVKDBOQldTh1K7Fy3OvTK
	 6XOfQvRn9Dxopn17xx5sztzxB14+a/RCjobHJ2h0R8CiuvOZCTCHqbYyOamqWvwyg8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=58nNd21tudChxwn2VU1oVdMjKIwhNg+1rSk8d9w6QrE=;
	b=3NtBBbppVSbSpUU72Jsvk7RTZq335aqVNFJEyHeYHwAfl6p6lAnHocLYVi2tVEcyNiWu
	 CVoG1yvHIi+7Qjhp6sodPKsyeJGqvU6EHpF09YKtc2lUtNvUA4DCI6pRj8as+Gg0FNY8F
	 sladYoqMk0xscWW15IJTwxLHNcRsAcPSU39PGshkVrzJHOij8wzR+eGPlGvXx55AXicBY
	 59ePNgwX3BHQp2YfZXuY1az9Fe5LdI1E5/UtXd+JeS8TB6M1bTQwpZ3Gb7MAOqi59SXHd
	 GqPaLXmXeqrCGdMMt38FLPKE40tye/HUEdlNgtZJVGGC4B1TT+u2Jc+luO3dAYdb/Ag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="uOc/GdZb";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EC4B606A334
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 20:25:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EC4B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uOc/GdZb
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b0ca1ebc8bso2627257b3.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 12:25:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796761528; cv=none;
        d=google.com; s=arc-20260327;
        b=XiWtcJc6SPWfmZVgBYb75f/oQ07OGubHhT7IaMkfhZ+3811lJxnxysJA2xjZDsePrZ
         VTl4bxo+272lDVMC/T41y+Gpu0lJWVXpZ1HAwSaxVBEwWcWjwidoxnRFjMH2ZBmqCbec
         CzwGwgLyvGOAiDye8qHSvzZRisd+h7fMmIIr+CQX/l0kvB2vU7j9tuaVEPqX4PucdaqF
         IgwH3ZJnsYzKlrRQo0G4m+wSXF4X9SIAy1qpy/QPFJb+SRfK46LQljQ6mMN/nt+CguWD
         XMSOhDmlyklNA2FBU8MW6HvsDCiPwv89IBYbPEREQbgOJmUguja4WTfKREmZid9hj7kx
         6riw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=58nNd21tudChxwn2VU1oVdMjKIwhNg+1rSk8d9w6QrE=;
        fh=6nmvkZnzhgijI/9Dx4rqgnClUpqLstQSEqw7eaYB92s=;
        b=SksKXLG/1eHoBA0CRAFju635x1g+ibnbUeldHSxkWTxROZnAu66XM7ZhMt8T7+pCkT
         4yWKao/lIGYuq1h7xRu5IBuPcKbPtCngxm18SQXGrpoHXZ6tw8w1ytHKdcbuqadxtBpt
         a/dnsfcQJC6Aq4WQ+wG9oYhAZjFW6OrWb6gW7eKOFz78tBZ9eEYPMIIWKkgXnk3Vll37
         8l5HKy56DMVQIhM/eLqBhkBDCdadfnKdKnXc2YjVuNLwmX/UYrdu/A/P+Of1Meaagj9c
         KyGoAXdIbv+Pu7AdCWEi6ehiFR17HeRSHMuC5UhTaWZgi3V+T0nUYu07rLtwPcOe/ILX
         1+Rg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796761528; x=1797366328; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=58nNd21tudChxwn2VU1oVdMjKIwhNg+1rSk8d9w6QrE=;
        b=uOc/GdZbCc2YtB5aga+t/XpgiPbWNKSGmNYLLo7pJTaK4VJ1wCfAG+U9BJtQyBbXFm
         QfJgJ2f8ahvy6a8sWpkURx3oMJX3/X1VyyWRGWqI+qwK+Yh98z6Q0Ab0cfQ4uX0PcU1x
         POltacMNkpE+BJ4FWGqaUoi4lOcrivhi7ohHV41Q4BIWz1uyIrw6tAQD9hE2qEPE2JZ1
         iwPyZb7WRqLKrsdDmqrJRRV1FpmH8rEK4d5finl1eZHBLj75QDwlXJKkskytHonQL2M7
         TYmmB2MbhjGPtTlfzHv3DuyPzmMZzwwPrbDxKtY7QA3RpcrBzDlJCa0gMHDbd6Clq351
         YPVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796761528; x=1797366328;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=58nNd21tudChxwn2VU1oVdMjKIwhNg+1rSk8d9w6QrE=;
        b=hT1PnOM/KsdzixgYPZIqTQTJwmnsIahb4r32irIlj+wv9ygm2LUtAYDmzXaTFr0FJ5
         JpMi6QkARbBNd98A8SBPh+8ZhJ59XEiakQ109Q7Sx7AcO2/dUATlB0JZ3nxGJfn3xjgs
         j4d+NVYK224uNrBScbwvDfN6666xYNDZ0YnqCtpEXTBSJyWCuXqsQyq2OI0nh+65v6Y9
         LnXqlZaeSvGtJG1OS239vLpLzSCDviHezxGn+3aiRS6FUxqw7qLSyKzvMvrjfBvH9wMg
         pYBRBsn/XrgmM/k/OMVQuITR4sGcCkSOKv3M3qRwaYAtuj9QUvzY2Hu7VKrphO75rkJM
         6AWQ==
X-Forwarded-Encrypted: i=1; AL+hErEfO8wrrSA/MQUZS6qF89g+lyoq3XjiG6uN4D7SVt6f5yw/14MYwxKsmxl3/kSJZOGPnxtzdw7q73jL9w07ogE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBykNJM0sCrxrYqMknHoX1dH9fYw5VZj62uK8tIEifJL3sRsfK
	QABV5uLHqPcvsVtAMsKtXmrI52Va6qpSqpWOhJ+xhQxsm7UlCIntcZrVkDBFZAPNsVpPDoULsbc
	0oGsY379/eN1IBizp+d0XMCQ1ZVA5RfE=
X-Gm-Gg: AZFdTZfqLr+1I9t+uLKLujDg6Gk9AgIMAOeFyRWY2zN27JH3LvNg9BoRIPCG0edJB1k
	z5cRaA4SF0H36VLXPsZVA6XeDntLulC8Liqo4VcUmPKa2VfphqujIPzzIqugr5G1JsVGFUGAl1Y
	7JQJzrfei82ceXVS2Vpj5ONvHcZxWhjb8RtfDWIodMOel2XR8BU74olt6yA8Ro81MbUrv/WTBNX
	/Yl6bufaRuFRxYVdinPaBLrKN2RRGQTJcz2LPOoW6oIrq5LXs7pqifju42EuE2Q9ETfSi6iho0s
	jCpQc4Yw30hJn4u3kbttiFTwbKfoGm7rAs/LRNRwzIkZm8zE29EG2uEfKdSkS0aWrMBX5dQrRtV
	QfmNHMX1gSiXrnkskgxgeJpms44m9ekY+KaaDSfHuzI0exlyHiI992cK9REX1Qd8K+Tdd6yHfkP
	ki528pGkvrnGyBjuOY3DXUILTlTGLkb4kKg2uRVAe+rls5bQBXUdbvn72h
X-Received: by 2002:a05:690c:6e87:b0:8b4:cba5:fd6d with SMTP id
 00721157ae682-8b735b9f8efmr1735337b3.66.1796761528100; Tue, 08 Dec 2026
 12:25:28 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208114537.148960-1-dev@deq.rocks> <CABBYNZKeaFbpbnMER7DhwRLEk3sAJ-7bME86JHPhtuZrEh19eQ@mail.gmail.com>
 <AD0424DA-599B-4B64-9A8E-058CB009E37B@deq.rocks> <CABBYNZK_8iKesVQ5ZdxYigOKVLiL2yaRq2GeOL+P0n1vwka=kQ@mail.gmail.com>
 <20261208210552.5c93cb2e@kait2en-mbp15-1>
In-Reply-To: <20261208210552.5c93cb2e@kait2en-mbp15-1>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Tue, 8 Dec 2026 15:25:15 -0500
X-Gm-Features: Aa3M54oq3ttWCWqQtLvyXpY2YMY-Sgx4SagtO2_vhUkYZExtuxAioRUZeD3FZIA
Message-ID: <CABBYNZLg0WUGeZ_XRqq5pMWRZ-JRQ10wx9+NY8J+VrN6yan=JQ@mail.gmail.com>
Subject: Re: [PATCH v4 0/3] Bluetooth: hci_bcm4377: resume after ACPI S3 and ASPM
To: =?UTF-8?Q?Andr=C3=A9_Eikmeyer?= <dev@deq.rocks>
Cc: sven@kernel.org, marcel@holtmann.org, j@jannau.net, neal@gompa.dev, 
	asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Raymond Berger <ray.berger@archive.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andr=C3=A9,

On Tue, Dec 8, 2026 at 3:05=E2=80=AFPM Andr=C3=A9 Eikmeyer <dev@deq.rocks> =
wrote:
>
> On Tue, 8 Dec 2026 11:39:34 -0500
> Luiz Augusto von Dentz <luiz.dentz@gmail.com> wrote:
>
> > Also, typically I only agree
> > to ignore low-severity issues; you must try to clear everything else
> > with Sashiko.
>
> I understand and respect your opinion on this. But at this point I am
> out, because that would add around 200-250 lines of code and comments
> for actually rather simple fixes. V4 only exists because Raymond's
> clanker found something that doesnt happen on my 9,1 but on his 9,1 for
> reasons unknown (Omarchy/modified kernel?). Now Sachiko found something
> in this possibly unneccessary fix and we are already at v4. I feel a bit
> like a ping-pong ball between AIs. What they say may all be correct,
> but it isn't the fun it should be. I mean Linus could be my younger
> brother.
> Oh well...I will leave this to others and touch grass instead.

Well if those 200-250 lines would prevent another vulnerability report
I would take it. And yes, I totally agree it is no longer 'fun' to
submit contributions and deal with a ton of corner cases that only
occur on a full moon of a Friday the 13th, but that is the world we
live in. Don't get me started on having rounds over rounds of review
to get through even simple fixes and I have to read all of them, but
in my experience 90+% is accurate so I can't let it pass as if it
never happened.

--=20
Luiz Augusto von Dentz
