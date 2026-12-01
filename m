Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796139908;
	b=xw9t53r8q/efvPHEt57EbcB9jOp1GArRWiWe4MkS1m+Dup7qp8x8dyUcJi2C9IMcHFvL
	 evzAhC7l5SmHdJfO9raj/kbj6LjQCgO8tU1KCh/xcHyh9dN6RKn9ToCm5BW0m8NFeedRH
	 Iwv7UurdnpJf+F9O4bwNqir9OKAdVNL0FMxRtGM98Babtmgu4P9aCpHquNZKa1oDXa2ip
	 YVpASSqR+d/VDVB1LH+BiQW3yFcc1WwQLefOJ1KPbEn2mIstGo21/gyiNjHkZ/Pzj3iA8
	 BxkKDbIIHFNxmGQ3y5MNB5D32Y4CqD2FoYTlpK5rFh3K3go8Foj4gX29JD8rVa2F2dg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=v3FUJIhrC/1wD42Ym+1PYuYmahTvrfwKZxawu5biC/8=;
	b=OAi2nyoivkQjOu2RlGt3gfsVLBMkn1W+MdhQ7j9qqxDmoG4qd3unXTrtG69q6KwF8aIk
	 s6/XMmNv+4toCdmXFs8gNTNuBskijlkm/fvva3WeAXc1754KUCcueLMktuJDEZhZKNFMr
	 cMCIPwZQhI9gGJhhYRNN/Bg7g7m9svbxahBfykwVxEKtG8GRs87o9tM9nt4eXaMfd6Hy3
	 zzN+nTtUKpHhLhZbPAdw2kWpLVqdXGz7kQCqqdDISjKUmP9sM1GRtV/i+d1vxeZRsY4uq
	 2dUHvoxDIGm2pwg0ScfqmehkasrFf1Jb+NqRgD33zAFIo2SHQ6GrF0qZocrfl/+w9/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IrsOVX6n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC256606A320
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 15:45:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC256606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IrsOVX6n
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-677d35fd1d2so12384543d50.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 07:45:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796139907; cv=none;
        d=google.com; s=arc-20260327;
        b=jPp+jgHl+sGSouPdUFY5//XKDRfOd8aTmaSQt6Y1SNf+dfPkG/0ZdAcnY3NYgmCtm4
         ccyuBa/CQu01YQCAx3w2uisMajxLGS9sbkOJDk1IZw7cL45qCUTkLZi5rSXYln4/KJeR
         jZmVNo2onl5yjFG76NQ7tWMqYRVVW1uW1KAm0Vn9v1pZeQ63xlcDlHxvTTuP3Etm3PDp
         D7K0S9PNYcxqFi/zkAM2BDBfR+V94lyQGgMyK4oNMnKt0i7F4Mty1BdzMi3k8mdgS3Zw
         vlvPth57fPDoC2l0+Ar7llmjfYF2Z0Ia7VyG4j70Q2RYcvwy4hxIShtJC61NT761JZ/D
         3YXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=v3FUJIhrC/1wD42Ym+1PYuYmahTvrfwKZxawu5biC/8=;
        fh=6Ejz2qDC1kzAz/SGTrdN+HkwL3203PQPsV+Bv5fThMU=;
        b=VPW2OTgp6aNUfCi8j1z6vI/yf6AsPa0tSCzk1hiquQlUCSMFDtsf9y30q30MRzNKfx
         1nLyY6PoJXF5aGdNfU+3N765AHb5Qd0HIT3K8a7F7WTqgETyEeX3e1MxoThekIRDT10F
         iaU3WxZIWVIQDBTVOHUfyntuNm7ixfPftN12Is00LPim/hDc8YSIEbgytW9GkItcmIdc
         ckHUiHLmNLFXt21FbBoIN8vUBHNDC/Wl3cDixPwviX1rN++jLiFNpcUZqt+6XGscnYxg
         LHfxaQbx01h27YwPp2X2jj22mvcFbvCUE2sew2iEvl5j+OLUQOckwPbXo10nQuHIGT8R
         5uuA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796139907; x=1796744707; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v3FUJIhrC/1wD42Ym+1PYuYmahTvrfwKZxawu5biC/8=;
        b=IrsOVX6nBbEyyVCvk5FGtLK//FW/PhJluiYmYLwsYA6GwYNjIil7FxAL7Lem/IDNgi
         ClGL7pdutWOwTW6Cy/FfjvHMrup3TqYW2qEmrtQr516R9p5oaXMES4eppROF+hVm/Sz8
         KtBri6R10u2+9J/rQ3IqdP8B2e1Eztb4Q9LYqlcIqkWvIKtaLuolXk8rIRcDCSnu4j7i
         JgjfPD792KF+CCM4T01AygDmvR91C8mxCFOq4XIDtAGKuI14o/rSZ3IT1IGHcBWNTccn
         2zVJkW5dhmkzGFXKKpjdjUZg70SFITlE3AzIton52jc1/64GdWmlfsuuekAWuf7ZAOyK
         2Hig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139907; x=1796744707;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v3FUJIhrC/1wD42Ym+1PYuYmahTvrfwKZxawu5biC/8=;
        b=bttllH4qjrW+z1bB77r7Yx7AvO4/ZkHydThsUO/qaLiB/qTXRTmmwyV3aeW6k4D9S3
         e+O/P7efk30eRiF/489Bo6GqOCx0VLpMR5y+/pwBc9o+3wxrSrQhdrQ6tQBerUFZZZ2t
         mreijzJ+IPs1lhVArMB/3eqG1OEZSUIW+K7TjVxBa0aiZjCqUfBPssSNIEPK4SNbokfw
         4b+rmpZAygtobLGEPTqA5uDW7OzhiY7ymFZ8jchRiAKqjCsvK/EjVS4+pHcT90yLzXAW
         8A/k4VrgGZVD8AN/E22yQLtAOgQ1JW2etXHt7eUj+nkqXjmUyuo52YPiHoV4QlhxcSMc
         qjMg==
X-Gm-Message-State: APuU4Z8HFvibTVKBMaBfpsJquNDmdl3enTirynn+TjYqHLElSYU0tlKI
	ykjvra/T3bxR6qPEX1vL5KOy68oshgyAXpE4nflzfDyRY/zebwPM9TNVfbe2FH7BnBxjuvjG7GK
	gQKQHcS6obnW1of+qaUt7eS1gndGF+oxwMiEjK1A3Fw==
X-Gm-Gg: AZFdTZcBczGGIAldJu7gNaHnyd/BDdouxjxIZnCd9eNiMazsygwhxUPRkJQvuIdSSCL
	eO19pwePdxNIinKaP8mqsHyaGh2IFeRRca9WS8Yl7skAO6cBNxgZhcz9QiwqtWs7UKfF1gShOnH
	yAnu5lrSA7HkUNzsl154ttLWG/kH1BWA196QO5j360dPnpgPZ6W4GNwhIop3TGpRrbxkFNLiG3h
	mgg7uhMzvGDgwouzVvOmOT6AUWeHj5z7quInKJWlBWOM73oujU9ztPEliZQp9Y16oPmljo/ZCZ8
	2LTwk48w5Hmth9tO6/Z12Hfbbr+aLLAKEdHUCDWkLF0Qsu5qkB4m3bM4gv/dtYzeLOyS8kHeJk/
	t9yaGAwEkRr0BDqoZbyZklC1udQ+wa93RGIXCzev37cRtp3bKCOPReJ9H0d466Q0r7cDesfyXdi
	GZwqD7igeaqu4PLL1ZyXaSNy0OKlyOTMWhep+Q/Mk4TlST5/FabjqOtxbyhOg=
X-Received: by 2002:a05:690e:11cc:b0:67a:3a11:cf1e with SMTP id
 956f58d0204a3-67df42cdb96mr13206829d50.7.1796139906792; Tue, 01 Dec 2026
 07:45:06 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126085211.80204-2-frederic.danis@collabora.com> <6b084cb7.a5690e37.19a5c8.8670@mx.google.com>
In-Reply-To: <6b084cb7.a5690e37.19a5c8.8670@mx.google.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Tue, 1 Dec 2026 10:44:54 -0500
X-Gm-Features: Aa3M54p1YnTAzNtaOnjNEpgAb2DTSHw3fapXwlxLA6JRvKy2zMUiro7ikqOofPQ
Message-ID: <CABBYNZ+A_4BOe-YKsr8Dc7a6wS1KuswSjDVYrq300oBUVm5RkQ@mail.gmail.com>
Subject: Re: client/btpclient: Security Level reporting
To: linux-bluetooth@vger.kernel.org
Cc: frederic.danis@collabora.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Frederic,

On Thu, Nov 26, 2026 at 10:14=E2=80=AFAM <bluez.test.bot@gmail.com> wrote:
>
> This is automated email and please do not reply to this email!
>
> Dear submitter,
>
> Thank you for submitting the patches to the linux bluetooth mailing list.
> This is a CI test results with your patch series:
> PW Link:https://patchwork.kernel.org/series/1223119/
>
> ---Test result---
>
> Test Summary:
> CheckPatch                    PASS      1.61 seconds
> GitLint                       PASS      1.14 seconds
> BuildEll                      PASS      16.45 seconds
> BluezMake                     PASS      235.44 seconds
> MakeCheck                     PASS      13.84 seconds
> MakeDistcheck                 PASS      121.04 seconds
> CheckValgrind                 PASS      292.44 seconds
> CheckSmatch                   PASS      242.94 seconds
> bluezmakeextell               PASS      79.17 seconds
> TestFunctional                PASS      1023.06 seconds
> IncrementalBuild              PASS      248.46 seconds
> ScanBuild                     PASS      880.04 seconds
>
>
>
> https://github.com/bluez/bluez/pull/2933

Copilot flagged a couple of problems:

https://github.com/bluez/bluez/pull/2933#pullrequestreview-6076873100

--=20
Luiz Augusto von Dentz
