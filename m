Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229604;
	b=vGiUl05hj/ivl5ErUEYOssatQZXr4MGUZhJq1SHkrJ0vZrtEScbQDETrFOdUfl4Ix/1m
	 wXQkvnHJYFFHKoGaYvwGJcIPba5tBueUVu4Sfmh1IqBhZOvZdJeKc8d2paCrojkw64B3V
	 OJb1/SoIEbyqkhBj+6SXftC1Zp4T+E7n9RpkwGQEQ0qWDtc9/m0wMq8cbEwpuaL+vrZHy
	 OxuyZPMvNcVxImtJIlrljmSW5Ur/8c3xu4S2uIx4f0hS2La/9i/wmIsyYaojse8+Kaq3K
	 eZyWzospj7e5UmoOaSEGOCSap4nUYyH561qSrUd0X+sJ6r72s6Os3ZyhFun29J2Wb+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=qKeJp4gCgB7gYnGiYLZ0JNqr54dkWdf1kKdI569wmdc=;
	b=qP/IftzJmgmqjvZ/8IQKfj4ToxKBYG82mdgEUcBUZCufWvu89Fcw1uEFOtgF6EM+EswU
	 LI1ldCFIQZXFV3FaWjx6fQCsfsECpgQr66ngfmdyI8pD74fPVPdQ5OyQxiqeGYkaGohq/
	 D+YigtepONXNYqF80yf/7v6xHfl/f7dENsRf2kb8rivD04PBy0C0ZjbMkOmVQeBGQHVjC
	 jMYcDvVNlB3AecaRxSSJWaqX60+1tGnPPudxcIidi6th8/d6jrcGoN4wsMT3FwH0SjDu8
	 MrAuf9K7IyrP8w20tl6GlzFX8eYNZyyCwnPSrnyMDbd8AxjM63cUF1VU2lKyD76jvvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ad0EIoRs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4950E606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed,  2 Dec 2026 16:40:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4950E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ad0EIoRs
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67583c777abso19234d50.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 02 Dec 2026 08:40:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229603; cv=none;
        d=google.com; s=arc-20260327;
        b=BsakeUVEJ2dDIEn9lHAEtV9fuC1SVLtiqpQtE7bOJVtonHYzI5gcgOIj3Eq+JDXEyV
         a7PR37sKj5/Bwy+GvqaPRkbuB/XNeBJKgWNcKxG7I3D1h6T/bXOD/H8W4BXJopoIZExt
         tGSom4/qs6UqVEwqvVFQPGtSFZ43Vtk8qeMcCZZ2hVytVRsTHHhklTiSJViVgmDU5QQT
         U3KHVnBotk/L8h253LAJZ3u51BnuyeJQnyGEmfUuaT8MFuCjBNTYDoQeaMkbQ0O/5PU2
         Hldz5PG6FgIWXgdXD1YQ2rkmHnY+p7+O8Ar7sQGDw9Vb8eaIiaQlL04TIoKpZxGCHCuE
         GRDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qKeJp4gCgB7gYnGiYLZ0JNqr54dkWdf1kKdI569wmdc=;
        fh=XJYgDvkETP4e4OXOI39kHnN3Aa9uPpApAZWb5/OMrns=;
        b=qMWR+bpXwiu3TyMHAmROXftZUZfm7jNL9We3wQKK8stbXY4lVzNmMgDnoUaZUh8Oo+
         7qRrVOLmB+2z3u69ykihbZR5BDi5qJ46pYeff0W4Y3Xw34K9I8E6ruVXzPqFWc348xSF
         gG6xl2A+owVY35M7kg0l44fF3rW2JvGeaUvq/CtJrr4IWWuqUe4570tKerwuOT9Yy1Fj
         se16M8RiGrWC7yVzHl4T0nNZ0NcY6vpphd7w64sXH919DCRMeooLYLunjSVOBrM0gwmH
         IvKS89rHnjzx42BtX33Nxuomo3pBHEJx0vh0lLVmpuDlkZ5VnKmoDx5V509KSfTT2aOx
         UA3A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796229603; x=1796834403; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qKeJp4gCgB7gYnGiYLZ0JNqr54dkWdf1kKdI569wmdc=;
        b=ad0EIoRsAGNYH+iRciZqBCHuvIbOxv4AxpToEEEFiSgIQ2aGioUMIc6Z8ILfAfzQ+i
         THEZuCTQHSV3kKcSv76VWMRAp67QLnlkW/lKyjYfAsTa+2AKC6N2XxYDw+ljsV2bQDDI
         HUtJfSCqgh4H5h1HOhn9I451dbI+AWgjaFQNCjK6BOiin7DSKSTFOXfsV4uTSdGzjbd1
         RbFuc9+YQ2VrggU9+/uV2lc+LtQvzyXIIBMCUZb+89gLfB643Gr+zZd+ner2KlER9TcM
         MJMf9Ihl7r6iJikGtDXBP6g3VReSUTcXnrZoI9atcNuKzL1EMn3E7QXS0vMIMEz1JarR
         9nxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229603; x=1796834403;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qKeJp4gCgB7gYnGiYLZ0JNqr54dkWdf1kKdI569wmdc=;
        b=RWlkpjsQ6+y+bz23B7jHqfuMNn75cyWG/fg+sdZ3zDKwDNJqpm5DfhGjqFdktjHXmB
         TbMgblLvtjH09a8I4Zi1WdUcV1LE1JuavMzd3Il+efgX8TBdHYcgGmlQOYDzDiBVC2wF
         0Q75t0DdW2S9+0vFosLaK7GgVdLmrBQX/X7Dk4Ugckl0QgmayPQbD98IbfvnbEu7/V2q
         yzWqetg9a0DrJ0gDhMJ3xvmcH7Ro7pOVPI9x3AgJRXK53eaau6+Pxek7AGWH8yQXQfJ3
         AZoqJuu8SepJKLwZmLGzkj2UXYJi3+kwQ8Ei6TpVKT2AFxUq6CvEoQobvM1tMWJ9+jiy
         sI8g==
X-Gm-Message-State: APuU4Z/AxixW3A7rdoeTyziElL9N3/GCIGmNZP2i24gq+r5mJ1AYBp0l
	97yGgYEXQBnPZSfCVdH44aS3/0iaZMfYLuF1zVaBVd3ArTYl4IQv0BvsfuHIC/Mh8v+ZFrl5Rdg
	w3r3WJ9xVg5PPO4tStspWYTmYzbPj/uLcKSAU95g=
X-Gm-Gg: AZFdTZcdvMu6ynQOBGZbzeyPQPc2z0HHmAJZrl2GDiQRhqBWcocl/hH+ipGonGwNrvQ
	ICcSUxGQQnc0jWlbzd2GSctx6Eh0AtVmuQzSCx3C50K8YwSSJFJZJ7J0LHz9Rzl1VXj2B7DL02F
	GcMUdxv63w/wqZjaxsZgm/veeJQQG2auT58dwQWXscMiiVB3bjaF2T1DmUkf668bj/0coPYV1j/
	UMAaCueWlJ6zH4AADIYZkYmAy/LhRysTSsD1ppz2TpVPE9P8KzxcU+gAg71KYiHdKxL5+ugKbsT
	RB1UCJWty3IBVUW5+FefSSdu0SjqTwcAqOI31LzZXeEhRm86DiW/tG626E+RywkDS7Y6xExjS1I
	3LBty4qplUze7AHYbwXa00oWklDyOLCAu+NpBGUNGimwrLnhnrqy7Vne9VWLHNghs+K1X7OdnQD
	MideqYGsoauWn8e4EOWVos54iIwdWQIQn+4oIJsdNdSXYCG4el1qnIIpoZxw==
X-Received: by 2002:a05:690e:11cf:b0:67e:5e9:b390 with SMTP id
 956f58d0204a3-67e05e9b5b2mr16378357d50.31.1796229603257; Wed, 02 Dec 2026
 08:40:03 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201195313.3564498-2-simon.mikuda@streamunlimited.com> <6b0fedb6.af12d3bd.2ac852.ad7e@mx.google.com>
In-Reply-To: <6b0fedb6.af12d3bd.2ac852.ad7e@mx.google.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Wed, 2 Dec 2026 11:39:51 -0500
X-Gm-Features: Aa3M54oXuFYyEt9-yOxlZ-lThM5zcDEX4CX5f8Eymc5NiOZ1krlbHSmxy32unAg
Message-ID: <CABBYNZJ44wg6xRnd7iYzUnCeQC5OjUXvfi1qKnxQmxR2a9uOkQ@mail.gmail.com>
Subject: Re: Fix GATT over BR/EDR
To: linux-bluetooth@vger.kernel.org
Cc: simon.mikuda@streamunlimited.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Simon,

On Wed, Dec 2, 2026 at 5:10=E2=80=AFAM <bluez.test.bot@gmail.com> wrote:
>
> This is automated email and please do not reply to this email!
>
> Dear submitter,
>
> Thank you for submitting the patches to the linux bluetooth mailing list.
> This is a CI test results with your patch series:
> PW Link:https://patchwork.kernel.org/series/1228586/
>
> ---Test result---
>
> Test Summary:
> CheckPatch                    PASS      3.48 seconds
> GitLint                       PASS      2.27 seconds
> BuildEll                      PASS      13.63 seconds
> BluezMake                     PASS      201.79 seconds
> MakeCheck                     PASS      2.56 seconds
> MakeDistcheck                 PASS      109.23 seconds
> CheckValgrind                 PASS      109.38 seconds
> CheckSmatch                   PASS      181.64 seconds
> bluezmakeextell               PASS      65.20 seconds
> TestFunctional                PASS      908.41 seconds
> IncrementalBuild              PASS      291.39 seconds
> ScanBuild                     PASS      795.10 seconds
>
>
>
> https://github.com/bluez/bluez/pull/2956

Copilot flagged 2 problems with this version:

https://github.com/bluez/bluez/pull/2956#pullrequestreview-6154796465

> ---
> Regards,
> Linux Bluetooth
>


--=20
Luiz Augusto von Dentz
