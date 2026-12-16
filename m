Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797438025;
	b=PURJCOMjeNgg6ZjY3SDKIZ6rAAuC4ELeWLP4od489jg6HeTKSORu5XafCf9lzqTsjmgm
	 uN5zpA1CXHzgKRexVCqVWwymeK4dyJcarg7zCa7pNj/FRhqBdO6yH4n4oMTfx7cL6ukSI
	 RMx7Dg3qLWJld1SqtTpA5sqATWAPx9jylJpNFNJGymOVsElQad87bDn32l2Dha7B9+sIk
	 DHjadNLBvmg+qUe22DX1b/CDtn35TlSZHCeEYep3aeI5keZSSR2b2cEhzJWCnKOFwKeZn
	 Dcn5GM+n+vea3WPPob5CS9X/qW1wY7aGzrH4x/R+k1sANCKTh96SXtyP6Lm0Kvy9rww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=SQpncdIsMgHyZloK8WeT0NwTNR1VdjlzqdPxfWo9jV8=;
	b=Cv0EUxufkNICWzm7Z2E5c1UctGy3l0JPHWtpxN6o7Q9NTKOC+1h5QOEkOOYYKWxDTdlS
	 XY/ZUMWq5yE0CLhcmSWGSPrk/vUlxX5ImmEnxOHvSPPN/DorrZYPs0UCOHN08YGBvH8hI
	 PCTPOaOs2lI6GC9M7eLpzHylTjr4tDQTnXrCY6MfvgJO+WlyaeJv8sDyXYBr68/WhAvnN
	 LMsYgqfS9F21EUZE7tz8e1TgWPzHZGlhwhyVUktd6mx1KMFrGDzp69I55oRyhjPLRLKMt
	 ctwFqqdrug7wY5B4FuizV5u0hbYYSeJOw049TycynInUHNwtqE8Zf7DYMp+MFwKbqUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gbtQR4RU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D048606A320
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 16:20:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D048606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gbtQR4RU
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67da62357acso2402115d50.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 08:20:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797438024; cv=none;
        d=google.com; s=arc-20260327;
        b=aPQcFzroMTOaeq+hAyoAqR9LfDsFC79ULMKq6fwRnuUBf0rEo1oZwllORjY+G2CykK
         wtJRbAJwyaK69R/kHl6hXB75XUl4xUnGg3o6tTqFZTO3cXYx8PlkgklI+i/HWVMbHmaH
         pq+aHehWpUbOMTBgZk2RCKQ7j4KaOtYXRwOwDTBiqP+Rkteuzoxvsueu6yRSpZ3Jk4g7
         mP64HjxBW3ybZzcLTouGMgJpW6H8GJZTB4+DZSmNSccJVPAuPMR1BJKw2prS6P0KLle6
         vJJPMgrQgXtSDn/WggcMjwX6Rj0zxET+u8g4ko6Yk9oHU2JEsTG4A/usrzUcyyVylrjf
         D5QQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SQpncdIsMgHyZloK8WeT0NwTNR1VdjlzqdPxfWo9jV8=;
        fh=4MXihRXsOCDAUFFtolcIhQNJzvsPAjkBqnCtTodBrgI=;
        b=CBCOJntoyz84rpy+miaQp5KS5vrH6qST6M6oREBEH/nxgkwproYAyEZJJQOfIQz+qu
         O/nOKiEpB2hRXz/qQH1P3rmLtsmhPsawfaybbcTQlHZJyifqEklVqp+mpjb52kMmZS5/
         yOovy24szFuUUdUzGk/UzRX/vtNGn/eEIKRwdyU8P3cQbAaB65l10ioZ/fG1DoI5AkOZ
         xO0BIQDNqFz2bZB1gm8QIi/4THmYU8wxEYbZc7wSy8pgGBAFr8RR9q9zERG+VpS+BPTX
         7WO1LUK27IoQ8ErCU1pMeTY+pRjrCd3N96JU6uCeTFacDlRhY1FDui8drGZfIofKcEML
         3FZg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797438024; x=1798042824; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SQpncdIsMgHyZloK8WeT0NwTNR1VdjlzqdPxfWo9jV8=;
        b=gbtQR4RUuyb+sciuC6AEw756Lqdfy3kuC4ZXDzb15UpSuf5hVyiIJGFmPwv+4qWdP7
         vTwNk4xSHPq8TNJ1WweNsIHMxsQ5y5vzhk5xvp9OsuiFmZ/85XJPfMIW2f7RKR4i4AQu
         LEXdKw3krD7USR5epflWXcxwCumVNpmjA2XEq4IVXqg+y2Uh1QuO4imPSA3l1iMvP4Rh
         MFcMmIMS9BCV8fyv1YROiUSkDwmKwef56HujoccGqOZ6ZWS5ZtbCb0EkhmgeOJZMSBAE
         cznz8Gl6ZTFpEK36GpeNzY+0eRU3g0H28B7nYQeCrJNbtkZTauT5u+/DhdtKSJ8rlHQ8
         5Zcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438024; x=1798042824;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SQpncdIsMgHyZloK8WeT0NwTNR1VdjlzqdPxfWo9jV8=;
        b=zKKUiBCp16YeTqBaMTE1WJ8eEpA0mrOFB2tJGroZvePT5w+T3CFxzh6TqnfGUFYtVi
         Krdc9MOgvgfHy+kS8z6J1lDvsB8bJp795+i47C84CjMwD4thMFVeehTjTcfuwpKybz3z
         SluIEbBt39BreYeCSk0J7VgYnKk208RH+hkQmI5zMrG5bEml0Ho2ggJZLWMRvb1rMAqA
         JShd1hVpIF/8QmMmycIn1mYlMH3EeqGeEQeS5qqEM0dys1ZXuei+aRYHZkABnwgD8MDb
         M/i7gwwuvb3hbRUQEqYKkxOtfCWqQrXFHoH3kG0ljxzqYPphpMni7y5xp9TrPRVPv1Jt
         ESLw==
X-Gm-Message-State: AB4q+uER7xuyOrBUyNXu12KwCwtp78MOapl0OmYmpJaC6w+9rp1QI+o7
	AazdxnQGi6sm+Oh12jYSsqQyYhTsDL5QWFPozKqYk/ghK2MLAF/sIuaZDxdeqJt7ZnV3CtZCDYB
	/uJADkKBvg01No9QO47XyOBp+6de2D5JxWsa9
X-Gm-Gg: AZFdTZeVdMZrDTXbeCvqlTxYZ0+jLAHhGxTah6EVawYxhv8PE+aOjwp1hogVbDrQ3HR
	2S2PrnD1iZVx2LHqob1uOfCJnG1SJdqFiAJW99iLCOQL3CFEuMxhQ0WkXak2DsW6QHxool3K1Rz
	ur9Ar9tO3ggJhVYvtNcDvA/ijzNTAizo3hrHd+9jnG0qMi5UDmVLlyhwMA076M/abX0sn0DVOym
	07vQLpbMaqVlA+62HZ/Hb4plSzkFW3LlQJP8EvwsVM2s8pbl+vkwNmqEoLHq8KD8jTZnCFYS1Nc
	fyj/X++7zyeREV6JPS7Mf2EQA2eLprCsAyvE4SmIK3vTjnhOKowDrDBD5WsqOZvd4EX7OZ/oRIf
	4bWvH5x1SXMcXek7841CuKhe/+xbT/5KZc2XLREybcHpZH8E+2+/x5i9Dd1p6vqlWE9TUNK+RHI
	F9R+uYy23lesdtuYKRLlfbeIS83MBORU8mF5aVsxMxGye0hsxduV/knJ5KXPY6+BFBD81kPqNXK
	Ir1MsrcAyQR6MP9teEwX4o0oRg3MQ==
X-Received: by 2002:a05:690e:4005:b0:680:b23c:7510 with SMTP id
 956f58d0204a3-680b23c77b4mr499429d50.93.1797438024346; Wed, 16 Dec 2026
 08:20:24 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216084352.1144819-1-chris.lu@mediatek.com> <6b22af4b.3e00a709.65fd9.df88@mx.google.com>
In-Reply-To: <6b22af4b.3e00a709.65fd9.df88@mx.google.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Wed, 16 Dec 2026 11:20:13 -0500
X-Gm-Features: Aa3M54ooyiQBRe-Sax3RELaYkVHCyNmMVNKAL_y_ofGbX6-pzqUt8aa9vZtFI6k
Message-ID: <CABBYNZ+iUD=p5+GYdbsYkP6Vf+Vj+V7AGvciaR_gRX+pfZBj0A@mail.gmail.com>
Subject: Re: [v2,1/2] Bluetooth: btmtk: Move the UHW register helpers up
To: linux-bluetooth@vger.kernel.org
Cc: chris.lu@mediatek.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Chris,

On Wed, Dec 16, 2026 at 10:34=E2=80=AFAM <bluez.test.bot@gmail.com> wrote:
>
> This is automated email and please do not reply to this email!
>
> Dear submitter,
>
> Thank you for submitting the patches to the linux bluetooth mailing list.
> This is a CI test results with your patch series:
> PW Link:https://patchwork.kernel.org/series/1245143/
>
> ---Test result---
>
> Test Summary:
> CheckPatch                    PASS      1.89 seconds
> VerifyFixes                   PASS      0.10 seconds
> VerifySignedoff               PASS      0.09 seconds
> GitLint                       PASS      0.52 seconds
> SubjectPrefix                 PASS      0.19 seconds
> BuildKernel                   PASS      23.35 seconds
> CheckAllWarning               PASS      26.81 seconds
> CheckSparse                   PASS      28.99 seconds
> BuildKernel32                 PASS      23.54 seconds
> CheckKernelLLVM               PASS      26.18 seconds
> TestRunnerSetup               PASS      555.42 seconds
> IncrementalBuild              PASS      24.93 seconds
>
>
>
> https://github.com/bluez/bluetooth-next/pull/1389
>
> ---
> Regards,
> Linux Bluetooth

Sashiko flagged 1 problem:

https://sashiko.dev/#/patchset/20261216084352.1144819-1-chris.lu%40mediatek=
.com

--=20
Luiz Augusto von Dentz
