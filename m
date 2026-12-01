Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796139584;
	b=xG8XIVAF23EHl0CUszB3Uqix5hFoBJSImbJUnj1hkVXUkgd+cuEmxaD2tULwz3+n9Nv8
	 cEC2gPA6x/NyLgIc7kuSaPQPI1VpAbd1dDEQZMjuUjmgOt8F8AOp5CSzl7RVyoKK3kGhy
	 msDkSuG0VcHnNnhAkoAsoedS02mQQxnILYlWxA/X/BRLrZ52xMl1ovP+ib1Kyv3FBE3mR
	 6Zn2I01e7IyVFzXuf7Yk2hb2Pi/HfVD3RlQ/pGAkxM4Xmp03W47MG0ftbErXh6MPJUNIL
	 HpHXYjqfwjNuEcuyTmh/ZPMdxEYUlLpztd9/ZWQOQjL9yNOyCghEb0KMMqG7zTEgeww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=1oQdwvZpANfK2Cg58sa8e/rhBX5vwQYrZQTFKFuth+4=;
	b=bMCPU9oU+kJXTPJEPtsMvF9pihewkqgcDrY12ixWN10OiEeuVos5EfWad7VUSC5ikBEa
	 uFQFHUIwpwMpY5VTymAb1cxIkRVsXnYqcGlZwphCdyIJXV3QYGn+kYKPHyS5OjClfoUXZ
	 XLaaoaQZVNOdtgSljpLhO5qGUBJo1sbI3b6F1ZQLUhyOynmLghQ6djsZ46GPYuTZ0lkXA
	 xHclz7R74GE/cmsQ3RmGCpuE5/FTC8OqwYe0jZlk5orfXKuBdqlca8uD+toLHVjYIXvuu
	 MZhCA+TVVzxFPagJPhRMeAjjBa3hYh7/DioD31q6fOMxxJa5TQNmR4vL0gkYCAXU9ng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h27p4HJF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09C57606A31A
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 15:39:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09C57606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h27p4HJF
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67c6a0abc2eso12694520d50.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 07:39:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796139583; cv=none;
        d=google.com; s=arc-20260327;
        b=CriHQ/ovsewtkfwz5AfXmUa7q8GNIWCaQj5evF2p0U2z/dll+qsU7ppFEPS86DE7rB
         3zOxn4keqDB3A6hWXqdXlatI1n47tiamP6o9m2TEXbr59GjVQEdUK+fehoFbRkfoRhQB
         dUCR3k1J22TIJ7/Kos7Ds9pP5LEX5UxB0OryTUobH8hU9uin6PH1v60ikP3ztnNOJzJu
         MJSdl3hXANE8OVI9EhQ1d3ShSJr/alujD0g7WorpAJAzN8UBMYshFN3nlOPFem59saeV
         M4Aq/cPVQCOft4DqiuHQn5yQ9rzpho2OV78JOvMHVtm5DbBB0NsaQfmRBmZXSVNHKWEQ
         vlQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1oQdwvZpANfK2Cg58sa8e/rhBX5vwQYrZQTFKFuth+4=;
        fh=XJYgDvkETP4e4OXOI39kHnN3Aa9uPpApAZWb5/OMrns=;
        b=b5Xg9OgoM98nRY2WSKDcSyL/9g0s/IeRvK9A4rMrG4NF0MkGOxYCMyvSUNRxOfMoSq
         BCrBdUEDdFpTq5UwnZ94EXYu11STX9AQhXWZLpH7PyS8nbNtDM1WDj3SQb8KdiZrpm2W
         RktqGuUj6u+OlncAUBaizLlLi6LNWzSBTYM7Sf5xyQrInS3cNLnWj7vTe09PuOFsrvAP
         TFNZYmMu9r33wdf7UB9CCWZdIwJcLrQXExKB4TWVGff7tKm6kbZwTwmOf5ZnQpKgjx62
         4Iwb1I4HB/zPGMzqnOIGAhQcrAP8uJvFVG0djjlzqj2wJCgLMjfKBA1vX/8AxtpQV4aC
         mG3w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796139583; x=1796744383; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1oQdwvZpANfK2Cg58sa8e/rhBX5vwQYrZQTFKFuth+4=;
        b=h27p4HJFOfXg0vRDQnC7Xp3+NDm0xmd8TSIWT8BF6vNpgrE/bTwjL6uXo+fydqFQ/M
         DAOdhufNUQtW0mmFhoPF1G3F7bOcushBSSu8hQv96oiLjwv+dO92WSys87cskLBPsOnA
         1ma1zCT9VsvUK1eoCxDW/BCWQTGCmCwmWl/8+cc2rNJqGLboucAcU1L78AMUHFBOdNl2
         oArT5IPkjljBjXFYhWPPjxMgbMc0mcS7pZFKbnlkZVJl6/UVPlCP1GbfkO8EOFQ6Et+c
         HmUKOpkghmDvw97/QslbTtcET2EbRVqDfE56xHn3COS5D3qnMNChE1v1YWHQciZ00nLj
         F7vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139583; x=1796744383;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1oQdwvZpANfK2Cg58sa8e/rhBX5vwQYrZQTFKFuth+4=;
        b=qedCzIaNQ2gWKdmubeMp3QaHS8klaahHzBwh2VcA4gFrnHKnx5Z2OEiLgzR3SEIOSL
         +ShORUC95krtMpO2o/pmtTxtyGAQXksgO1F1QLsGx1Hk5PMpK6ucHv0yBzNrF39/9Z9Y
         h+ImO6F4kSyBO3w83VZGlQ/yoU6VkvEz1TLm3Nv/YzDLtzcF9JWoJK3+SYIuNqEEW4ke
         /ByJPl4U7m5GrtbBe0zNuTq8WcuQsjXd51dOuctV3pBqAQWM0N6WDDbH4hY8WAn/+Ypn
         mhG0tkOLmIdYfnULrvaTb1K07KmZon4nSshg40J1FvRy1z1nQ8MbeigRzf5wApUZ/n/x
         U8xQ==
X-Gm-Message-State: APuU4Z+GO2i4CpKnaEmLOwyApkHlJ1uAA+XkJhvdq/BgKasWGvPl/0ii
	BbmQmL6FBQAbZpGnI6Y+ObEbeoQP5k8WtkuN3H/O1mvKZtRjcBBFLbIwQ/PWrMRQnM4HNQAmG4C
	si6OHmZH1+2x5W83qfwqMieU+eNFTyAdZm3yzrJpYlQ==
X-Gm-Gg: AZFdTZfb/AXgVpHlq/oXxYuyeUmvryD96sLQpugg5R2KQdyoXdgqLgs51yjkRbS5bto
	WXA9vVbSe9nTa24g41M8eLW8AxL/k+/pPieOD4RMT/yNFw0xKDFYzk3cBP/Qh9yZQ1/FssVWwR2
	uBDN4scujtykjfbkcWz/oUQyb18ZI+avd4ZFEzO4/39tNO7HcidPSw3PnmC/wazl1p1D92v19JX
	xsXbl7OjEEmhCiEqMP2CBiAvNH6spzbsUCo9tNR/bZDssZZUColT7Ifpmjyp3Y+SCS2TC1hp/gm
	AeaGF1ItWzHzzJy+5lRCLIlFdUC4Ia7Y0Ni8NzeNb3ajiy3Zgr3uz7VNWb8+DiXK2RA+kam0DTX
	23lmPkq9QvCYk+b48nX+cjkaqgEI89oO0GGPajKPkjwVSK3v05gLY1Qwwj3If2tbKBEl8mGvBK6
	Rn26rvkXDENwC3dHQis+4SOkqdmcEuaMyVJ7aX4so8ig6dZULyjL91DcPIou9G
X-Received: by 2002:a05:690c:4b8b:b0:8b5:6873:52d0 with SMTP id
 00721157ae682-8b5687359bbmr94871137b3.78.1796139583033; Tue, 01 Dec 2026
 07:39:43 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127122705.2393602-2-simon.mikuda@streamunlimited.com> <6b09a5f4.9dffc5c7.239033.fe8a@mx.google.com>
In-Reply-To: <6b09a5f4.9dffc5c7.239033.fe8a@mx.google.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Tue, 1 Dec 2026 10:39:31 -0500
X-Gm-Features: Aa3M54o2MK_tLSKPnnow_Q_oq014hjhwZwOdR4j2DKkcNejjEGAPPD-mqq9b-UY
Message-ID: <CABBYNZJpaV6-19Vw-mH_Xnep78BaBxzAMSFYn5Q6GirSewZ36g@mail.gmail.com>
Subject: Re: l2test: Several ECFC channels and sends on demand
To: linux-bluetooth@vger.kernel.org
Cc: simon.mikuda@streamunlimited.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Simon,

On Fri, Nov 27, 2026 at 10:47=E2=80=AFAM <bluez.test.bot@gmail.com> wrote:
>
> This is automated email and please do not reply to this email!
>
> Dear submitter,
>
> Thank you for submitting the patches to the linux bluetooth mailing list.
> This is a CI test results with your patch series:
> PW Link:https://patchwork.kernel.org/series/1224446/
>
> ---Test result---
>
> Test Summary:
> CheckPatch                    PASS      1.10 seconds
> GitLint                       PASS      0.76 seconds
> BuildEll                      PASS      20.84 seconds
> BluezMake                     PASS      299.06 seconds
> CheckSmatch                   PASS      308.03 seconds
> bluezmakeextell               PASS      98.55 seconds
> TestFunctional                PASS      1187.18 seconds
> IncrementalBuild              PASS      297.36 seconds
> ScanBuild                     PASS      1088.35 seconds
>
>
>
> https://github.com/bluez/bluez/pull/2938
>
> ---
> Regards,
> Linux Bluetooth

Copilot flagged a couple of problems:

https://github.com/bluez/bluez/pull/2938#pullrequestreview-6121120265

--=20
Luiz Augusto von Dentz
